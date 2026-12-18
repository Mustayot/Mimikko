package org.mimikko.launcher.planner;

import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;

/** Row IDs survive edits; an authorization is for the particular lock instance, not just its ID. */
final class NotebookLockIndex {
    static String folder(long id) { return key("folder:", id); }
    static String file(long id) { return key("entry:", id); }

    private static String key(String kind, long id) {
        if (id <= 0) throw new IllegalArgumentException();
        return kind + id;
    }

    static final class Visit {
        private final Map<String, Long> admitted = new HashMap<>();
        private boolean closed;

        boolean admits(Map<String, Long> required) {
            return required.isEmpty() || (!closed && admitted.entrySet().containsAll(required.entrySet()));
        }

        void admit(Map<String, Long> required) {
            if (closed) throw new IllegalStateException();
            admitted.putAll(required);
        }

        void retain(Map<String, Long> current) { admitted.entrySet().retainAll(current.entrySet()); }

        void reset() { admitted.clear(); }

        void close() { closed = true; reset(); }
    }

    private final Map<String, Long> locks;

    NotebookLockIndex(Map<String, Long> locks) { this.locks = new HashMap<>(locks); }

    boolean hasAny() { return !locks.isEmpty(); }

    boolean contains(String target) { return locks.containsKey(target); }

    Map<String, Long> ancestors(FolderIndex folders, int parent) {
        Map<String, Long> required = new LinkedHashMap<>();
        for (int id = parent; id > 0; id = folders.get(id).parent) add(required, folder(id));
        return required;
    }

    Map<String, Long> required(FolderIndex folders, String target, int parent) {
        Map<String, Long> required = ancestors(folders, parent);
        if (target != null) add(required, target);
        return required;
    }

    private void add(Map<String, Long> required, String target) {
        Long seal = locks.get(target);
        if (seal != null) required.put(target, seal);
    }
}
