package com.android.launcher3;

import android.graphics.Bitmap;
import android.net.Uri;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Predicate;

/** One bounded, unpublished M207 Album visit. No provider or durable storage is owned here. */
final class FeedbackAlbumVisit {
    enum Source { DOCUMENTS, STILL, VIDEO }

    // Five committed + checked is the product limit. Keep at most two additional
    // bounded poster slots across this draft/visit, never an unbounded gallery.
    private static final int EXTRA_POSTERS = 2;
    private final int capacity;
    private final Map<Uri, Bitmap> frames = new LinkedHashMap<>();
    private final Map<Uri, Long> videos = new LinkedHashMap<>();
    private final Set<Uri> chosen = new LinkedHashSet<>();
    private final Set<Uri> captures = new LinkedHashSet<>();
    private boolean retired;

    FeedbackAlbumVisit(int capacity) { this.capacity = capacity; }

    int capacity() { return capacity; }
    boolean inventoryFull() { return frames.size() >= capacity + EXTRA_POSTERS; }
    int remaining() {
        return retired ? 0 : Math.min(capacity - chosen.size(), capacity + EXTRA_POSTERS - frames.size());
    }
    int count() { return chosen.size(); }
    boolean contains(Uri item) { return !retired && frames.containsKey(item); }
    boolean captured(Uri item) { return contains(item) && captures.contains(item); }
    Bitmap frame(Uri item) { return frames.get(item); }
    Long duration(Uri item) { return videos.get(item); }
    List<Uri> order() { return new ArrayList<>(frames.keySet()); }
    List<Uri> selected() { return new ArrayList<>(chosen); }

    int checkedOrder(Uri item) {
        int index = 0;
        for (Uri value : chosen) {
            ++index;
            if (value.equals(item)) return index;
        }
        return 0;
    }

    boolean allGranted(Predicate<Uri> granted) {
        return !retired && frames.keySet().stream().allMatch(granted);
    }

    boolean append(Map<Uri, Bitmap> offered, Map<Uri, Long> durations, boolean capture) {
        if (retired || offered.isEmpty() || offered.size() > remaining()
                || (capture && offered.size() != 1) || !offered.keySet().containsAll(durations.keySet())) return false;
        for (Map.Entry<Uri, Bitmap> item : offered.entrySet()) {
            if (item.getKey() == null || item.getValue() == null || contains(item.getKey())
                    || !(capture ? "urn" : "content").equals(item.getKey().getScheme())) return false;
        }
        if (capture) {
            // AlbumFragment.e inserts the new capture after the camera tile,
            // while cFY appends it to the existing checked sequence.
            Map<Uri, Bitmap> previous = new LinkedHashMap<>(frames);
            frames.clear();
            frames.putAll(offered);
            frames.putAll(previous);
            captures.addAll(offered.keySet());
        } else {
            frames.putAll(offered);
        }
        videos.putAll(durations);
        chosen.addAll(offered.keySet());
        return true;
    }

    boolean toggle(Uri item) {
        if (!contains(item)) return false;
        if (chosen.remove(item)) return true;
        return chosen.size() < capacity && chosen.add(item);
    }

    void remove(Uri item) {
        if (!contains(item)) return;
        chosen.remove(item);
        captures.remove(item);
        videos.remove(item);
        // A mounted thumbnail or queued draw may have held this frame.
        frames.remove(item);
    }

    Map<Uri, Bitmap> snapshot(List<Uri> pages) {
        Map<Uri, Bitmap> result = new LinkedHashMap<>();
        for (Uri item : pages) if (contains(item)) result.put(item, frames.get(item));
        return result;
    }

    Map<Uri, Long> durations(List<Uri> pages) {
        Map<Uri, Long> result = new LinkedHashMap<>();
        for (Uri item : pages) if (contains(item) && videos.containsKey(item)) result.put(item, videos.get(item));
        return result;
    }

    void retire() {
        retired = true;
        frames.clear();
        videos.clear();
        chosen.clear();
        captures.clear();
    }
}
