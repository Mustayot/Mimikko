package org.mimikko.launcher.planner;

import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.LinkedHashMap;
import java.util.Map;

/** An immutable snapshot of ordinary user folders. Negative preset IDs are never writable rows. */
final class FolderIndex {
    static final int LIMIT = 128;

    static final class Folder {
        final int id;
        final int parent;
        final long version;
        final String title;

        Folder(int id, int parent, long version, String title) {
            if (id <= 0 || version < 1 || title.trim().isEmpty() || title.length() > 1024
                    || title.indexOf('\0') >= 0) throw new IllegalArgumentException();
            this.id = id;
            this.parent = parent;
            this.version = version;
            this.title = title;
        }
    }

    private final Map<Integer, Folder> folders = new LinkedHashMap<>();

    FolderIndex(Collection<Folder> rows) {
        if (rows.size() > LIMIT) throw new IllegalArgumentException();
        for (Folder row : rows) {
            if (folders.put(row.id, row) != null) throw new IllegalArgumentException();
        }
        for (Folder row : rows) root(row.id);
    }

    int size() {
        return folders.size();
    }

    Folder get(int id) {
        Folder row = folders.get(id);
        if (row == null) throw new IllegalArgumentException();
        return row;
    }

    boolean contains(int id) {
        return folders.containsKey(id);
    }

    boolean current(Folder expected) {
        Folder current = folders.get(expected.id);
        return current != null && current.version == expected.version && current.parent == expected.parent
                && current.title.equals(expected.title);
    }

    boolean unchangedPath(FolderIndex previous, int parent) {
        if (parent <= 0) root(parent);
        for (int id = parent; id > 0; id = get(id).parent) {
            if (!previous.contains(id) || !current(previous.get(id))) return false;
        }
        return true;
    }

    int root(int parent) {
        int remaining = folders.size();
        while (parent > 0 && remaining-- > 0) parent = get(parent).parent;
        if (parent != Notebook.MEMOS && parent != Notebook.CHECKLISTS) throw new IllegalArgumentException();
        return parent;
    }

    boolean inside(int folder, int ancestor) {
        for (int id = folder; id > 0; id = get(id).parent) {
            if (id == ancestor) return true;
        }
        return false;
    }

    List<Folder> subtree(int source) {
        get(source);  // Only actual user folders, never a preset or search result root.
        List<Folder> result = new ArrayList<>();
        for (Folder row : folders.values()) {
            if (inside(row.id, source)) result.add(row);
        }
        return result;
    }

    boolean unchangedSubtree(FolderIndex previous, int source) {
        List<Folder> expected = previous.subtree(source);
        return contains(source) && subtree(source).size() == expected.size()
                && expected.stream().allMatch(this::current);
    }

    boolean canMove(int source, int destination) {
        if (get(source).parent == destination || root(source) != root(destination)) return false;
        return !inside(destination, source);
    }

    static int rootOf(Reminder.Kind kind) {
        if (kind == Reminder.Kind.NOTE) return Notebook.MEMOS;
        if (kind == Reminder.Kind.TODO) return Notebook.CHECKLISTS;
        throw new IllegalArgumentException();
    }

    int forEditor(int parent, Reminder.Kind kind) {
        int category = rootOf(kind);
        return parent > 0 && root(parent) == category ? parent : category;
    }

    // NoteDbManager uses the descending title, not a row count. Match literal siblings only.
    // Lexical ordering can choose (9) before (10); skip occupied candidates rather than colliding.
    static String unique(String name, Collection<String> siblings) {
        if (name.trim().isEmpty() || name.length() > 1024 || name.indexOf('\0') >= 0) {
            throw new IllegalArgumentException();
        }
        String highest = null;
        for (String sibling : siblings) {
            if ((name.equals(sibling) || (sibling.startsWith(name + "(") && sibling.endsWith(")")))
                    && (highest == null || sibling.compareTo(highest) > 0)) highest = sibling;
        }
        if (highest == null) return name;
        long number = 0;
        if (!name.equals(highest)) {
            try {
                number = Math.max(0, Integer.parseInt(highest.substring(highest.lastIndexOf('(') + 1,
                        highest.length() - 1)));
            } catch (NumberFormatException ignored) {
                // Non-numeric suffixes restart at one.
            }
        }
        String result;
        do {
            result = name + "(" + (++number) + ")";
        } while (siblings.contains(result));
        if (result.length() > 1024) throw new IllegalArgumentException();
        return result;
    }
}
