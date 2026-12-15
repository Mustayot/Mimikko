package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.net.Uri;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.io.IOException;
import java.util.List;
import java.util.concurrent.FutureTask;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.function.BiConsumer;
import java.util.function.Consumer;

/** Photo review over granted, ordered sources only. The prior editor owns none of this state. */
final class PhotoReviewDialog {
    // One bounded decode at a time across both live and just-dismissed reviews.
    private static final ThreadPoolExecutor DECODE = new ThreadPoolExecutor(0, 1, 15,
            TimeUnit.SECONDS, new LinkedBlockingQueue<>());

    interface Reader {
        Bitmap decode(Uri source) throws IOException;
    }

    private final Activity owner;
    private final List<Uri> sources;
    private final Reader reader;
    private final BiConsumer<Uri, Bitmap> use;
    private final Consumer<PhotoReviewDialog> dismissed;
    private final AlertDialog dialog;
    private final ImageView preview;
    private final TextView status;
    private final Button previous, next;
    private FutureTask<Void> task;
    private Bitmap candidate;
    private int position, generation;
    private boolean closed;

    PhotoReviewDialog(Activity owner, List<Uri> sources, Reader reader,
            BiConsumer<Uri, Bitmap> use, Consumer<PhotoReviewDialog> dismissed) {
        this.owner = owner;
        this.sources = sources;
        this.reader = reader;
        this.use = use;
        this.dismissed = dismissed;
        AlertDialog.Builder builder = new AlertDialog.Builder(owner);
        Context context = builder.getContext();
        LinearLayout body = new LinearLayout(context);
        body.setOrientation(LinearLayout.VERTICAL);
        int inset = Math.round(16 * context.getResources().getDisplayMetrics().density);
        body.setPadding(inset, inset, inset, inset);
        ScrollView scroll = new ScrollView(context);
        scroll.addView(body);

        status = new TextView(context);
        body.addView(status);
        preview = new ImageView(context);
        preview.setScaleType(ImageView.ScaleType.FIT_CENTER);
        preview.setContentDescription(owner.getText(R.string.photo_review_preview));
        body.addView(preview, LinearLayout.LayoutParams.MATCH_PARENT, inset * 16);
        LinearLayout controls = new LinearLayout(context);
        body.addView(controls);
        previous = step(controls, R.string.photo_review_previous, -1);
        next = step(controls, R.string.photo_review_next, 1);

        dialog = builder.setTitle(R.string.photo_review_title).setView(scroll)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.photo_review_use, null)
                .setOnDismissListener(ignored -> close())
                .create();
        dialog.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
    }

    void show() {
        dialog.show();
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> confirm());
        load();
    }

    private Button step(LinearLayout controls, int label, int delta) {
        Button button = new Button(controls.getContext());
        button.setText(label);
        button.setOnClickListener(v -> {
            int target = position + delta;
            if (owns() && target >= 0 && target < sources.size()) {
                position = target;
                load();
            }
        });
        controls.addView(button, new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.WRAP_CONTENT, 1));
        return button;
    }

    private boolean owns() {
        return !closed && dialog.isShowing() && !owner.isFinishing() && !owner.isDestroyed();
    }

    private void load() {
        cancelDecode();
        int token = ++generation;
        Uri source = sources.get(position);
        candidate = null;
        preview.setImageBitmap(null);
        status.setText(owner.getString(R.string.photo_review_loading, position + 1, sources.size()));
        previous.setEnabled(position > 0);
        next.setEnabled(position + 1 < sources.size());
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(false);
        task = new FutureTask<>(() -> {
            Bitmap result;
            try {
                result = reader.decode(source);
            } catch (IOException | RuntimeException | OutOfMemoryError unavailable) {
                result = null;
            }
            Bitmap image = result;
            owner.runOnUiThread(() -> completed(token, image));
            return null;
        });
        DECODE.execute(task);
    }

    private void completed(int token, Bitmap image) {
        if (!owns() || token != generation) return;
        task = null;
        candidate = image;
        preview.setImageBitmap(image);
        status.setText(owner.getString(image == null ? R.string.photo_review_unavailable
                : R.string.photo_review_position, position + 1, sources.size()));
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(image != null);
    }

    private void confirm() {
        if (!owns() || candidate == null) return;
        Bitmap image = candidate;
        Uri source = sources.get(position);
        close();
        use.accept(source, image);
    }

    private void cancelDecode() {
        if (task == null) return;
        task.cancel(true);
        DECODE.remove(task);
        task = null;
    }

    void close() {
        if (closed) return;
        closed = true;
        cancelDecode();
        candidate = null;
        preview.setImageBitmap(null);
        dialog.dismiss();
        dismissed.accept(this);
    }
}
