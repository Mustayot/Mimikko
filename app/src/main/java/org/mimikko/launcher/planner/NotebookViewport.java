package org.mimikko.launcher.planner;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Objects;

/** In-memory return position for the active, secure Notebook surface only. */
final class NotebookViewport {
    private static final int LIMIT = 24;
    private final Map<Place, Integer> bookmarks = new LinkedHashMap<>(LIMIT, .75f, true);
    private Place displayed;
    private long presentation;

    static final class Place {
        private final int folder, resultFolder;
        private final String submitted;
        private final boolean moving;

        Place(int folder, int resultFolder, String submitted, boolean moving) {
            this.folder = folder;
            this.resultFolder = resultFolder;
            this.submitted = submitted;
            this.moving = moving;
        }

        @Override public boolean equals(Object other) {
            if (!(other instanceof Place)) return false;
            Place place = (Place) other;
            return folder == place.folder && resultFolder == place.resultFolder && moving == place.moving
                    && Objects.equals(submitted, place.submitted);
        }

        @Override public int hashCode() { return Objects.hash(folder, resultFolder, submitted, moving); }
    }

    int enter(Place next, int y) {
        if (displayed != null) {
            bookmarks.put(displayed, y);
            if (bookmarks.size() > LIMIT) bookmarks.remove(bookmarks.keySet().iterator().next());
        }
        displayed = next;
        presentation++;
        Integer previous = bookmarks.get(next);
        return previous == null ? 0 : previous;
    }

    void submitted(Place next) {
        displayed = next;
        presentation++;
        bookmarks.remove(next);
    }

    long presentation() { return presentation; }

    boolean current(long expected) { return displayed != null && expected == presentation; }

    void close() {
        displayed = null;
        presentation++;
        bookmarks.clear();
    }
}
