package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.net.Uri;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.CheckBox;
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
    private final CheckBox checked;
    private final PhotoAlbumSelection.Preview<Uri> selection;
    private FutureTask<Void> task;
    private PhotoReviewLoad loading;
    private Bitmap candidate;
    private int position, generation;
    private boolean closed, accepted, emptySelection;

    PhotoReviewDialog(Activity owner, List<Uri> sources,
            BiConsumer<Uri, Bitmap> use, Consumer<PhotoReviewDialog> dismissed) {
        this(owner, sources, use, dismissed, null);
    }

    PhotoReviewDialog(Activity owner, PhotoAlbumSelection.Preview<Uri> selection,
            Consumer<PhotoReviewDialog> dismissed) {
        this(owner, selection.pages(), null, dismissed, selection);
    }

    private PhotoReviewDialog(Activity owner, List<Uri> sources,
            BiConsumer<Uri, Bitmap> use, Consumer<PhotoReviewDialog> dismissed,
            PhotoAlbumSelection.Preview<Uri> selection) {
        this.owner = owner;
        this.selection = selection;
        this.position = selection == null ? 0 : selection.start();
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

        checked = selection == null ? null : new CheckBox(context);
        if (checked != null) {
            checked.setText(R.string.photo_album_preview_checked);
            checked.setOnClickListener(v -> {
                Uri source = sources.get(position);
                if (canReview() && candidate != null && selection.toggle(source)) {
                    refreshSelectionControls();
                } else if (canReview()) {
                    load();
                }
            });
            body.addView(checked);
        }
        dialog = builder.setTitle(R.string.photo_review_title).setView(scroll)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(selection == null ? R.string.photo_review_use : R.string.photo_album_finish, null)
                .setOnDismissListener(ignored -> close())
                .create();
        dialog.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
    }

    void show() {
        dialog.show();
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> confirm());
        if (selection != null) {
            dialog.getWindow().getDecorView().getViewTreeObserver()
                    .addOnWindowFocusChangeListener(focused -> {
                        if (!owns()) return;
                        if (focused) load(); else clearPage();
                    });
        }
        if (canReview()) load(); else clearPage();
    }

    private void turn(int delta) {
        int target = position + delta;
        if (canReview() && target >= 0 && target < sources.size()) {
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

    private boolean canReview() {
        return owns() && (selection == null || dialog.getWindow().getDecorView().hasWindowFocus());
    }

    private void clearPage() {
        ++generation;
        cancelDecode();
        candidate = null;
        preview.display(null);
        if (checked != null) {
            checked.setChecked(false);
            checked.setEnabled(false);
            dialog.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(false);
        }
    }

    private void refreshSelectionControls() {
        if (selection == null) return;
        Uri source = sources.get(position);
        checked.setChecked(selection.checked(source));
        checked.setEnabled(candidate != null && selection.available(source));
        Button done = dialog.getButton(AlertDialog.BUTTON_POSITIVE);
        done.setText(owner.getString(R.string.photo_album_finish, selection.count()));
        // Original preview Finish remains actionable at zero; the album owns that feedback.
        done.setEnabled(true);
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
        refreshSelectionControls();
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
        if (!canReview() || token != generation) return;
        task = null;
        loading = null;
        candidate = PhotoAlbumInfo.granted(owner, sources.get(position)) ? image : null;
        preview.display(candidate);
        status.setText(owner.getString(candidate == null ? R.string.photo_review_unavailable
                : R.string.photo_review_position, position + 1, sources.size()));
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(candidate != null);
        refreshSelectionControls();
    }

    private void confirm() {
        if (!canReview()) return;
        if (selection != null) {
            PhotoAlbumSelection.Preview.Finish result = selection.finish();
            if (result == PhotoAlbumSelection.Preview.Finish.RETIRED) return;
            if (result == PhotoAlbumSelection.Preview.Finish.GRANT_LOST) {
                if (!selection.available(sources.get(position))) {
                    clearPage();
                }
                refreshSelectionControls();
                status.setText(R.string.photo_album_revoked);
                return;
            }
            accepted = result == PhotoAlbumSelection.Preview.Finish.READY;
            emptySelection = result == PhotoAlbumSelection.Preview.Finish.EMPTY;
            close();
            return;
        }
        if (candidate == null) return;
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
    boolean emptySelection() { return emptySelection; }

    void close() {
        if (closed) return;
        closed = true;
        if (selection != null) selection.close();
        cancelDecode();
        candidate = null;
        preview.display(null);
        dialog.dismiss();
        dismissed.accept(this);
    }
}
