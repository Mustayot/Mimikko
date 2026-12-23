package com.android.launcher3;

import android.content.ContentProviderClient;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;

/**
 * Local membership of the Companion presentation, never of structural workspace screen 0.
 * This state does not authorize a renderer, role, or character media.
 */
final class OptionalCompanionStore {
    private static final String TABLE = "desktop_companion_membership_v1";
    private static final State LEGACY_PRESENT = new State(true, 0);

    static final class State {
        final boolean present;
        final long revision;

        private State(boolean present, long revision) {
            this.present = present;
            this.revision = revision;
        }

        boolean sameAs(State other) {
            return other != null && revision == other.revision && present == other.present;
        }
    }

    enum Change { APPLIED, UNCHANGED, STALE, BLOCKED }

    private OptionalCompanionStore() {}

    /** Null is unavailable, never shorthand for legacy membership. */
    static State read(Context context) {
        try (ContentProviderClient client = context.getContentResolver()
                .acquireContentProviderClient(LauncherProvider.AUTHORITY)) {
            return readOrThrow(database(client));
        } catch (SQLiteException | IllegalStateException failure) {
            return null;
        }
    }

    static Change change(Context context, State expected, boolean present) {
        try (ContentProviderClient client = context.getContentResolver()
                .acquireContentProviderClient(LauncherProvider.AUTHORITY)) {
            return change(database(client), expected, present);
        } catch (SQLiteException | IllegalStateException failure) {
            return Change.BLOCKED;
        }
    }

    private static SQLiteDatabase database(ContentProviderClient client) {
        if (client == null || !(client.getLocalContentProvider() instanceof LauncherProvider)) {
            throw new IllegalStateException("Missing local launcher store");
        }
        LauncherProvider provider = (LauncherProvider) client.getLocalContentProvider();
        provider.createDbIfNotExists();
        return provider.mOpenHelper.getWritableDatabase();
    }

    static State readOrThrow(SQLiteDatabase db) {
        try (Cursor schema = db.rawQuery("SELECT type FROM sqlite_master"
                + " WHERE name=? COLLATE NOCASE", new String[]{TABLE})) {
            if (!schema.moveToNext()) return LEGACY_PRESENT;
            if (!"table".equals(schema.getString(0)) || schema.moveToNext()) {
                throw new SQLiteException("Invalid companion membership object");
            }
        }
        try (Cursor row = db.rawQuery("SELECT id,present,revision,typeof(id),"
                + "typeof(present),typeof(revision) FROM " + TABLE, null)) {
            if (!row.moveToNext() || !"integer".equals(row.getString(3))
                    || !"integer".equals(row.getString(4)) || !"integer".equals(row.getString(5))
                    || row.getLong(0) != 1L) {
                throw new SQLiteException("Missing or invalid companion membership row");
            }
            long present = row.getLong(1), revision = row.getLong(2);
            if ((present != 0 && present != 1) || revision < 1L || row.moveToNext()) {
                throw new SQLiteException("Invalid companion membership values");
            }
            return new State(present == 1, revision);
        }
    }

    static Change change(SQLiteDatabase db, State expected, boolean present) {
        if (expected == null || db.inTransaction()) return Change.BLOCKED;
        db.beginTransaction();
        try {
            State before = readOrThrow(db);
            if (!before.sameAs(expected)) return Change.STALE;
            if (before.present == present) return Change.UNCHANGED;
            if (before.revision == Long.MAX_VALUE) return Change.BLOCKED;
            long revision = before.revision + 1;
            if (before.revision == 0) {
                db.execSQL("CREATE TABLE " + TABLE
                        + " (id INTEGER PRIMARY KEY CHECK (id=1),"
                        + " present INTEGER NOT NULL CHECK (present IN (0,1)),"
                        + " revision INTEGER NOT NULL CHECK (revision>0))");
                db.execSQL("INSERT INTO " + TABLE + " (id,present,revision) VALUES (1,?,?)",
                        new Object[]{present ? 1 : 0, revision});
            } else {
                db.execSQL("UPDATE " + TABLE + " SET present=?,revision=? WHERE id=1",
                        new Object[]{present ? 1 : 0, revision});
            }
            State after = readOrThrow(db);
            if (after.present != present || after.revision != revision) {
                throw new SQLiteException("Companion membership was not saved");
            }
            db.setTransactionSuccessful();
            return Change.APPLIED;
        } finally {
            db.endTransaction();
        }
    }
}
