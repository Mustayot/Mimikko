package org.mimikko.launcher.planner;

import static org.mimikko.launcher.planner.Reminder.State.*;

import android.Manifest;
import android.app.AlarmManager;
import android.app.Application;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.net.Uri;
import android.os.Build;

import com.android.launcher3.R;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.TimeZone;

/** Private journal. The committed generation, not a PendingIntent, authorizes delivery. */
final class Planner extends SQLiteOpenHelper {
    private static final String CHANNEL = "planner";
    private static Planner instance;
    private final Set<Runnable> observers = new HashSet<>();

    static final class StaleEdit extends IllegalStateException {}

    enum ActionResult { CLEARED, DELAY_REQUESTED, DELAY_BLOCKED, CANCELLED_DELAY, STALE }

    synchronized void observe(Runnable enqueue) {
        observers.add(enqueue);
    }

    synchronized void unobserve(Runnable enqueue) {
        observers.remove(enqueue);
    }

    private void changed() {
        // While holding the journal lock only enqueue work; never render on a receiver thread.
        for (Runnable enqueue : observers) enqueue.run();
    }

    private final Application app;
    private final AlarmManager alarms;
    private final NotificationManager notifications;
    private final AlarmToneGrants tones;

    static synchronized Planner get(Context context) {
        if (instance == null) instance = new Planner((Application) context.getApplicationContext());
        return instance;
    }

    private Planner(Application context) {
        super(context, "planner.db", null, 9);
        app = context;
        alarms = app.getSystemService(AlarmManager.class);
        notifications = app.getSystemService(NotificationManager.class);
        tones = new AlarmToneGrants(app.getContentResolver(), app.getPackageName());
    }

    @Override public void onCreate(SQLiteDatabase db) {
        db.execSQL("CREATE TABLE entries (id INTEGER PRIMARY KEY AUTOINCREMENT, "
                + "version INTEGER NOT NULL, kind TEXT NOT NULL, body TEXT NOT NULL, "
                + "due INTEGER NOT NULL, state TEXT NOT NULL, "
                + "template TEXT, week INTEGER NOT NULL DEFAULT 0, "
                + "snooze_until INTEGER NOT NULL DEFAULT 0, alert_open INTEGER NOT NULL DEFAULT 0, todo_document TEXT, "
                + "note_document TEXT, note_updated INTEGER NOT NULL DEFAULT 0,note_parent INTEGER,"
                + "alert_mode INTEGER NOT NULL DEFAULT -1, alert_source TEXT, alert_vibrate INTEGER NOT NULL DEFAULT 0)");
        FolderStore.create(db);
        db.execSQL(AlarmToneGrants.CREATE_GRANTS);
    }

    @Override public void onUpgrade(SQLiteDatabase db, int oldVersion, int newVersion) {
        if (oldVersion < 1 || oldVersion > 8 || newVersion != 9) {
            throw new IllegalStateException("Unknown journal version");
        }
        if (oldVersion == 1) {
            // Never infer a recurrence from a v1 label.
            db.execSQL("ALTER TABLE entries ADD COLUMN template TEXT");
            db.execSQL("ALTER TABLE entries ADD COLUMN week INTEGER NOT NULL DEFAULT 0");
        }
        if (oldVersion <= 2) {
            db.execSQL("ALTER TABLE entries ADD COLUMN snooze_until INTEGER NOT NULL DEFAULT 0");
            db.execSQL("ALTER TABLE entries ADD COLUMN alert_open INTEGER NOT NULL DEFAULT 0");
        }
        // NULL remains literal legacy text. No eager conversion, including JSON-looking bodies.
        if (oldVersion <= 3) db.execSQL("ALTER TABLE entries ADD COLUMN todo_document TEXT");
        if (oldVersion <= 4) db.execSQL("ALTER TABLE entries ADD COLUMN note_document TEXT");
        // Old records have no trustworthy edit time. Do not stamp every entry with the upgrade time.
        if (oldVersion <= 5) db.execSQL("ALTER TABLE entries ADD COLUMN note_updated INTEGER NOT NULL DEFAULT 0");
        if (oldVersion <= 6) {
            db.execSQL("ALTER TABLE entries ADD COLUMN note_parent INTEGER");
            FolderStore.create(db);
        }
        if (oldVersion <= 7) {
            db.execSQL(AlarmToneGrants.ADD_MODE);
            db.execSQL(AlarmToneGrants.ADD_SOURCE);
            db.execSQL(AlarmToneGrants.CREATE_GRANTS);
        }
        db.execSQL(AlarmToneGrants.ADD_VIBRATION);
    }

    synchronized List<Reminder> entries() {
        List<Reminder> entries = new ArrayList<>();
        try (Cursor rows = getReadableDatabase().rawQuery(
                "SELECT id,version,kind,body,due,state,template,week,snooze_until,alert_open "
                        + "FROM entries ORDER BY due,id", null)) {
            while (rows.moveToNext()) {
                String type = rows.getString(6);
                entries.add(new Reminder(rows.getLong(0), rows.getLong(1),
                        Reminder.Kind.valueOf(rows.getString(2)), rows.getString(3),
                        rows.getLong(4), Reminder.State.valueOf(rows.getString(5)),
                        type == null ? null : Roster.Template.valueOf(type), rows.getInt(7),
                        rows.getLong(8), rows.getInt(9) != 0));
            }
        }
        return entries;
    }

    synchronized NotebookArchive notesBackupSnapshot() throws java.io.IOException {
        return new NotebookBackupStore(getReadableDatabase()).snapshot();
    }

    synchronized NotebookBackupStore.Offer notesBackupPreview(NotebookArchive archive, String label) {
        return new NotebookBackupStore(getReadableDatabase()).preview(archive, label);
    }

    synchronized void restoreNotesCopies(NotebookBackupStore.Offer offer) {
        new NotebookBackupStore(getWritableDatabase()).restoreCopies(offer);
        changed();
    }

    synchronized FolderIndex folderIndex() {
        return new FolderStore(getReadableDatabase()).index();
    }

    synchronized List<FolderIndex.Folder> folders(int parent, String query) {
        return new FolderStore(getReadableDatabase()).folders(parent, query);
    }

    synchronized int childCount(int parent) {
        if (parent == Notebook.DIARY) return 0;
        if (parent < 1 && parent != Notebook.MEMOS && parent != Notebook.CHECKLISTS) {
            throw new IllegalArgumentException();
        }
        String key = Integer.toString(parent);
        try (Cursor row = getReadableDatabase().rawQuery("SELECT (SELECT count(*) FROM note_folders WHERE parent=?)"
                + " + (SELECT count(*) FROM entries WHERE " + FolderStore.FILE_PARENT + "=?)",
                new String[]{key, key})) {
            if (!row.moveToNext()) throw new IllegalStateException();
            return row.getInt(0);
        }
    }

    synchronized void createFolder(FolderIndex opened, int parent, String name) {
        new FolderStore(getWritableDatabase()).createFolder(opened, parent, name);
        changed();
    }

    synchronized void changeFolder(FolderIndex opened, FolderIndex.Folder source, int parent, String name) {
        new FolderStore(getWritableDatabase()).changeFolder(opened, source, parent, name);
        changed();
    }

    synchronized FolderStore.Deletion prepareFolderDeletion(FolderIndex opened, FolderIndex.Folder source) {
        return new FolderStore(getReadableDatabase()).prepareDelete(opened, source);
    }

    synchronized void deleteFolder(FolderStore.Deletion deletion) {
        new FolderStore(getWritableDatabase()).delete(deletion);
        changed();
    }

    synchronized void moveFile(FolderIndex opened, Reminder file, int parent) {
        if (file.kind == Reminder.Kind.NOTE) readNote(file);
        else readTodo(file);
        new FolderStore(getWritableDatabase()).moveFile(opened, file, parent);
        changed();
    }

    synchronized List<Notebook.Entry> notebook(int parent, String query) {
        List<Notebook.Entry> results = new ArrayList<>();
        boolean search = query != null;
        if (search ? query.isEmpty() : parent == Notebook.DIARY) return results;
        // NoteDbManager.gP uses LIKE across titles in all sections. Keep wildcard behavior,
        // but bind the entire value. Never match the private document or a scheduled task.
        if (!search) folderIndex().root(parent);
        String filter = search ? "kind IN ('NOTE','TODO') AND body LIKE ?" : FolderStore.FILE_PARENT + "=?";
        String value = search ? "%" + query + "%" : Integer.toString(parent);
        try (Cursor rows = getReadableDatabase().rawQuery(
                "SELECT id,version,kind,body,state,note_updated,CASE kind WHEN 'NOTE' THEN note_document IS NOT NULL "
                        + "WHEN 'TODO' THEN todo_document IS NOT NULL END FROM entries WHERE "
                        + filter + " ORDER BY note_updated DESC,id DESC", new String[]{value})) {
            while (rows.moveToNext()) {
                Reminder item = new Reminder(rows.getLong(0), rows.getLong(1),
                        Reminder.Kind.valueOf(rows.getString(2)), rows.getString(3),
                        0, Reminder.State.valueOf(rows.getString(4)));
                results.add(new Notebook.Entry(item, rows.getLong(5), rows.getInt(6) == 1));
            }
        }
        return results;
    }

    synchronized NoteDocument readNote(Reminder item) {
        if (item.kind != Reminder.Kind.NOTE) throw new IllegalArgumentException();
        try (Cursor row = getReadableDatabase().rawQuery(
                "SELECT note_document FROM entries WHERE id=? AND version=?", key(item))) {
            if (!row.moveToNext()) throw new StaleEdit();
            String encoded = row.getString(0);
            return encoded == null ? NoteDocument.plain(item.text) : NoteDocument.decode(encoded);
        }
    }

    synchronized Reminder saveNote(Reminder old, NoteDocument doc) {
        return saveNote(old, doc, null);
    }

    synchronized Reminder saveNote(Reminder old, NoteDocument doc, FolderIndex.Folder folder) {
        if (old != null && old.kind != Reminder.Kind.NOTE) throw new IllegalArgumentException();
        FolderStore store = new FolderStore(getWritableDatabase());
        int parent = store.editorParent(old, Reminder.Kind.NOTE, folder);
        // A collision suffix belongs to the list, never to rich text. Keep it on body-only edits.
        String title = old != null && store.hasNote(old) && doc.title().equals(readNote(old).title())
                ? old.text : store.fileTitle(parent, doc.title(), old);
        long version = old == null ? 1 : old.version + 1;
        Reminder next = new Reminder(old == null ? 0 : old.id, version, Reminder.Kind.NOTE, title, 0, LOCAL);
        long id = write(old, next, doc.encode(), parent);
        return new Reminder(id, version, Reminder.Kind.NOTE, title, 0, LOCAL);
    }

    synchronized TodoDocument readTodo(Reminder item) {
        if (item.kind != Reminder.Kind.TODO) throw new IllegalArgumentException();
        try (Cursor row = getReadableDatabase().rawQuery(
                "SELECT todo_document FROM entries WHERE id=? AND version=?", key(item))) {
            if (!row.moveToNext()) throw new StaleEdit();
            String json = row.getString(0);
            return json == null ? TodoDocument.legacy(item) : TodoCodec.decode(item.text, json);
        }
    }

    synchronized Reminder saveTodo(Reminder old, TodoDocument doc) {
        return saveTodo(old, doc, null);
    }

    synchronized Reminder saveTodo(Reminder old, TodoDocument doc, FolderIndex.Folder folder) {
        if (old != null && old.kind != Reminder.Kind.TODO) throw new IllegalArgumentException();
        FolderStore store = new FolderStore(getWritableDatabase());
        int parent = store.editorParent(old, Reminder.Kind.TODO, folder);
        String title = old != null && old.text.equals(doc.displayTitle())
                ? old.text : store.fileTitle(parent, doc.displayTitle(), old);
        String document = TodoCodec.encode(doc);
        long version = old == null ? 1 : old.version + 1;
        Reminder next = new Reminder(old == null ? 0 : old.id, version, Reminder.Kind.TODO, title, 0, LOCAL);
        long id = write(old, next, document, parent);
        return new Reminder(id, version, Reminder.Kind.TODO, title, 0, LOCAL);
    }

    synchronized void save(Reminder old, Reminder.Kind kind, String body, long due, boolean done) {
        if (!done && old != null && old.template != null) {
            saveTask(old, old.template, body, due, old.week);
            return;
        }
        Reminder.State target = done ? DONE : Reminder.timed(kind) ? WAITING : LOCAL;
        write(old, new Reminder(old == null ? 0 : old.id, old == null ? 1 : old.version + 1,
                kind, body, due, target, old == null ? null : old.template, old == null ? 0 : old.week));
    }

    synchronized void saveTask(Reminder old, Roster.Template type, String body, long time, int week) {
        if (type == null || (old != null && old.template != type)) throw new IllegalArgumentException();
        long due = week == 0 ? time
                : Recurrence.next(time, System.currentTimeMillis(), week, false, TimeZone.getDefault());
        write(old, new Reminder(old == null ? 0 : old.id, old == null ? 1 : old.version + 1,
                Reminder.Kind.EVENT, body, due, WAITING, type, week));
    }

    synchronized AlarmTone tone(Reminder item) {
        if (item == null) return AlarmTone.restore(-1, null, app.getPackageName());
        AlarmTone current = tones.read(getReadableDatabase(), item.id, item.version, false);
        if (current == null) throw new StaleEdit();
        return current;
    }

    synchronized AlarmTone alertTone(AlarmTarget target) {
        return target == null ? null : tones.read(getReadableDatabase(), target.id, target.version, true);
    }

    synchronized void saveWithTone(Reminder old, Reminder.Kind kind, Roster.Template type,
            String body, long time, int week, AlarmTone selected, String incomingGrant) {
        if (!Reminder.timed(kind) || (old != null && (old.template != type || old.kind != kind))
                || (type == null && week != 0)) throw new IllegalArgumentException();
        AlarmTone before = tone(old);
        AlarmTone changedTone = selected.mode == AlarmTone.Mode.UNAVAILABLE || selected.equals(before)
                ? null : selected;
        if (incomingGrant != null && !incomingGrant.equals(selected.source)) {
            throw new IllegalArgumentException();
        }
        if (changedTone != null && changedTone.mode == AlarmTone.Mode.CUSTOM
                && !changedTone.source.equals(before.source) && incomingGrant == null) {
            throw new AlarmToneGrants.Unavailable();
        }
        long due = week == 0 ? time
                : Recurrence.next(time, System.currentTimeMillis(), week, false, TimeZone.getDefault());
        Reminder next = new Reminder(old == null ? 0 : old.id, old == null ? 1 : old.version + 1,
                kind, body, due, WAITING, type, week);
        SQLiteDatabase db = getWritableDatabase();
        try {
            if (incomingGrant != null) tones.retain(db, incomingGrant);
            write(old, next, null, 0, changedTone);
        } finally {
            tones.retireUnused(db, incomingGrant);
            if (changedTone != null) tones.retireUnused(db, before.source);
        }
    }

    synchronized void skip(Reminder item) {
        write(item, Roster.skip(item, System.currentTimeMillis()));
    }

    synchronized void toggle(Reminder item) {
        write(item, Roster.toggle(item, System.currentTimeMillis()));
    }

    private void write(Reminder old, Reminder next) {
        write(old, next, null, 0);
    }

    private long write(Reminder old, Reminder next, String document, int parent) {
        return write(old, next, document, parent, null);
    }

    private long write(Reminder old, Reminder next, String document, int parent, AlarmTone tone) {
        if (next.text.trim().isEmpty() || next.text.length() > 1024
                || (next.state == WAITING && next.week == 0 && next.deliveryTime() <= System.currentTimeMillis())) {
            throw new IllegalArgumentException();
        }
        ContentValues row = new ContentValues();
        row.put("kind", next.kind.name());
        row.put("body", next.text);
        if (!Reminder.timed(next.kind)) row.put("note_updated", System.currentTimeMillis());
        if (document != null) {
            row.put("note_parent", parent);
            row.put(next.kind == Reminder.Kind.NOTE ? "note_document" : "todo_document", document);
        }
        row.put("due", Reminder.timed(next.kind) ? next.due : 0);
        row.put("version", next.version);
        row.put("state", next.state.name());
        row.put("week", next.week);
        row.put("snooze_until", next.snoozeUntil);
        row.put("alert_open", next.alertOpen ? 1 : 0);
        row.put("template", next.template == null ? null : next.template.name());
        if (tone != null) {
            row.put("alert_mode", tone.mode.code);
            row.put("alert_source", tone.source);
            row.put("alert_vibrate", tone.vibrate ? 1 : 0);
        }
        SQLiteDatabase db = getWritableDatabase();
        long id;
        if (old == null) {
            if (entries().size() >= 128) throw new IllegalStateException();
            id = db.insertOrThrow("entries", null, row);
        } else {
            if (db.update("entries", row, "id=? AND version=?", key(old)) != 1) {
                throw new StaleEdit();
            }
            id = old.id;
            cancel(old, true);
        }
        changed();
        if (next.state == WAITING) {
            for (Reminder item : entries()) if (item.id == id) request(item);
        }
        return id;
    }

    synchronized void delete(Reminder item) {
        SQLiteDatabase db = getWritableDatabase();
        AlarmTone oldTone = Reminder.timed(item.kind) ? tones.read(db, item.id, item.version, false) : null;
        if (db.delete("entries", "id=? AND version=?", key(item)) != 1) {
            throw new StaleEdit();
        }
        if (oldTone != null) tones.retireUnused(db, oldTone.source);
        cancel(item, true);
        changed();
    }

    private String[] key(Reminder item) {
        return new String[]{Long.toString(item.id), Long.toString(item.version)};
    }

    private PendingIntent token(Reminder item, int flag) {
        Intent intent = new Intent(app, ReminderReceiver.class)
                .setAction(ReminderReceiver.DUE)
                .setData(Uri.parse("mimikko-reminder://local/" + item.id + "/" + item.version));
        return PendingIntent.getBroadcast(app, 0, intent, flag | PendingIntent.FLAG_IMMUTABLE);
    }

    private void cancel(Reminder item, boolean clearNotice) {
        if (!Reminder.timed(item.kind)) return;
        try {
            PendingIntent pending = token(item, PendingIntent.FLAG_NO_CREATE);
            if (pending != null) {
                if (alarms != null) alarms.cancel(pending);
                pending.cancel();
            }
        } catch (RuntimeException ignored) {
            // Old generations are already invalid even when the platform is unavailable.
        }
        if (clearNotice) removeNotice(item);
    }

    private void removeNotice(Reminder item) {
        try {
            if (notifications != null) notifications.cancel(ReminderNotices.tag(item), ReminderNotices.ID);
        } catch (RuntimeException ignored) {
            // An unavailable notification service cannot make a stale action valid.
        }
    }

    private boolean permitted() {
        if (notifications == null || !notifications.areNotificationsEnabled()
                || (Build.VERSION.SDK_INT >= 33 && app.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS)
                        != PackageManager.PERMISSION_GRANTED)) return false;
        notifications.createNotificationChannel(new NotificationChannel(CHANNEL,
                app.getString(R.string.plan_title), NotificationManager.IMPORTANCE_HIGH));
        return notifications.getNotificationChannel(CHANNEL).getImportance() != NotificationManager.IMPORTANCE_NONE;
    }

    private boolean set(Reminder item, Reminder.State state) {
        ContentValues values = new ContentValues();
        values.put("state", state.name());
        if (getWritableDatabase().update("entries", values, "id=? AND version=?", key(item)) != 1) return false;
        if (state != item.state) changed();
        return true;
    }

    private void request(Reminder item) {
        boolean accepted = false;
        try {
            if (alarms != null && permitted()) {
                alarms.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, item.deliveryTime(), token(item, 0));
                accepted = true;
            }
        } catch (RuntimeException denied) {
            // Denial or OS quota: do not turn the saved record into a success indication.
        }
        set(item, accepted ? REQUESTED : BLOCKED);
        if (!accepted) cancel(item, !item.alertOpen);
        else if (item.snoozeUntil != 0 && item.state != REQUESTED) {
            try {
                notifications.notify(ReminderNotices.tag(item), ReminderNotices.ID,
                        ReminderNotices.delayed(app, CHANNEL, item));
            } catch (RuntimeException unavailable) {
                // Scheduling succeeded. The user can also cancel from the planner.
                removeNotice(item);
            }
        }
    }

    synchronized void reconcile() {
        tones.reconcile(getWritableDatabase());
        for (Reminder item : entries()) if (item.pending()) request(item);
        ReminderNotices.reconcile(app, notifications, CHANNEL, entries());
    }

    synchronized void deliver(long id, long version) {
        for (Reminder item : entries()) {
            if (item.id != id || item.version != version || !item.pending()) continue;
            long now = System.currentTimeMillis();
            if (!item.claimable(version, now)) {
                if (item.state != BLOCKED) request(item);
                return;
            }
            // Persist the claim before posting. A late callback cannot post again, even
            // if the user has already snoozed or canceled this particular notification.
            Reminder claimed = AlarmAction.claim(item, now);
            write(item, claimed);
            try {
                if (permitted()) {
                    notifications.notify(ReminderNotices.tag(claimed), ReminderNotices.ID,
                            ReminderNotices.due(app, CHANNEL, claimed));
                    return;
                }
            } catch (RuntimeException denied) {
                // No notification was confirmed.
            }
            closeAlert(claimed, true);
            return;
        }
    }

    synchronized ActionResult act(long id, long version, AlarmAction action) {
        for (Reminder item : entries()) {
            if (item.id != id || item.version != version || !action.allowed(item)) continue;
            if (action == AlarmAction.CLEAR) {
                return closeAlert(item, false) ? ActionResult.CLEARED : ActionResult.STALE;
            }
            Reminder next = action.replacement(item, System.currentTimeMillis());
            write(item, next);
            if (action == AlarmAction.CANCEL_DELAY) return ActionResult.CANCELLED_DELAY;
            // write() persists the intent first and then asks Android to schedule it.
            // A requested alarm is explicitly not evidence of delivery or exact timing.
            for (Reminder scheduled : entries()) {
                if (scheduled.id == id && scheduled.version == next.version
                        && scheduled.state == REQUESTED) return ActionResult.DELAY_REQUESTED;
            }
            return ActionResult.DELAY_BLOCKED;
        }
        // Tapping an orphaned notice after process death must clear only stale tags.
        ReminderNotices.reconcile(app, notifications, CHANNEL, entries());
        return ActionResult.STALE;
    }

    private boolean closeAlert(Reminder item, boolean failed) {
        // Clearing the current notice must not cancel or rewrite a future weekly request.
        ContentValues values = new ContentValues();
        values.put("alert_open", 0);
        if (failed && item.week == 0) values.put("state", BLOCKED.name());
        if (getWritableDatabase().update("entries", values, "id=? AND version=? AND alert_open=1", key(item)) != 1) {
            return false;
        }
        changed();
        removeNotice(item);
        return true;
    }
}
