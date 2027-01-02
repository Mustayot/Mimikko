package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.ColorDrawable;
import android.net.Uri;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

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
    private final Dialog dialog;
    private final AlertDialog useConfirmation;
    private final PhotoReviewImage preview;
    private final FrameLayout albumViewport;
    private PhotoAlbumPager albumPager;
    private final TextView status, ordinal;
    private final Button previous, next, albumBack, albumFinish;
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
        if (selection != null) {
            useConfirmation = null;
            dialog = new Dialog(owner, R.style.PhotoAlbumReviewPage);
            Context context = dialog.getContext();
            preview = null;
            View page = View.inflate(context, R.layout.photo_album_review, null);
            albumViewport = page.findViewById(R.id.photo_album_review_viewport);
            ordinal = page.findViewById(R.id.photo_album_review_position);
            status = page.findViewById(R.id.photo_album_review_status);
            albumBack = page.findViewById(R.id.photo_album_review_back);
            albumFinish = page.findViewById(R.id.photo_album_review_finish);
            previous = page.findViewById(R.id.photo_album_review_previous);
            next = page.findViewById(R.id.photo_album_review_next);
            checked = page.findViewById(R.id.photo_album_review_checked);
            albumBack.setOnClickListener(v -> {
                if (ownsAlbumControl(v)) close();
            });
            albumFinish.setOnClickListener(v -> {
                if (ownsAlbumControl(v)) confirm();
            });
            previous.setOnClickListener(v -> {
                if (ownsAlbumControl(v)) turn(-1);
            });
            next.setOnClickListener(v -> {
                if (ownsAlbumControl(v)) turn(1);
            });
            // AlertDialog's custom panel is wrap-content even with a full-size window.
            int match = ViewGroup.LayoutParams.MATCH_PARENT;
            dialog.setContentView(page, new ViewGroup.LayoutParams(match, match));
            dialog.setCanceledOnTouchOutside(false);
            Window window = dialog.getWindow();
            window.setBackgroundDrawable(new ColorDrawable(owner.getColor(R.color.photo_crop_stage)));
            window.setLayout(match, match);
        } else {
            AlertDialog.Builder builder = new AlertDialog.Builder(owner);
            Context context = builder.getContext();
            preview = new PhotoReviewImage(context, this::turn);
            albumViewport = null;
            ordinal = null;
            albumBack = null;
            albumFinish = null;
            checked = null;
            LinearLayout body = new LinearLayout(context);
            body.setOrientation(LinearLayout.VERTICAL);
            int inset = Math.round(16 * context.getResources().getDisplayMetrics().density);
            body.setPadding(inset, inset, inset, inset);
            ScrollView scroll = new ScrollView(context);
            scroll.addView(body);
            status = new TextView(context);
            body.addView(status);
            body.addView(preview, LinearLayout.LayoutParams.MATCH_PARENT, inset * 16);
            LinearLayout controls = new LinearLayout(context);
            body.addView(controls);
            previous = step(controls, R.string.photo_review_previous, -1);
            next = step(controls, R.string.photo_review_next, 1);
            useConfirmation = builder.setTitle(R.string.photo_review_title).setView(scroll)
                    .setNegativeButton(android.R.string.cancel, null)
                    .setPositiveButton(R.string.photo_review_use, null).create();
            dialog = useConfirmation;
        }
        if (preview != null) preview.setContentDescription(owner.getText(R.string.photo_review_preview));
        dialog.setOnDismissListener(ignored -> close());
        dialog.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
    }

    void show() {
        dialog.show();
        if (useConfirmation != null) {
            useConfirmation.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> confirm());
        } else {
            dialog.getWindow().getDecorView().getViewTreeObserver().addOnWindowFocusChangeListener(focused -> {
                if (!owns()) return;
                if (!focused) coverAlbumPreview();
                else if (albumPager == null) load();
            });
        }
        if (canReview()) load(); else if (selection != null) coverAlbumPreview();
    }

    private Button finishButton() {
        return useConfirmation == null ? albumFinish : useConfirmation.getButton(AlertDialog.BUTTON_POSITIVE);
    }

    private boolean ownsAlbumControl(View control) {
        return canReview() && control.isEnabled() && control.isAttachedToWindow() && control.hasWindowFocus();
    }

    private void coverAlbumPreview() {
        retireAlbumPager();
        clearPage();
        ordinal.setText("");
        status.setVisibility(View.GONE);
        albumBack.setEnabled(false);
        previous.setEnabled(false);
        next.setEnabled(false);
    }

    private void turn(int delta) {
        int target = position + delta;
        if (canReview() && target >= 0 && target < sources.size()) {
            if (albumPager != null) albumPager.setCurrentItem(target, true);
            else if (selection == null) {
                position = target;
                load();
            }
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
        if (preview != null) preview.display(null);
        if (checked != null) {
            checked.cancelPendingInputEvents();
            checked.setPressed(false);
            checked.setChecked(false);
            checked.setEnabled(false);
            albumFinish.setEnabled(false);
        }
    }

    private void toggleChecked(View view, Uri source, int token) {
        if (token != generation || !ownsAlbumControl(view)) {
            checked.setChecked(canReview() && selection.checked(sources.get(position)));
            return;
        }
        if (!selection.available(source) || !PhotoAlbumInfo.granted(owner, source)) {
            if (albumPager != null) albumPager.refreshGrants();
            clearPage();
            status.setText(R.string.photo_album_revoked);
            status.setVisibility(View.VISIBLE);
        } else if (!selection.toggle(source) && selection.count() >= selection.limit()) {
            Toast.makeText(owner, owner.getString(R.string.photo_album_review_limit, selection.limit()),
                    Toast.LENGTH_SHORT).show();
        }
        refreshSelectionControls();
    }

    private void refreshSelectionControls() {
        if (selection == null) return;
        Uri source = sources.get(position);
        checked.setChecked(selection.checked(source));
        checked.setEnabled(albumPager != null && (albumPager.pending() || albumPager.ready())
                && selection.available(source) && PhotoAlbumInfo.granted(owner, source));
        albumFinish.setText(owner.getString(R.string.photo_album_review_done, selection.count(), selection.limit()));
        // Original preview Finish remains actionable at zero; the album owns that feedback.
        albumFinish.setEnabled(true);
    }

    private void retireAlbumPager() {
        PhotoAlbumPager old = albumPager;
        albumPager = null;
        if (old != null) {
            old.retire();
            albumViewport.removeView(old);
        }
    }

    private void openAlbumPager() {
        retireAlbumPager();
        albumPager = new PhotoAlbumPager(dialog.getContext(), owner, selection, DECODE,
                this::albumPageSelected, this::albumPageChanged);
        albumViewport.addView(albumPager, ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT);
        albumPager.open(position);
    }

    private void albumPageSelected(PhotoAlbumPager pager, int index) {
        if (albumPager != pager || !canReview()) return;
        position = index;
        int token = ++generation;
        Uri source = sources.get(position);
        checked.cancelPendingInputEvents();
        checked.setPressed(false);
        checked.setOnClickListener(v -> toggleChecked(v, source, token));
        ordinal.setText(owner.getString(R.string.photo_album_review_position, position + 1, sources.size()));
        albumBack.setEnabled(true);
        previous.setEnabled(position > 0);
        next.setEnabled(position + 1 < sources.size());
        albumPageChanged(pager);
    }

    private void albumPageChanged(PhotoAlbumPager pager) {
        if (albumPager != pager || !canReview()) return;
        status.setText(owner.getString(pager.pending() ? R.string.photo_review_loading
                : pager.ready() ? R.string.photo_review_position : R.string.photo_review_unavailable,
                position + 1, sources.size()));
        status.setVisibility(pager.ready() ? View.GONE : View.VISIBLE);
        refreshSelectionControls();
    }

    private void load() {
        if (selection != null) {
            openAlbumPager();
            return;
        }
        cancelDecode();
        int token = ++generation;
        Uri source = sources.get(position);
        candidate = null;
        preview.display(null);
        status.setText(owner.getString(R.string.photo_review_loading, position + 1, sources.size()));
        previous.setEnabled(position > 0);
        next.setEnabled(position + 1 < sources.size());
        finishButton().setEnabled(false);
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
        finishButton().setEnabled(candidate != null);
    }

    private void confirm() {
        if (!canReview()) return;
        if (selection != null) {
            PhotoAlbumSelection.Preview.Finish result = selection.finish();
            if (result == PhotoAlbumSelection.Preview.Finish.RETIRED) return;
            if (result == PhotoAlbumSelection.Preview.Finish.GRANT_LOST) {
                if (albumPager != null) albumPager.refreshGrants();
                if (!selection.available(sources.get(position))) clearPage();
                refreshSelectionControls();
                status.setText(R.string.photo_album_revoked);
                status.setVisibility(View.VISIBLE);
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
        retireAlbumPager();
        cancelDecode();
        candidate = null;
        if (preview != null) preview.display(null);
        dialog.dismiss();
        dismissed.accept(this);
    }
}
