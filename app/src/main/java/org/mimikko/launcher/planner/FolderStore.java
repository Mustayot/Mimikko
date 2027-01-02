package org.mimikko.launcher.planner;

import android.content.ContentValues;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/** Called under the Planner journal lock. User operations commit atomically. */
final class FolderStore {
    static final String FILE_PARENT = "CAST(CASE kind WHEN 'NOTE' THEN COALESCE(note_parent,-100) "
            + "WHEN 'TODO' THEN COALESCE(note_parent,-101) END AS INTEGER)";
    private final SQLiteDatabase db;

    FolderStore(SQLiteDatabase db) {
        this.db = db;
    }

    static void create(SQLiteDatabase db) {
        db.execSQL("CREATE TABLE note_folders(id INTEGER PRIMARY KEY AUTOINCREMENT,version INTEGER NOT NULL,"
                + "parent INTEGER NOT NULL,title TEXT NOT NULL,updated INTEGER NOT NULL,UNIQUE(parent,title))");
    }

    FolderIndex index() {
        return new FolderIndex(folders(Notebook.ROOT, null));
    }

    List<FolderIndex.Folder> folders(int parent, String query) {
        boolean all = query == null && parent == Notebook.ROOT;
        String filter = all ? "" : query == null ? " WHERE parent=?" : " WHERE title LIKE ?";
        String value = query == null ? Integer.toString(parent) : "%" + query + "%";
        List<FolderIndex.Folder> result = new ArrayList<>();
        try (Cursor rows = db.rawQuery("SELECT id,parent,version,title FROM note_folders"
                + filter + " ORDER BY updated DESC,id DESC", all ? null : new String[]{value})) {
            while (rows.moveToNext()) {
                result.add(new FolderIndex.Folder(rows.getInt(0), rows.getInt(1), rows.getLong(2), rows.getString(3)));
            }
        }
        return result;
    }

    int parent(Reminder file, boolean moving) {
        String sql = "SELECT " + FILE_PARENT + ",body,CASE kind WHEN 'NOTE' THEN note_document IS NOT NULL "
                + "WHEN 'TODO' THEN todo_document IS NOT NULL END FROM entries WHERE id=? AND version=? AND kind=?";
        try (Cursor row = db.rawQuery(sql, new String[]{Long.toString(file.id),
                Long.toString(file.version), file.kind.name()})) {
            if (!row.moveToNext() || !file.text.equals(row.getString(1))) throw new Planner.StaleEdit();
            if (moving && row.getInt(2) != 1) throw new IllegalArgumentException();
            return row.getInt(0);
        }
    }

    boolean hasNote(Reminder file) {
        try (Cursor row = db.rawQuery("SELECT note_document IS NOT NULL FROM entries WHERE id=? AND version=?",
                new String[]{Long.toString(file.id), Long.toString(file.version)})) {
            if (!row.moveToNext()) throw new Planner.StaleEdit();
            return row.getInt(0) == 1;
        }
    }

    private String title(int parent, String request, int folderId, long fileId) {
        List<String> names = new ArrayList<>();
        String sql = "SELECT title FROM note_folders WHERE parent=? AND id<>? UNION ALL "
                + "SELECT body FROM entries WHERE " + FILE_PARENT + "=? AND id<>?";
        String key = Integer.toString(parent);
        String[] args = {key, Integer.toString(folderId), key, Long.toString(fileId)};
        try (Cursor rows = db.rawQuery(sql, args)) {
            while (rows.moveToNext()) names.add(rows.getString(0));
        }
        return FolderIndex.unique(request, names);
    }

    int editorParent(Reminder old, Reminder.Kind kind, FolderIndex.Folder folder) {
        FolderIndex index = index();
        if (old != null) {
            int parent = parent(old, false);
            if (index.root(parent) != FolderIndex.rootOf(kind)) throw new IllegalArgumentException();
            return parent;
        }
        if (folder == null) return FolderIndex.rootOf(kind);
        if (!index.current(folder)) throw new Planner.StaleEdit();
        return index.forEditor(folder.id, kind);
    }

    String fileTitle(int parent, String requested, Reminder old) {
        return title(parent, requested, 0, old == null ? 0 : old.id);
    }

    // NoteDbManager title LIKE '' OR '(%)', ordered COLLATE NOCASE DESC.
    // An empty request is special only for a previously admitted typed Memo.
    String clearedMemoTitle(int parent, Reminder file) {
        if (file == null || file.kind != Reminder.Kind.NOTE || !hasNote(file)) {
            throw new IllegalArgumentException();
        }
        String key = Integer.toString(parent);
        String sql = "SELECT title FROM (SELECT title FROM note_folders WHERE parent=? UNION ALL "
                + "SELECT body AS title FROM entries WHERE " + FILE_PARENT + "=? AND id<>?) "
                + "WHERE title LIKE ? OR title LIKE ? ORDER BY title COLLATE NOCASE DESC LIMIT 1";
        try (Cursor rows = db.rawQuery(sql, new String[]{key, key, Long.toString(file.id), "", "(%)"})) {
            if (!rows.moveToNext()) return "";
            String highest = rows.getString(0);
            int open = highest.lastIndexOf('('), close = highest.lastIndexOf(')');
            // The original does not scan lower matches, or increment a bare '(1)'.
            if (open <= 0 || open >= close) return "";
            int number = 0;
            try {
                number = Integer.parseInt(highest.substring(open + 1, close));
            } catch (NumberFormatException ignored) {
                // Original gQ returns zero on a nonnumeric or out-of-range suffix.
            }
            return "(" + (number + 1) + ")";
        }
    }

    private ContentValues folderValues(int parent, String requested, FolderIndex.Folder existing) {
        ContentValues values = new ContentValues();
        values.put("title", title(parent, requested.trim(), existing == null ? 0 : existing.id, 0));
        values.put("parent", parent);
        values.put("updated", System.currentTimeMillis());
        values.put("version", existing == null ? 1 : Math.addExact(existing.version, 1L));
        return values;
    }

    void createFolder(FolderIndex opened, int parent, String title) {
        FolderIndex current = index();
        if (!current.unchangedPath(opened, parent)) throw new Planner.StaleEdit();
        if (current.size() >= FolderIndex.LIMIT) throw new IllegalStateException();
        db.insertOrThrow("note_folders", null, folderValues(parent, title, null));
    }

    void changeFolder(FolderIndex opened, FolderIndex.Folder source, int parent, String name) {
        FolderIndex current = index();
        if (!current.current(source)) throw new Planner.StaleEdit();
        if (!current.unchangedPath(opened, parent)) throw new Planner.StaleEdit();
        if (!current.unchangedPath(opened, source.parent)) throw new Planner.StaleEdit();
        if (source.parent == parent && source.title.equals(name.trim())) return;
        if (source.parent != parent && !current.canMove(source.id, parent)) throw new IllegalArgumentException();
        if (source.parent != parent && !source.title.equals(name)) throw new IllegalArgumentException();
        ContentValues values = folderValues(parent, name, source);
        if (db.update("note_folders", values, "id=? AND version=?", new String[]{
                Integer.toString(source.id), Long.toString(source.version)}) != 1) throw new Planner.StaleEdit();
    }

    static final class Deletion {
        private final FolderIndex index;
        private final FolderIndex.Folder source;
        private final String kind;
        private final String[] folderIds;
        private final List<String> files;

        private Deletion(FolderIndex index, FolderIndex.Folder source, String kind,
                String[] folderIds, List<String> files) {
            this.index = index;
            this.source = source;
            this.kind = kind;
            this.folderIds = folderIds;
            this.files = files;
        }

        int sourceId() { return source.id; }

        boolean hasContents() {
            return folderIds.length > 1 || !files.isEmpty();
        }
    }

    private static String in(String[] ids) {
        return " IN (" + String.join(",", Collections.nCopies(ids.length, "?")) + ")";
    }

    Deletion prepareDelete(FolderIndex opened, FolderIndex.Folder source) {
        FolderIndex current = index();
        if (!opened.current(source) || !current.current(source)
                || !current.unchangedPath(opened, source.id)) throw new Planner.StaleEdit();
        String kind = current.root(source.id) == Notebook.MEMOS
                ? Reminder.Kind.NOTE.name() : Reminder.Kind.TODO.name();
        String[] ids = current.subtree(source.id).stream().map(folder -> Integer.toString(folder.id))
                .toArray(String[]::new);

        // Read only identity and version, never note bodies or document contents.
        List<String> files = new ArrayList<>();
        try (Cursor rows = db.rawQuery("SELECT id,version,note_parent,kind FROM entries"
                + " WHERE note_parent" + in(ids) + " ORDER BY id", ids)) {
            while (rows.moveToNext()) {
                if (!kind.equals(rows.getString(3))) throw new Planner.StaleEdit();
                files.add(rows.getLong(0) + ":" + rows.getLong(1) + ":" + rows.getLong(2));
            }
        }
        return new Deletion(current, source, kind, ids, files);
    }

    void delete(Deletion expected) {
        db.beginTransaction();
        try {
            Deletion actual = prepareDelete(expected.index, expected.source);
            if (!actual.index.unchangedSubtree(expected.index, expected.source.id)
                    || !actual.files.equals(expected.files)) throw new Planner.StaleEdit();

            String filter = in(actual.folderIds);
            String[] args = Arrays.copyOf(actual.folderIds, actual.folderIds.length + 1);
            args[actual.folderIds.length] = actual.kind;
            if (db.delete("entries", "note_parent" + filter + " AND kind=?", args) != actual.files.size()
                    || db.delete("note_folders", "id" + filter, actual.folderIds) != actual.folderIds.length) {
                throw new Planner.StaleEdit();
            }
            db.setTransactionSuccessful();
        } finally {
            db.endTransaction();
        }
    }

    void moveFile(FolderIndex opened, Reminder file, int destination) {
        FolderIndex current = index();
        if (!current.unchangedPath(opened, destination)) throw new Planner.StaleEdit();
        int from = parent(file, true);
        if (!current.unchangedPath(opened, from)) throw new Planner.StaleEdit();
        int category = FolderIndex.rootOf(file.kind);
        if (from == destination || current.root(from) != category || current.root(destination) != category) {
            throw new IllegalArgumentException();
        }
        ContentValues values = new ContentValues();
        // The move requests the stored list title, not the document's first line.
        values.put("body", file.kind == Reminder.Kind.NOTE && file.text.isEmpty()
                ? clearedMemoTitle(destination, file) : fileTitle(destination, file.text, file));
        values.put("note_parent", destination);
        values.put("note_updated", System.currentTimeMillis());
        values.put("version", Math.addExact(file.version, 1L));
        if (db.update("entries", values, "id=? AND version=? AND kind=?", new String[]{Long.toString(file.id),
                Long.toString(file.version), file.kind.name()}) != 1) throw new Planner.StaleEdit();
    }
}
