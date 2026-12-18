package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.net.Uri;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.io.IOException;
import java.util.List;
import java.util.concurrent.FutureTask;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.function.BiConsumer;
import java.util.function.Consumer;

/** Photo review over granted, ordered sources only. The prior editor owns none of this state. */
final class PhotoReviewDialog {
    // A retired provider may ignore cancellation. Leave room for a fresh page but do not
    // grow memory or the queue without bound. At most the latest task waits for a free worker.
    private static final ThreadPoolExecutor DECODE = new ThreadPoolExecutor(2, 2, 5,
            TimeUnit.SECONDS, new ArrayBlockingQueue<>(1));

    static {
        DECODE.allowCoreThreadTimeOut(true);
    }

    private final Activity owner;
    private final List<Uri> sources;
    private final BiConsumer<Uri, Bitmap> use;
    private final Consumer<PhotoReviewDialog> dismissed;
    private final AlertDialog dialog;
    private final PhotoReviewImage preview;
    private final TextView status;
    private final Button previous, next;
    private FutureTask<Void> task;
    private PhotoReviewLoad loading;
    private Bitmap candidate;
    private int position, generation;
    private boolean closed, accepted;

    PhotoReviewDialog(Activity owner, List<Uri> sources,
            BiConsumer<Uri, Bitmap> use, Consumer<PhotoReviewDialog> dismissed) {
        this.owner = owner;
        this.sources = sources;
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
        preview = new PhotoReviewImage(context, this::turn);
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

    private void turn(int delta) {
        int target = position + delta;
        if (owns() && target >= 0 && target < sources.size()) {
            position = target;
            load();
        }
    }

    private Button step(LinearLayout controls, int label, int delta) {
        Button button = new Button(controls.getContext());
        button.setText(label);
        button.setOnClickListener(v -> turn(delta));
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
        preview.display(null);
        status.setText(owner.getString(R.string.photo_review_loading, position + 1, sources.size()));
        previous.setEnabled(position > 0);
        next.setEnabled(position + 1 < sources.size());
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(false);
        PhotoReviewLoad load = new PhotoReviewLoad();
        loading = load;
        task = new FutureTask<>(() -> {
            Bitmap result;
            try {
                result = PhotoAlbumInfo.granted(owner, source) ? load.read(owner.getContentResolver(), source) : null;
            } catch (IOException | RuntimeException | OutOfMemoryError unavailable) {
                result = null;
            }
            Bitmap image = result;
            owner.runOnUiThread(() -> completed(token, image));
            return null;
        });
        try {
            DECODE.execute(task);
        } catch (RejectedExecutionException saturated) {
            completed(token, null);
        }
    }

    private void completed(int token, Bitmap image) {
        if (!owns() || token != generation) return;
        task = null;
        loading = null;
        candidate = PhotoAlbumInfo.granted(owner, sources.get(position)) ? image : null;
        preview.display(candidate);
        status.setText(owner.getString(candidate == null ? R.string.photo_review_unavailable
                : R.string.photo_review_position, position + 1, sources.size()));
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(candidate != null);
    }

    private void confirm() {
        if (!owns() || candidate == null) return;
        Bitmap image = candidate;
        Uri source = sources.get(position);
        if (!PhotoAlbumInfo.granted(owner, source)) {
            load();
            return;
        }
        accepted = true;
        close();
        use.accept(source, image);
    }

    private void cancelDecode() {
        if (task == null) return;
        loading.cancel();
        task.cancel(true);
        DECODE.remove(task);
        task = null;
        loading = null;
    }

    boolean accepted() { return accepted; }

    void close() {
        if (closed) return;
        closed = true;
        cancelDecode();
        candidate = null;
        preview.display(null);
        dialog.dismiss();
        dismissed.accept(this);
    }
}
