package com.android.launcher3;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.net.Uri;
import android.support.v4.view.PagerAdapter;
import android.support.v4.view.ViewPager;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;

import java.io.IOException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.FutureTask;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.function.BiConsumer;
import java.util.function.Consumer;

/** One focused Album Preview visit. The native pager moves pages; reads never enlarge its grants. */
final class PhotoAlbumPager extends ViewPager {
    private enum State { EMPTY, LOADING, READY, UNAVAILABLE }

    private final Activity owner;
    private final PhotoAlbumSelection.Preview<Uri> selection;
    private final List<Uri> sources;
    private final ThreadPoolExecutor decode;
    private final BiConsumer<PhotoAlbumPager, Integer> selected;
    private final Consumer<PhotoAlbumPager> changed;
    private final Map<Integer, Page> pages = new HashMap<>();
    private int position;
    private boolean active, mounting, cancelGesture;
    private Flight flight;

    PhotoAlbumPager(Context context, Activity owner, PhotoAlbumSelection.Preview<Uri> selection,
            ThreadPoolExecutor decode, BiConsumer<PhotoAlbumPager, Integer> selected,
            Consumer<PhotoAlbumPager> changed) {
        super(context);
        this.owner = owner;
        this.selection = selection;
        this.sources = selection.pages();
        this.decode = decode;
        this.selected = selected;
        this.changed = changed;
        setOffscreenPageLimit(1);
        addOnPageChangeListener(new SimpleOnPageChangeListener() {
            @Override public void onPageSelected(int index) {
                if (!active || mounting || index == position) return;
                select(index);
            }
        });
    }

    void open(int index) {
        active = mounting = true;
        position = index;
        setAdapter(new Pages());
        setCurrentItem(index, false);
        mounting = false;
        select(index);
    }

    private void select(int index) {
        if (!active || index < 0 || index >= sources.size()) return;
        position = index;
        Page current = page(index);
        if (flight != null && flight.page != current && current.state == State.EMPTY) cancel();
        trim();
        selected.accept(this, index);
        refreshGrants();
        pump();
    }

    private Page page(int index) {
        Page existing = pages.get(index);
        if (existing != null) return existing;
        Page created = new Page(index);
        pages.put(index, created);
        return created;
    }

    private boolean near(Page page) {
        return Math.abs(page.index - position) <= 1;
    }

    private boolean granted(Page page) {
        return selection.available(page.source) && PhotoAlbumInfo.granted(owner, page.source);
    }

    private boolean ownsWindow() {
        return active && hasWindowFocus() && !owner.isFinishing() && !owner.isDestroyed();
    }

    private void trim() {
        for (Iterator<Page> it = pages.values().iterator(); it.hasNext();) {
            Page page = it.next();
            if (near(page)) continue;
            if (flight != null && flight.page == page) cancel();
            page.clear();
            if (!page.mounted) it.remove();
        }
    }

    void refreshGrants() {
        if (!active) return;
        boolean currentChanged = false, cancelledRead = false;
        for (Page page : pages.values()) {
            if (!near(page) || page.state == State.UNAVAILABLE || granted(page)) continue;
            if (flight != null && flight.page == page) {
                cancel();
                cancelledRead = true;
            }
            page.clear();
            page.state = State.UNAVAILABLE;
            currentChanged |= page.index == position;
        }
        if (currentChanged) changed.accept(this);
        // Only the live owner may refill the interrupted serial queue, and
        // only after every newly revoked page has been marked unavailable.
        // A retired completion must not become a scheduling callback.
        if (cancelledRead) pump();
    }

    @Override protected void dispatchDraw(Canvas canvas) {
        // Recheck at presentation too: a decoded neighbour may have lost its grant
        // after completion but before the next drag reveals it.
        refreshGrants();
        if (ownsWindow()) super.dispatchDraw(canvas);
    }

    boolean pending() {
        State state = page(position).state;
        return state == State.EMPTY || state == State.LOADING;
    }

    boolean ready() { return page(position).state == State.READY; }

    private void pump() {
        if (!ownsWindow() || flight != null) return;
        for (int index : new int[]{position, position + 1, position - 1}) {
            if (index < 0 || index >= sources.size()) continue;
            Page page = page(index);
            if (page.state != State.EMPTY) continue;
            if (!granted(page)) {
                page.state = State.UNAVAILABLE;
                if (index == position) changed.accept(this);
                continue;
            }
            Flight next = new Flight(page);
            flight = next;
            page.state = State.LOADING;
            next.task = new FutureTask<>(() -> {
                Bitmap result;
                try {
                    result = PhotoAlbumInfo.granted(owner, page.source)
                            ? next.load.read(owner.getContentResolver(), page.source) : null;
                } catch (IOException | RuntimeException | OutOfMemoryError unavailable) {
                    result = null;
                }
                Bitmap image = result;
                owner.runOnUiThread(() -> complete(next, image));
                return null;
            });
            try {
                decode.execute(next.task);
            } catch (RejectedExecutionException saturated) {
                complete(next, null);
            }
            return;
        }
    }

    private void complete(Flight done, Bitmap image) {
        if (!ownsWindow() || flight != done) return;
        flight = null;
        Page page = done.page;
        if (pages.get(page.index) != page || !near(page)) return;
        boolean available = granted(page);
        page.state = available && image != null ? State.READY : State.UNAVAILABLE;
        page.view.display(page.state == State.READY ? image : null);
        if (page.index == position) changed.accept(this);
        pump();
    }

    private void cancel() {
        Flight old = flight;
        if (old == null) return;
        flight = null;
        old.load.cancel();
        old.task.cancel(true);
        decode.remove(old.task);
        old.page.clear();
    }

    void retire() {
        if (!active) return;
        active = false;
        cancel();
        for (Page page : pages.values()) page.clear();
        setAdapter(null);
        pages.clear();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused && active) {
            refreshGrants();
            pump();
        }
    }

    void rebaseAtPhotoEdge(MotionEvent event) {
        if (!ownsWindow() || cancelGesture) return;
        MotionEvent down = MotionEvent.obtain(event);
        down.setAction(MotionEvent.ACTION_DOWN);
        try { super.onInterceptTouchEvent(down); }
        catch (IllegalArgumentException invalidPointer) { /* Original FixViewPager guard. */ }
        finally { down.recycle(); }
    }

    @Override public boolean onInterceptTouchEvent(MotionEvent event) {
        if (!ownsWindow()) return false;
        if (event.getActionMasked() == MotionEvent.ACTION_DOWN) cancelGesture = false;
        if (event.getPointerCount() > 1) return false;
        // The album's original FixViewPager protects pointer-index failures in intercept.
        try {
            return !cancelGesture && super.onInterceptTouchEvent(event);
        } catch (IllegalArgumentException invalidPointer) {
            return false;
        }
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        if (!ownsWindow()) return false;
        if (event.getActionMasked() == MotionEvent.ACTION_DOWN) cancelGesture = false;
        // If the pager already owns a drag when the second finger arrives, cancel
        // that drag back to its selected page instead of promoting a pinch to a turn.
        if (!cancelGesture && event.getPointerCount() > 1) {
            MotionEvent cancel = MotionEvent.obtain(event);
            cancel.setAction(MotionEvent.ACTION_CANCEL);
            try { super.onTouchEvent(cancel); } finally { cancel.recycle(); }
            cancelGesture = true;
        }
        return cancelGesture || super.onTouchEvent(event);
    }

    private final class Page {
        final int index;
        final Uri source;
        final PhotoReviewImage view;
        State state = State.EMPTY;
        boolean mounted;

        Page(int index) {
            this.index = index;
            source = sources.get(index);
            view = new PhotoReviewImage(getContext());
            view.setContentDescription(owner.getText(R.string.photo_review_preview));
        }

        void clear() {
            state = State.EMPTY;
            view.display(null);
        }
    }

    private final class Flight {
        final Page page;
        final PhotoReviewLoad load = new PhotoReviewLoad();
        FutureTask<Void> task;
        Flight(Page page) { this.page = page; }
    }

    private final class Pages extends PagerAdapter {
        @Override public int getCount() { return sources.size(); }

        @Override public boolean isViewFromObject(View view, Object object) {
            return view == ((Page) object).view;
        }

        @Override public Object instantiateItem(ViewGroup container, int index) {
            Page page = page(index);
            page.mounted = true;
            container.addView(page.view);
            return page;
        }

        @Override public void destroyItem(ViewGroup container, int index, Object object) {
            Page page = (Page) object;
            container.removeView(page.view);
            page.mounted = false;
            if (active && near(page)) return;
            if (flight != null && flight.page == page) cancel();
            page.clear();
            if (pages.get(index) == page) pages.remove(index);
        }
    }
}
