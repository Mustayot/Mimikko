package org.mimikko.launcher.planner;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Intent;
import android.content.UriPermission;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.net.Uri;
import java.util.ArrayList;
import java.util.List;

/** A journal of the read grants explicitly acquired by the Planner on Save. */
final class AlarmToneGrants {
    static final String ADD_MODE = "ALTER TABLE entries ADD COLUMN alert_mode INTEGER NOT NULL DEFAULT -1";
    static final String ADD_SOURCE = "ALTER TABLE entries ADD COLUMN alert_source TEXT";
    static final String ADD_VIBRATION = "ALTER TABLE entries ADD COLUMN alert_vibrate INTEGER NOT NULL DEFAULT 0";
    static final String CREATE_GRANTS = "CREATE TABLE alarm_tone_grants (source TEXT PRIMARY KEY NOT NULL)";
    static final String READ_EDIT = "SELECT alert_mode,alert_source,alert_vibrate FROM entries "
            + "WHERE id=? AND version=? AND kind IN ('ALARM','EVENT')";
    static final String READ_ALERT = READ_EDIT + " AND alert_open=1";
    static final String READ_GRANT = "SELECT 1 FROM alarm_tone_grants WHERE source=?";
    static final String REFERENCES = "SELECT 1 FROM entries WHERE alert_source=? LIMIT 1";

    static final class Unavailable extends RuntimeException { }

    private final ContentResolver resolver;
    private final String ownPackage;

    AlarmToneGrants(ContentResolver resolver, String ownPackage) {
        this.resolver = resolver;
        this.ownPackage = ownPackage;
    }

    AlarmTone read(SQLiteDatabase db, long id, long version, boolean alert) {
        try (Cursor row = db.rawQuery(alert ? READ_ALERT : READ_EDIT,
                new String[]{Long.toString(id), Long.toString(version)})) {
            if (!row.moveToFirst()) return null;
            AlarmTone tone = AlarmTone.restore(row.getInt(0), row.getString(1), ownPackage);
            // Older versions did not offer vibration. Never infer opt-in from a stray mode code.
            if (tone.mode == AlarmTone.Mode.VIBRATE && row.getInt(2) != 1) {
                return AlarmTone.restore(AlarmTone.Mode.UNAVAILABLE.code, null, ownPackage);
            }
            return tone.withVibration(row.getInt(2) == 1);
        }
    }

    void retain(SQLiteDatabase db, String source) {
        if (AlarmTone.custom(source, ownPackage) == null) throw new Unavailable();
        Uri uri = Uri.parse(source);
        try {
            if (!present(db, READ_GRANT, source)) {
                // Do not claim another feature's permission as ours to release later.
                if (hasRead(resolver, uri)) throw new Unavailable();
                ContentValues record = new ContentValues();
                record.put("source", source);
                db.insertOrThrow("alarm_tone_grants", null, record);
            }
            resolver.takePersistableUriPermission(uri, Intent.FLAG_GRANT_READ_URI_PERMISSION);
            if (!hasRead(resolver, uri)) throw new Unavailable();
        } catch (RuntimeException unavailable) {
            retireUnused(db, source);
            throw new Unavailable();
        }
    }

    void retireUnused(SQLiteDatabase db, String source) {
        if (AlarmTone.custom(source, ownPackage) == null) return;
        try {
            if (!present(db, READ_GRANT, source) || present(db, REFERENCES, source)) return;
            Uri uri = Uri.parse(source);
            if (hasRead(resolver, uri)) resolver.releasePersistableUriPermission(uri, Intent.FLAG_GRANT_READ_URI_PERMISSION);
            db.delete("alarm_tone_grants", "source=?", new String[]{source});
        } catch (RuntimeException unavailable) {
            // Keep our marker so a later reconciliation can retry.
        }
    }

    void reconcile(SQLiteDatabase db) {
        List<String> grants = new ArrayList<>();
        try (Cursor rows = db.rawQuery("SELECT source FROM alarm_tone_grants", null)) {
            while (rows.moveToNext()) grants.add(rows.getString(0));
        }
        for (String grant : grants) retireUnused(db, grant);
    }

    static boolean hasRead(ContentResolver resolver, Uri target) {
        for (UriPermission permission : resolver.getPersistedUriPermissions()) {
            if (permission.isReadPermission() && target.equals(permission.getUri())) return true;
        }
        return false;
    }

    private static boolean present(SQLiteDatabase db, String query, String source) {
        try (Cursor row = db.rawQuery(query, new String[]{source})) {
            return row.moveToFirst();
        }
    }
}
