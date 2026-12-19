package org.mimikko.launcher.companion;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;

import org.mimikko.launcher.companion.CompanionState.Bird;
import org.mimikko.launcher.companion.CompanionState.Event;
import org.mimikko.launcher.companion.CompanionState.Item;
import org.mimikko.launcher.companion.CompanionState.Progress;

import java.time.Clock;
import java.time.LocalDate;
import java.util.List;
import java.util.function.Function;

/** App-private companion data, never a table in Launcher3. Call on a worker. */
final class CompanionStore extends SQLiteOpenHelper {
    private final SharedPreferences legacy;

    CompanionStore(Context context) {
        super(context.getApplicationContext(), "companion.db", null, 2, db -> {
            // Do not let the default handler delete the profile and reseed from stale preferences.
            throw new android.database.sqlite.SQLiteDatabaseCorruptException("Unreadable profile");
        });
        legacy = context.getSharedPreferences("home_bird", Context.MODE_PRIVATE);
    }

    @Override public void onCreate(SQLiteDatabase db) {
        // SQLiteOpenHelper commits schema version and seed together. Never read these keys again.
        db.execSQL("CREATE TABLE profile (id TEXT PRIMARY KEY CHECK(id='local'),"
                + " name TEXT NOT NULL, avatar TEXT NOT NULL, selected TEXT NOT NULL)");
        db.execSQL("CREATE TABLE birds (id TEXT PRIMARY KEY, nickname TEXT NOT NULL,"
                + " outfit TEXT NOT NULL, color TEXT NOT NULL, voice TEXT NOT NULL,"
                + " affection INTEGER NOT NULL, energy INTEGER NOT NULL, feathers INTEGER NOT NULL)");
        db.execSQL("CREATE TABLE events (id TEXT PRIMARY KEY, bird TEXT NOT NULL,"
                + " action TEXT NOT NULL, rules INTEGER NOT NULL, affection INTEGER NOT NULL,"
                + " energy INTEGER NOT NULL, feathers INTEGER NOT NULL)");
        JournalTable.create(db);
        boolean owl = legacy.getBoolean("owl", false);
        boolean cape = legacy.getBoolean("cape", false);
        boolean teal = legacy.getBoolean("teal", false);
        db.execSQL("INSERT INTO profile VALUES ('local','',?,?)",
                new Object[] {Item.SUN.id, (owl ? Item.OWL : Item.FINCH).id});
        seed(db, Bird.seed(false, !owl && cape, !owl && teal));
        seed(db, Bird.seed(true, owl && cape, owl && teal));
    }

    private static void seed(SQLiteDatabase db, Bird bird) {
        db.execSQL("INSERT INTO birds VALUES (?,'',?,?,?,0,?,0)", new Object[] {
                bird.character.id, bird.outfit.id, bird.color.id, bird.call.id, bird.progress.energy});
    }

    @Override public void onUpgrade(SQLiteDatabase db, int from, int to) {
        if (from != 1 || to != 2) {
            throw new IllegalStateException("No companion migration for this version");
        }
        JournalTable.create(db);
    }

    private <T> T transaction(Function<SQLiteDatabase, T> work) {
        SQLiteDatabase db = getWritableDatabase();
        db.beginTransaction();
        try {
            T result = work.apply(db);
            db.setTransactionSuccessful();
            return result;
        } finally {
            db.endTransaction();
        }
    }

    LocalDate localDay() {
        return LocalDate.now(Clock.systemDefaultZone());
    }

    Journal journal() {
        return transaction(db -> JournalTable.read(db, Clock.systemDefaultZone()));
    }

    JournalTable.Receipt submitToday(Journal.Entry expected) {
        return transaction(db -> JournalTable.recordToday(db, Clock.systemDefaultZone(), expected));
    }

    JournalTable.Receipt submit(Journal.Entry entry) {
        return transaction(db -> JournalTable.record(db, Clock.systemDefaultZone(), entry));
    }

    List<JournalTable.Receipt> history(long before) {
        return transaction(db -> JournalTable.history(db, before));
    }

    CheckInRecords checkIns(CheckInRecords.Window page) {
        return transaction(db -> JournalTable.checkIns(db, Clock.systemDefaultZone(), page));
    }

    CompanionState load() { return transaction(CompanionStore::read); }

    private static CompanionState read(SQLiteDatabase db) {
        try (Cursor row = db.rawQuery("SELECT name,avatar,selected FROM profile WHERE id='local'",
                null)) {
            if (!row.moveToFirst()) throw new IllegalStateException("Missing local profile");
            return new CompanionState(row.getString(0),
                    Item.require(row.getString(1), Item.SUN, Item.MOON),
                    Item.require(row.getString(2), Item.FINCH, Item.OWL),
                    bird(db, Item.FINCH), bird(db, Item.OWL));
        }
    }

    private static Bird bird(SQLiteDatabase db, Item id) {
        try (Cursor row = db.rawQuery("SELECT nickname,outfit,color,voice,affection,energy,feathers"
                + " FROM birds WHERE id=?", new String[] {id.id})) {
            if (!row.moveToFirst()) throw new IllegalStateException("Missing local character");
            return new Bird(id, row.getString(0), Item.require(row.getString(1), Item.SCARF, Item.CAPE),
                    Item.require(row.getString(2), Item.PLUM, Item.TEAL),
                    Item.require(row.getString(3), Item.CHIRP, Item.HOOT),
                    new Progress(row.getInt(4), row.getInt(5), row.getInt(6)));
        }
    }

    CompanionState edit(String name, Item avatar, Item character, String nickname) {
        Item.require(avatar.id, Item.SUN, Item.MOON);
        Item.require(character.id, Item.FINCH, Item.OWL);
        return transaction(db -> {
            db.execSQL("UPDATE profile SET name=?,avatar=? WHERE id='local'",
                    new Object[] {name, avatar.id});
            db.execSQL("UPDATE birds SET nickname=? WHERE id=?", new Object[] {nickname, character.id});
            return read(db);
        });
    }

    /** Only a validated generated clip plus its matching options can replace the saved selection. */
    CompanionState select(BirdSelection.Look look) {
        Item bird = look.owl ? Item.OWL : Item.FINCH;
        return transaction(db -> {
            db.execSQL("UPDATE birds SET outfit=?,color=?,voice=? WHERE id=?", new Object[] {
                    (look.cape ? Item.CAPE : Item.SCARF).id, (look.teal ? Item.TEAL : Item.PLUM).id,
                    (look.hoot ? Item.HOOT : Item.CHIRP).id, bird.id});
            db.execSQL("UPDATE profile SET selected=? WHERE id='local'", new Object[] {bird.id});
            return read(db);
        });
    }

    static final class Receipt {
        final Progress outcome;
        final CompanionState current;

        Receipt(Progress outcome, CompanionState current) {
            this.outcome = outcome;
            this.current = current;
        }
    }

    /** Return the original receipt on replay, even after later actions or a character switch. */
    Receipt record(Event event) {
        return transaction(db -> {
            try (Cursor row = db.rawQuery("SELECT bird,action,affection,energy,feathers"
                    + " FROM events WHERE id=?", new String[] {event.id})) {
                if (row.moveToFirst()) {
                    if (!event.bird.id.equals(row.getString(0)) || !event.action.equals(row.getString(1))) {
                        throw new IllegalArgumentException("Conflicting event ID");
                    }
                    return new Receipt(new Progress(row.getInt(2), row.getInt(3), row.getInt(4)),
                            read(db));
                }
            }
            Bird active = read(db).active;
            if (event.bird != active.character) throw new IllegalStateException("Selection changed");
            Progress next = active.progress.apply(event);
            db.execSQL("INSERT INTO events VALUES (?,?,?,?,?,?,?)", new Object[] {
                    event.id, event.bird.id, event.action, Progress.RULES, next.affection,
                    next.energy, next.feathers});
            db.execSQL("UPDATE birds SET affection=?,energy=?,feathers=? WHERE id=?",
                    new Object[] {next.affection, next.energy, next.feathers, event.bird.id});
            return new Receipt(next, read(db));
        });
    }
}
