package com.android.launcher3;

import android.app.Dialog;
import android.graphics.Bitmap;
import android.net.Uri;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.function.BiConsumer;

/** One foreground draft visit owns this review. Originals are not opened by another app. */
final class FeedbackMediaReview {
    final Dialog window;
    private final FeedbackDraftActivity owner;
    private final Map<Uri, Bitmap> items;
    private final Map<Uri, Long> videos;
    private final PhotoAlbumSelection<Uri> selection;
    private final List<Uri> order;
    private final PhotoReviewImage image;
    private final Button previous, next, done;
    private final CheckBox checked;
    private final TextView position, duration;
    private final BiConsumer<FeedbackMediaReview, List<Uri>> commit;
    private int index;

    FeedbackMediaReview(FeedbackDraftActivity owner, Map<Uri, Bitmap> items, Map<Uri, Long> videos,
            BiConsumer<FeedbackMediaReview, List<Uri>> commit) {
        this.owner = owner;
        this.items = items;
        this.videos = videos;
        this.commit = commit;
        order = new ArrayList<>(items.keySet());
        selection = new PhotoAlbumSelection<>(order);
        for (Uri item : order) selection.toggle(item);
        window = new Dialog(owner, R.style.PhotoAlbumReviewPage);
        window.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        window.setContentView(R.layout.photo_album_review);
        window.getWindow().setLayout(-1, -1);
        window.setCanceledOnTouchOutside(false);
        FrameLayout viewport = window.findViewById(R.id.photo_album_review_viewport);
        image = new PhotoReviewImage(owner, this::turn);
        viewport.addView(image, new FrameLayout.LayoutParams(-1, -1));
        position = window.findViewById(R.id.photo_album_review_position);
        duration = window.findViewById(R.id.photo_album_review_status);
        previous = window.findViewById(R.id.photo_album_review_previous);
        next = window.findViewById(R.id.photo_album_review_next);
        checked = window.findViewById(R.id.photo_album_review_checked);
        checked.setText(R.string.feedback_include);
        done = window.findViewById(R.id.photo_album_review_finish);
        window.findViewById(R.id.photo_album_review_back).setOnClickListener(v -> window.dismiss());
        previous.setOnClickListener(v -> turn(-1));
        next.setOnClickListener(v -> turn(1));
        checked.setOnClickListener(v -> {
            if (!owns() || !grants()) return;
            selection.toggle(order.get(index));
            render();
        });
        done.setOnClickListener(v -> {
            if (!owns() || !grants()) return;
            List<Uri> selected = selection.finish(this::granted);
            if (selected.isEmpty() && selection.count() != 0) { window.dismiss(); return; }
            image.display(null);
            commit.accept(this, selected);
            window.dismiss();
        });
        window.getWindow().getDecorView().getViewTreeObserver().addOnWindowFocusChangeListener(focused -> {
            if (focused) render();
            else image.display(null);
        });
    }

    private boolean owns() { return owner.ownsReview(this) && window.isShowing() && window.getWindow().getDecorView().hasWindowFocus(); }
    private boolean granted(Uri item) { return PhotoAlbumInfo.granted(owner, item); }
    private boolean grants() {
        for (Uri item : order) if (!granted(item)) { image.display(null); window.dismiss(); return false; }
        return true;
    }
    private void turn(int delta) {
        if (!owns()) return;
        index = Math.max(0, Math.min(order.size() - 1, index + delta));
        render();
    }
    private void render() {
        if (!owns() || !grants()) return;
        Uri item = order.get(index);
        image.display(items.get(item));
        Long ms = videos.get(item);
        duration.setVisibility(ms == null ? View.GONE : View.VISIBLE);
        duration.setText(ms == null ? "" : FeedbackVideoPoster.time(ms));
        checked.setChecked(selection.order(item) != 0);
        previous.setEnabled(index > 0);
        next.setEnabled(index < order.size() - 1);
        position.setText(owner.getString(R.string.photo_album_review_position, index + 1, order.size()));
        done.setText(owner.getString(R.string.photo_album_review_done, selection.count(), order.size()));
        done.setEnabled(true);
    }
    void release() {
        image.display(null);
        selection.cancel();
        // Some posters may already have been drawn. Dropping references is safe for queued draws.
        items.clear();
    }
}
