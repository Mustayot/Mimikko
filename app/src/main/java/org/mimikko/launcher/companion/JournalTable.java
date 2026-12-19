package org.mimikko.launcher.companion;

import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;

import org.mimikko.launcher.companion.Journal.Entry;
import org.mimikko.launcher.companion.Journal.Kind;

import java.time.Clock;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ThreadLocalRandom;

/** All calls run inside the companion transaction. A receipt itself is the collectible. */
final class JournalTable {
    static final int PAGE = 20;

    static void create(SQLiteDatabase db) {
        db.execSQL("CREATE TABLE journal (seq INTEGER PRIMARY KEY, kind TEXT NOT NULL,"
                + " target INTEGER NOT NULL, recorded INTEGER NOT NULL, rules INTEGER NOT NULL,"
                + " design INTEGER NOT NULL CHECK(design BETWEEN -1 AND 1), UNIQUE(kind,target))");
        db.execSQL("CREATE INDEX events_action ON events(action)");
    }

    static Journal read(SQLiteDatabase db, Clock clock) {
        Journal journal;
        try (Cursor row = db.rawQuery("SELECT (SELECT COUNT(*) FROM journal WHERE kind='STAMP'),"
                + " (SELECT COUNT(*) FROM events WHERE action='play'),"
                + " (SELECT COUNT(*) FROM journal WHERE kind='VISITS'),"
                + " (SELECT COUNT(*) FROM journal WHERE kind='PLAYS')", null)) {
            if (!row.moveToFirst()) throw new IllegalStateException("Missing activity counts");
            journal = new Journal(clock, row.getLong(0), row.getLong(1), row.getLong(2), row.getLong(3));
        }
        try (Cursor rows = db.rawQuery("SELECT target FROM journal WHERE kind='STAMP'"
                + " AND target BETWEEN ? AND ?", new String[] {
                        Long.toString(journal.stamp(Journal.WINDOW - 1).target),
                        Long.toString(journal.today.toEpochDay())})) {
            while (rows.moveToNext()) journal.stamped.add(rows.getLong(0));
        }
        return journal;
    }

    static final class Receipt {
        final long seq, recorded;
        final Entry entry;
        final int design;

        Receipt(Cursor row) {
            seq = row.getLong(0);
            entry = new Entry(Kind.valueOf(row.getString(1)), row.getLong(2));
            recorded = row.getLong(3);
            design = row.getInt(4);
        }
    }

    private static final String SELECT = "SELECT seq,kind,target,recorded,design FROM journal";

    static List<Receipt> history(SQLiteDatabase db, long before) {
        List<Receipt> page = new ArrayList<>();
        try (Cursor rows = db.rawQuery(SELECT + " WHERE seq<? ORDER BY seq DESC LIMIT " + (PAGE + 1),
                new String[] {Long.toString(before)})) {
            while (rows.moveToNext()) page.add(new Receipt(rows));
        }
        return page;
    }

    static CheckInRecords checkIns(SQLiteDatabase db, Clock clock, CheckInRecords.Window page) {
        if (page == null) {
            // Pin both ends and the append-only receipt cutoff until the user reopens records.
            // There is no registration timestamp. Do not invent days before the first stamp.
            long today = LocalDate.now(clock).toEpochDay();
            try (Cursor row = db.rawQuery("SELECT target, (SELECT MAX(seq) FROM journal)"
                    + " FROM journal WHERE kind='STAMP' AND target<=? ORDER BY target LIMIT 1",
                    new String[] {Long.toString(today)})) {
                if (!row.moveToFirst()) return null;
                page = new CheckInRecords.Window(row.getLong(0), today, row.getLong(1));
            }
        }
        Map<Long, Long> recorded = new HashMap<>();
        try (Cursor rows = db.rawQuery("SELECT target,recorded FROM journal WHERE kind='STAMP'"
                + " AND target BETWEEN ? AND ? AND seq<=?", new String[] {
                        Long.toString(page.start), Long.toString(page.end),
                        Long.toString(page.throughSequence)})) {
            while (rows.moveToNext()) recorded.put(rows.getLong(0), rows.getLong(1));
        }
        return new CheckInRecords(page, recorded);
    }

    private static Receipt find(SQLiteDatabase db, Entry entry) {
        try (Cursor row = db.rawQuery(SELECT + " WHERE kind=? AND target=?",
                new String[] {entry.kind.name(), Long.toString(entry.target)})) {
            return row.moveToFirst() ? new Receipt(row) : null;
        }
    }

    static Receipt record(SQLiteDatabase db, Clock clock, Entry entry) {
        // A retry may be outside the calendar window or after earning a later design.
        Receipt previous = find(db, entry);
        if (previous != null) return previous;
        return insert(db, read(db, clock), entry);
    }

    static Receipt recordToday(SQLiteDatabase db, Clock clock, Entry expected) {
        Journal now = read(db, clock);
        // The user authorized the displayed day as Today, never an implicit make-up.
        if (expected.kind != Kind.STAMP || expected.target != now.today.toEpochDay()) return null;
        Receipt previous = find(db, expected);
        return previous == null ? insert(db, now, expected) : previous;
    }

    private static Receipt insert(SQLiteDatabase db, Journal now, Entry entry) {
        if (!now.eligible(entry)) return null;
        int design = entry.kind == Kind.STAMP ? -1 : ThreadLocalRandom.current().nextInt(2);
        db.execSQL("INSERT INTO journal(kind,target,recorded,rules,design) VALUES(?,?,?,1,?)",
                new Object[] {entry.kind.name(), entry.target, now.today.toEpochDay(), design});
        return find(db, entry);
    }
}
