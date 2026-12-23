package com.android.launcher3;

import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.function.Predicate;

/** Selection order is independent of the current album filter and original picker order. */
final class PhotoAlbumSelection<T> {
    private final List<T> sources;
    private final Set<T> chosen = new LinkedHashSet<>();
    private final boolean single;
    private boolean closed;
    private long grantLossGeneration;

    PhotoAlbumSelection(List<T> granted) { this(granted, false); }

    PhotoAlbumSelection(List<T> granted, boolean single) {
        this.single = single;
        sources = Collections.unmodifiableList(new ArrayList<>(new LinkedHashSet<>(granted)));
    }

    List<T> sources() { return sources; }

    boolean toggle(T item) {
        if (closed || !sources.contains(item)) return false;
        if (!chosen.remove(item)) {
            if (single && !chosen.isEmpty()) return false;
            chosen.add(item);
        }
        return true;
    }

    int order(T item) {
        int index = 0;
        for (T current : chosen) {
            index++;
            if (current.equals(item)) return index;
        }
        return 0;
    }

    int count() { return chosen.size(); }

    // Only involuntary removal of a checked item advances this generation.
    void drop(T item) {
        if (chosen.remove(item)) grantLossGeneration++;
    }

    List<T> finish(Predicate<T> stillAvailable) {
        if (closed || chosen.isEmpty()) return Collections.emptyList();
        // A revoked item must not cause an implicit commit of the remaining subset.
        // Remove it from the selection and require the user to confirm again.
        if (chosen.removeIf(item -> !stillAvailable.test(item))) {
            grantLossGeneration++;
            return Collections.emptyList();
        }
        return Collections.unmodifiableList(new ArrayList<>(chosen));
    }

    Preview<T> preview(Predicate<T> stillAvailable) {
        List<T> pages = finish(stillAvailable);
        return pages.isEmpty() ? null : new Preview<>(this, pages, 0, stillAvailable);
    }

    /** Snapshot only the known, explicitly granted rows of the currently rendered folder. */
    Preview<T> previewFolder(List<T> visible, T tapped, Predicate<T> stillAvailable) {
        if (closed) return null;
        List<T> pages = new ArrayList<>();
        for (T item : sources) {
            if (visible.contains(item) && stillAvailable.test(item)) pages.add(item);
        }
        int start = pages.indexOf(tapped);
        return start < 0 ? null
                : new Preview<>(this, Collections.unmodifiableList(pages), start, stillAvailable);
    }

    /** Fixed page order; edits go to this visit's live selection, exactly like AlbumPreviewFragment. */
    static final class Preview<T> {
        enum Finish { READY, EMPTY, GRANT_LOST, RETIRED }

        private final PhotoAlbumSelection<T> album;
        private final List<T> pages;
        private final int start;
        private final Predicate<T> granted;
        private final Set<T> acknowledgedLoss = new LinkedHashSet<>();
        private boolean active = true;
        private long acknowledgedSelectionLoss;

        private Preview(PhotoAlbumSelection<T> album, List<T> pages, int start, Predicate<T> granted) {
            this.album = album;
            this.pages = pages;
            this.start = start;
            this.granted = granted;
            this.acknowledgedSelectionLoss = album.grantLossGeneration;
        }

        List<T> pages() { return pages; }
        int start() { return start; }
        boolean checked(T item) { return active && album.order(item) != 0; }
        int count() { return active ? album.count() : 0; }
        int limit() { return album.single ? 1 : album.sources.size(); }
        boolean available(T item) {
            return active && !album.closed && pages.contains(item) && granted.test(item);
        }
        boolean toggle(T item) { return available(item) && album.toggle(item); }
        Finish finish() {
            if (!active || album.closed) return Finish.RETIRED;
            boolean lost = false;
            for (T item : pages) {
                if (!granted.test(item)) {
                    album.drop(item);
                    lost |= acknowledgedLoss.add(item);
                }
            }
            List<T> remaining = album.finish(granted);
            // A queued parent refresh can drop a checked item outside our fixed pages.
            // Acknowledge all losses visible to this Finish, but never use the subset yet.
            long currentLoss = album.grantLossGeneration;
            if (lost || acknowledgedSelectionLoss != currentLoss) {
                acknowledgedSelectionLoss = currentLoss;
                return Finish.GRANT_LOST;
            }
            return remaining.isEmpty() ? Finish.EMPTY : Finish.READY;
        }
        void close() { active = false; }
    }

    void cancel() {
        closed = true;
        chosen.clear();
    }
}
