package com.android.launcher3;

import android.app.Dialog;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.net.Uri;
import android.support.v4.view.PagerAdapter;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.BiConsumer;

/** One foreground draft visit owns this review and its already-admitted stills/posters. */
final class FeedbackMediaReview {
    final Dialog window;
    private final FeedbackDraftActivity owner;
    private final Map<Uri, Bitmap> items;
    private final Map<Uri, Long> videos;
    private final PhotoAlbumSelection<Uri> selection;
    private final List<Uri> order;
    private final FrameLayout viewport;
    private final Button previous, next, done, back;
    private final CheckBox checked;
    private final TextView position, duration;
    private final BiConsumer<FeedbackMediaReview, List<Uri>> commit;
    private final BiConsumer<FeedbackMediaReview, Uri> toggled;
    private ReviewPager pager;
    private int index, generation;
    private boolean refused, released, finishing;

    FeedbackMediaReview(FeedbackDraftActivity owner, Map<Uri, Bitmap> items, Map<Uri, Long> videos,
            BiConsumer<FeedbackMediaReview, List<Uri>> commit) {
        this(owner, items, videos, new ArrayList<>(items.keySet()), (sender, item) -> {}, 0, commit);
    }

    FeedbackMediaReview(FeedbackDraftActivity owner, Map<Uri, Bitmap> items, Map<Uri, Long> videos,
            List<Uri> selected, BiConsumer<FeedbackMediaReview, Uri> toggled, int start,
            BiConsumer<FeedbackMediaReview, List<Uri>> commit) {
        this.owner = owner;
        this.items = items;
        this.videos = videos;
        this.commit = commit;
        this.toggled = toggled;
        order = new ArrayList<>(items.keySet());
        index = start;
        selection = new PhotoAlbumSelection<>(order);
        for (Uri item : selected) if (items.containsKey(item)) selection.toggle(item);
        window = new Dialog(owner, R.style.PhotoAlbumReviewPage);
        window.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        View page = View.inflate(window.getContext(), R.layout.photo_album_review, null);
        viewport = page.findViewById(R.id.photo_album_review_viewport);
        position = page.findViewById(R.id.photo_album_review_position);
        duration = page.findViewById(R.id.photo_album_review_status);
        previous = page.findViewById(R.id.photo_album_review_previous);
        next = page.findViewById(R.id.photo_album_review_next);
        checked = page.findViewById(R.id.photo_album_review_checked);
        checked.setText(R.string.feedback_include);
        done = page.findViewById(R.id.photo_album_review_finish);
        back = page.findViewById(R.id.photo_album_review_back);
        int match = ViewGroup.LayoutParams.MATCH_PARENT;
        window.setContentView(page, new ViewGroup.LayoutParams(match, match));
        window.getWindow().setLayout(match, match);
        window.setCanceledOnTouchOutside(false);
        clearControls();
        window.getWindow().getDecorView().getViewTreeObserver().addOnWindowFocusChangeListener(focused -> {
            if (released) return;
            if (!focused) retirePager();
            else if (pager == null && owns() && grants()) openPager();
        });
    }

    private boolean owns() {
        return !refused && !released && !finishing && owner.ownsReview(this)
                && window.isShowing() && window.getWindow().getDecorView().hasWindowFocus();
    }

    private boolean granted(Uri item) { return owner.attachmentAvailable(item); }

    private boolean allGranted() {
        if (!owner.reviewAlbumGranted(this)) return false;
        for (Uri item : order) if (!granted(item)) return false;
        return true;
    }

    private boolean grants() {
        if (allGranted()) return true;
        refuse(false);
        return false;
    }

    private void refuse(boolean deferDismiss) {
        if (refused || released) return;
        refused = true;
        if (pager != null) pager.clearFrames();
        clearControls();
        // Withdraw frames and authority now, but do not remove a pager while
        // its parent may be traversing or populating native children.
        if (deferDismiss) {
            viewport.post(() -> {
                if (refused && !released && window.isShowing()) window.dismiss();
            });
        } else {
            window.dismiss();
        }
    }

    private void openPager() {
        ReviewPager next = new ReviewPager();
        pager = next;
        viewport.addView(next, ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        next.open(index);
    }

    private void retirePager() {
        ReviewPager old = pager;
        pager = null;
        clearControls();
        if (old != null) {
            old.retire();
            viewport.removeView(old);
        }
    }

    private void clearControls() {
        ++generation;
        for (Button control : new Button[]{previous, next, checked, done, back}) {
            control.cancelPendingInputEvents();
            control.setPressed(false);
            control.setEnabled(false);
        }
        checked.setChecked(false);
        position.setText("");
        duration.setText("");
        duration.setVisibility(View.GONE);
        done.setText("");
    }

    private boolean ownsPage(ReviewPager expected, int token, View view) {
        return owns() && pager == expected && generation == token && expected.ownsWindow()
                && view.isEnabled() && view.isAttachedToWindow() && view.hasWindowFocus();
    }

    private void bindPage(ReviewPager expected, int target) {
        if (pager != expected || !owns()) return;
        if (!allGranted()) { refuse(true); return; }
        index = target;
        int token = ++generation;
        Uri item = order.get(index);
        for (Button control : new Button[]{previous, next, checked, done, back}) {
            control.cancelPendingInputEvents();
            control.setPressed(false);
        }
        previous.setEnabled(index > 0);
        next.setEnabled(index < order.size() - 1);
        checked.setEnabled(true);
        done.setEnabled(true);
        back.setEnabled(true);
        position.setText(owner.getString(R.string.photo_album_review_position, index + 1, order.size()));
        Long ms = videos.get(item);
        duration.setVisibility(ms == null ? View.GONE : View.VISIBLE);
        duration.setText(ms == null ? "" : FeedbackVideoPoster.time(ms));
        renderSelection();
        previous.setOnClickListener(v -> turn(expected, token, v, -1));
        next.setOnClickListener(v -> turn(expected, token, v, 1));
        checked.setOnClickListener(v -> {
            if (!ownsPage(expected, token, v)) {
                checked.setChecked(owns() && selection.order(order.get(index)) != 0);
                return;
            }
            if (!grants()) return;
            if (selection.toggle(item)) toggled.accept(this, item);
            renderSelection(); // Never reset the current image's inspection transform.
        });
        back.setOnClickListener(v -> {
            if (ownsPage(expected, token, v)) window.dismiss();
        });
        done.setOnClickListener(v -> {
            if (!ownsPage(expected, token, v) || !grants()) return;
            List<Uri> selected = selection.finish(this::granted);
            if (!allGranted() || (selected.isEmpty() && selection.count() != 0)) { refuse(false); return; }
            finishing = true;
            retirePager();
            try {
                commit.accept(this, selected);
            } finally {
                window.dismiss();
            }
        });
    }

    private void turn(ReviewPager expected, int token, View control, int delta) {
        if (!ownsPage(expected, token, control) || !grants()) return;
        int target = index + delta;
        if (target >= 0 && target < order.size()) expected.setCurrentItem(target, true);
    }

    private void renderSelection() {
        checked.setChecked(selection.order(order.get(index)) != 0);
        done.setText(owner.getString(R.string.photo_album_review_done, selection.count(), order.size()));
    }

    void release() {
        if (released) return;
        released = true;
        retirePager();
        selection.cancel();
        // Some posters may already have been drawn. Dropping references is safe for queued draws.
        items.clear();
    }

    /** No decoder or provider is reachable here: all frames were admitted by the draft visit. */
    private final class ReviewPager extends PhotoReviewPager {
        private final Set<PhotoReviewImage> mounted = new HashSet<>();
        private boolean active, mounting;

        ReviewPager() {
            super(window.getContext());
            // GalleryAlbumActivity.aqV retains two pages for three entries,
            // and three for larger offers. These are already bounded decoded
            // frames, not the file-backed album pager's read queue.
            setOffscreenPageLimit(order.size() > 3 ? 3 : order.size() == 3 ? 2 : 1);
            addOnPageChangeListener(new SimpleOnPageChangeListener() {
                @Override public void onPageSelected(int page) {
                    if (ownsWindow() && !mounting) bindPage(ReviewPager.this, page);
                }
            });
        }

        void open(int selected) {
            active = mounting = true;
            setAdapter(new PagerAdapter() {
                @Override public int getCount() { return order.size(); }

                @Override public boolean isViewFromObject(View view, Object object) {
                    return view == object;
                }

                @Override public Object instantiateItem(ViewGroup container, int page) {
                    PhotoReviewImage image = new PhotoReviewImage(getContext());
                    image.setContentDescription(owner.getText(R.string.photo_review_preview));
                    mounted.add(image);
                    container.addView(image);
                    if (active && pager == ReviewPager.this && owns()) {
                        if (allGranted()) image.display(items.get(order.get(page)));
                        else refuse(true);
                    }
                    return image;
                }

                @Override public void destroyItem(ViewGroup container, int page, Object object) {
                    PhotoReviewImage image = (PhotoReviewImage) object;
                    image.display(null);
                    mounted.remove(image);
                    container.removeView(image);
                }
            });
            setCurrentItem(selected, false);
            mounting = false;
            if (active && pager == this && owns()) bindPage(this, selected);
        }

        @Override boolean ownsWindow() {
            return active && pager == this && owns() && hasWindowFocus();
        }

        @Override protected void dispatchDraw(Canvas canvas) {
            if (!ownsWindow()) return;
            if (!allGranted()) { refuse(true); return; }
            super.dispatchDraw(canvas);
        }

        void clearFrames() {
            for (PhotoReviewImage image : mounted) image.display(null);
        }

        void retire() {
            active = false;
            clearFrames();
            setAdapter(null);
            mounted.clear();
        }
    }
}
