package org.mimikko.launcher.planner;

import android.content.ContentValues;
import android.database.Cursor;
import android.database.DatabaseUtils;
import android.database.sqlite.SQLiteDatabase;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Copies only the known ordinary v9 Notebook rows. Never replaces or deletes a journal row. */
final class NotebookBackupStore {
    private static final int ORDINARY_SCHEMA = 9;
    static final String FILES = "SELECT kind,body,state,note_document,todo_document," + FolderStore.FILE_PARENT
            + " FROM entries WHERE kind IN ('NOTE','TODO') ORDER BY note_updated,id";
    static final String FOLDER_STAMP = "SELECT id,version,parent FROM note_folders ORDER BY id";
    static final String FILE_STAMP = "SELECT id,version,kind," + FolderStore.FILE_PARENT
            + " FROM entries WHERE kind IN ('NOTE','TODO') ORDER BY id";
    static final String TOTAL_ENTRIES = "SELECT count(*) FROM entries";
    static final String TOTAL_FOLDERS = "SELECT count(*) FROM note_folders";

    static final class Offer {
        final NotebookArchive archive;
        final String memoFolder, checklistFolder;
        private final String recorded;
        private boolean taken;

        private Offer(NotebookArchive archive, String memoFolder, String checklistFolder, String recorded) {
            this.archive = archive;
            this.memoFolder = memoFolder;
            this.checklistFolder = checklistFolder;
            this.recorded = recorded;
        }
    }

    private final SQLiteDatabase db;

    NotebookBackupStore(SQLiteDatabase db) {
        if (db.getVersion() != ORDINARY_SCHEMA) {
            // A future schema might contain locked or authenticated content. Requalify filtering first.
            throw new IllegalStateException();
        }
        this.db = db;
    }

    NotebookArchive snapshot() throws IOException {
        db.beginTransactionNonExclusive();
        try {
            capacity();
            List<FolderIndex.Folder> folders = new FolderStore(db).folders(Notebook.ROOT, null);
            new FolderIndex(folders); // Reject malformed ancestry before walking it.
            Collections.reverse(folders);
            Map<Integer,List<FolderIndex.Folder>> children = new HashMap<>();
            for (FolderIndex.Folder folder : folders) {
                children.computeIfAbsent(folder.parent, id -> new ArrayList<>()).add(folder);
            }
            List<NotebookArchive.Entry> entries = new ArrayList<>();
            Map<Integer,Integer> remap = new HashMap<>();
            remap.put(Notebook.MEMOS, Notebook.MEMOS);
            remap.put(Notebook.CHECKLISTS, Notebook.CHECKLISTS);
            appendFolders(Notebook.MEMOS, children, entries, remap, 0);
            appendFolders(Notebook.CHECKLISTS, children, entries, remap, 0);
            try (Cursor records = db.rawQuery(FILES, null)) {
                while (records.moveToNext()) {
                    Integer parent = remap.get(records.getInt(5));
                    if (parent == null) throw new IOException("Missing Notebook parent");
                    String title = records.getString(1);
                    if ("NOTE".equals(records.getString(0))) {
                        String document = records.isNull(3) ? NoteDocument.plain(title).encode() : records.getString(3);
                        entries.add(!records.isNull(3) && NoteDocument.decode(document).title().isEmpty()
                                ? NotebookArchive.Entry.erasedMemo(parent, title, document)
                                : NotebookArchive.Entry.memo(parent, title, document));
                    } else {
                        List<NotebookArchive.Task> rows = new ArrayList<>();
                        if (records.isNull(4)) {
                            rows.add(new NotebookArchive.Task(title, "DONE".equals(records.getString(2))));
                        } else {
                            TodoDocument todo = TodoCodec.decode(title, records.getString(4));
                            for (TodoDocument.Row row : todo.rows) {
                                rows.add(new NotebookArchive.Task(row.content, row.completed));
                            }
                        }
                        entries.add(NotebookArchive.Entry.checklist(parent, title, rows));
                    }
                }
            }
            NotebookArchive result = new NotebookArchive(entries);
            db.setTransactionSuccessful();
            return result;
        } finally {
            db.endTransaction();
        }
    }

    private static void appendFolders(int parent, Map<Integer,List<FolderIndex.Folder>> children,
            List<NotebookArchive.Entry> output, Map<Integer,Integer> remap, int depth) {
        List<FolderIndex.Folder> nested = children.get(parent);
        if (nested == null) return;
        if (depth >= NotebookArchive.MAX_DEPTH) throw new IllegalArgumentException();
        for (FolderIndex.Folder child : nested) {
            output.add(NotebookArchive.Entry.folder(remap.get(parent), child.title));
            remap.put(child.id, output.size());
            appendFolders(child.id, children, output, remap, depth + 1);
        }
    }

    Offer preview(NotebookArchive archive, String label) {
        boolean memos = usesRoot(archive, Notebook.MEMOS);
        boolean checklists = usesRoot(archive, Notebook.CHECKLISTS);
        ensureRoom(archive, (memos ? 1 : 0) + (checklists ? 1 : 0));
        FolderStore folders = new FolderStore(db);
        String memo = memos ? folders.fileTitle(Notebook.MEMOS, label, null) : null;
        String checklist = checklists ? folders.fileTitle(Notebook.CHECKLISTS, label, null) : null;
        return new Offer(archive, memo, checklist, stamp());
    }

    private static boolean usesRoot(NotebookArchive archive, int category) {
        for (NotebookArchive.Entry entry : archive.entries) if (entry.parent == category) return true;
        return false;
    }

    void restoreCopies(Offer offer) {
        if (offer.taken) throw new Planner.StaleEdit();
        offer.taken = true;
        db.beginTransactionNonExclusive();
        try {
            if (!stamp().equals(offer.recorded)) throw new Planner.StaleEdit();
            ensureRoom(offer.archive, (offer.memoFolder == null ? 0 : 1) + (offer.checklistFolder == null ? 0 : 1));
            Map<Integer,Integer> remap = new HashMap<>();
            long time = System.currentTimeMillis();
            if (offer.memoFolder != null) {
                remap.put(Notebook.MEMOS, insertFolder(Notebook.MEMOS, offer.memoFolder, time));
            }
            if (offer.checklistFolder != null) {
                remap.put(Notebook.CHECKLISTS, insertFolder(Notebook.CHECKLISTS, offer.checklistFolder, time));
            }
            int index = 0;
            for (NotebookArchive.Entry entry : offer.archive.entries) {
                index++;
                Integer parent = remap.get(entry.parent);
                if (parent == null) throw new IllegalArgumentException();
                if (entry.kind == NotebookArchive.FOLDER) {
                    remap.put(index, insertFolder(parent, entry.title, time));
                } else {
                    insertItem(parent, entry, time);
                }
            }
            db.setTransactionSuccessful();
        } finally {
            db.endTransaction();
        }
    }

    private int insertFolder(int parent, String title, long time) {
        ContentValues values = new ContentValues();
        values.put("parent", parent);
        values.put("title", title);
        values.put("version", 1);
        values.put("updated", time);
        return Math.toIntExact(db.insertOrThrow("note_folders", null, values));
    }

    private void insertItem(int parent, NotebookArchive.Entry entry, long time) {
        ContentValues values = new ContentValues();
        boolean memo = entry.kind == NotebookArchive.MEMO;
        values.put("kind", memo ? Reminder.Kind.NOTE.name() : Reminder.Kind.TODO.name());
        values.put("body", entry.title);
        values.put("version", 1);
        values.put("due", 0);
        values.put("state", Reminder.State.LOCAL.name());
        values.put("note_parent", parent);
        values.put("note_updated", time);
        if (memo) values.put("note_document", entry.memo);
        else {
            TodoDocument checklist = new TodoDocument();
            checklist.title = entry.title;
            for (NotebookArchive.Task task : entry.tasks) {
                checklist.rows.add(new TodoDocument.Row(task.text, task.done, 1));
            }
            values.put("todo_document", TodoCodec.encode(checklist));
        }
        db.insertOrThrow("entries", null, values);
    }

    private void capacity() {
        if (DatabaseUtils.longForQuery(db, TOTAL_ENTRIES, null) > NotebookArchive.ITEM_LIMIT
                || DatabaseUtils.longForQuery(db, TOTAL_FOLDERS, null) > FolderIndex.LIMIT) {
            throw new IllegalStateException();
        }
    }

    private void ensureRoom(NotebookArchive archive, int addedRoots) {
        // A copy always adds one category wrapper to each source path, including terminal items.
        // Run the same projected-depth check for preview and at confirmation inside the transaction.
        if (archive.maxDepth + 1 > NotebookArchive.MAX_DEPTH) {
            throw new IllegalArgumentException("Notebook copy would exceed the supported depth");
        }
        if (DatabaseUtils.longForQuery(db, TOTAL_ENTRIES, null) + archive.memos + archive.checklists
                > NotebookArchive.ITEM_LIMIT || DatabaseUtils.longForQuery(db, TOTAL_FOLDERS, null)
                + archive.folders + addedRoots > FolderIndex.LIMIT) throw new IllegalStateException();
    }

    private String stamp() {
        capacity();
        StringBuilder value = new StringBuilder().append(DatabaseUtils.longForQuery(db, TOTAL_ENTRIES, null));
        try (Cursor rows = db.rawQuery(FOLDER_STAMP, null)) {
            while (rows.moveToNext()) {
                value.append(":f:").append(rows.getLong(0)).append(':').append(rows.getLong(1))
                        .append(':').append(rows.getLong(2));
            }
        }
        try (Cursor rows = db.rawQuery(FILE_STAMP, null)) {
            while (rows.moveToNext()) {
                value.append(":n:").append(rows.getLong(0)).append(':').append(rows.getLong(1))
                        .append(':').append(rows.getString(2)).append(':').append(rows.getLong(3));
            }
        }
        return value.toString();
    }
}
