package com.android.launcher3;

import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;

import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.LauncherSettings.WorkspaceScreens;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

/** Removes one fully bound ordinary page from the existing Launcher3 database. */
final class WorkspacePageRemovalStore {
    private final SQLiteDatabase db;
    private final Fence fence;

    /** A typed caller can validate or update ownership inside the exact removal transaction. */
    interface Fence {
        Fence LEGACY = new Fence() {
            @Override public boolean permit(long screen) { return true; }
            @Override public long reveal(long candidate, List<Long> order) { return candidate; }
            @Override public void beforeCommit(List<Long> removed) {}
        };
        boolean permit(long screen);
        long reveal(long candidate, List<Long> order);
        void beforeCommit(List<Long> removed);
    }

    WorkspacePageRemovalStore(SQLiteDatabase db) {
        this(db, Fence.LEGACY);
    }

    WorkspacePageRemovalStore(SQLiteDatabase db, Fence fence) {
        this.db = db;
        this.fence = fence;
    }

    static final class Row {
        final long id;
        final long container;
        final int type;
        final int widget;

        Row(long id, long container, int type, int widget) {
            this.id = id;
            this.container = container;
            this.type = type;
            this.widget = type == Favorites.ITEM_TYPE_APPWIDGET ? widget : -1;
        }

        @Override
        public boolean equals(Object other) {
            if (!(other instanceof Row)) return false;
            Row row = (Row) other;
            return id == row.id && container == row.container
                    && type == row.type && widget == row.widget;
        }

        @Override
        public int hashCode() {
            return Objects.hash(id, container, type, widget);
        }
    }

    /** Returned only after commit; widget host changes belong to the caller, never the store. */
    static final class Outcome {
        final long revealScreen;
        final List<Integer> widgets;
        final List<Long> previousOrder;

        Outcome(long revealScreen, List<Integer> widgets, List<Long> previousOrder) {
            this.revealScreen = revealScreen;
            this.widgets = Collections.unmodifiableList(widgets);
            this.previousOrder = Collections.unmodifiableList(previousOrder);
        }
    }

    Outcome remove(long screen, long selectedHome, Map<Long, Row> expected) {
        if (screen <= 0 || screen == selectedHome || expected == null) return null;
        try {
            db.beginTransaction();
            try {
                List<Long> order = screenOrder();
                int index = order.indexOf(screen);
                if (index < 0 || order.size() < 2 || !fence.permit(screen)) return null;
                long reveal = fence.reveal(order.get(index + 1 < order.size() ? index + 1 : index - 1), order);
                Map<Long, Row> actual = pageRows(screen);
                if (!actual.equals(expected)) return null; // Includes deferred/unbound children.

                List<Integer> widgets = new ArrayList<>();
                for (Row row : actual.values()) {
                    // Only flat children of bound top-level folders are supported.
                    if ((row.container != Favorites.CONTAINER_DESKTOP
                            || row.type != Favorites.ITEM_TYPE_FOLDER) && hasChildren(row.id)) return null;
                    if (row.widget <= 0) continue;
                    if (!onlyOwner(row.widget)) return null;
                    widgets.add(row.widget);
                }
                // Delete folder children before their parent. The validated closures are flat.
                for (Row row : actual.values()) {
                    if (row.container != Favorites.CONTAINER_DESKTOP) deleteRow(row);
                }
                for (Row row : actual.values()) {
                    if (row.container == Favorites.CONTAINER_DESKTOP) deleteRow(row);
                }
                requireOne(db.delete(WorkspaceScreens.TABLE_NAME, WorkspaceScreens._ID + "=?",
                        new String[]{Long.toString(screen)}));
                fence.beforeCommit(Collections.singletonList(screen));
                db.setTransactionSuccessful();
                return new Outcome(reveal, widgets, order);
            } finally {
                db.endTransaction();
            }
        } catch (SQLiteException changed) {
            return null;
        }
    }

    static final class PruneOutcome {
        final List<Long> order;
        final boolean retainedVisiblePage;

        PruneOutcome(List<Long> order, boolean retainedVisiblePage) {
            this.order = Collections.unmodifiableList(order);
            this.retainedVisiblePage = retainedVisiblePage;
        }
    }

    /** Automatic empty-page cleanup is a membership delta, never a UI order replacement. */
    PruneOutcome pruneEmpty(Collection<Long> requested, long selectedHome) {
        db.beginTransaction();
        try {
            List<Long> latest = screenOrder();
            boolean retained = false;
            List<Long> allowed = new ArrayList<>();
            for (long screen : new java.util.LinkedHashSet<>(requested)) {
                if (screen <= 0 || !latest.contains(screen)) continue;
                if (screen == selectedHome || !fence.permit(screen) || !isEmptyScreen(screen)) {
                    retained = true;
                    continue;
                }
                allowed.add(screen);
            }
            for (long screen : allowed) {
                requireOne(db.delete(WorkspaceScreens.TABLE_NAME, WorkspaceScreens._ID + "=?",
                        new String[]{Long.toString(screen)}));
                latest.remove(Long.valueOf(screen));
            }
            fence.beforeCommit(allowed);
            db.setTransactionSuccessful();
            return new PruneOutcome(latest, retained);
        } finally {
            db.endTransaction();
        }
    }

    private boolean isEmptyScreen(long screen) {
        try (Cursor rows = db.rawQuery("SELECT 1 FROM " + Favorites.TABLE_NAME + " WHERE "
                + Favorites.CONTAINER + "=? AND " + Favorites.SCREEN + "=? LIMIT 1",
                new String[]{Integer.toString(Favorites.CONTAINER_DESKTOP),
                        Long.toString(screen)})) {
            return !rows.moveToNext();
        }
    }

    private static void requireOne(int affected) {
        if (affected != 1) throw new SQLiteException();
    }

    private void deleteRow(Row row) {
        requireOne(db.delete(Favorites.TABLE_NAME,
                Favorites._ID + "=? AND " + Favorites.CONTAINER + "=?",
                new String[]{Long.toString(row.id), Long.toString(row.container)}));
    }

    private List<Long> screenOrder() {
        List<Long> result = new ArrayList<>();
        try (Cursor rows = db.rawQuery("SELECT " + WorkspaceScreens._ID + " FROM "
                + WorkspaceScreens.TABLE_NAME + " WHERE " + WorkspaceScreens._ID + ">=0"
                + " ORDER BY " + WorkspaceScreens.SCREEN_RANK + "," + WorkspaceScreens._ID, null)) {
            while (rows.moveToNext()) result.add(rows.getLong(0));
        }
        return result;
    }

    private Map<Long, Row> pageRows(long screen) {
        String target = Favorites.CONTAINER + "=? AND " + Favorites.SCREEN + "=?";
        String owner = Integer.toString(Favorites.CONTAINER_DESKTOP);
        String page = Long.toString(screen);
        String folder = Integer.toString(Favorites.ITEM_TYPE_FOLDER);
        Map<Long, Row> result = new LinkedHashMap<>();
        try (Cursor rows = db.rawQuery("SELECT " + Favorites._ID + "," + Favorites.CONTAINER + ","
                + Favorites.ITEM_TYPE + "," + Favorites.APPWIDGET_ID + " FROM "
                + Favorites.TABLE_NAME + " WHERE (" + target + ") OR " + Favorites.CONTAINER
                + " IN (SELECT " + Favorites._ID + " FROM " + Favorites.TABLE_NAME
                + " WHERE " + target + " AND " + Favorites.ITEM_TYPE + "=?)"
                + " ORDER BY " + Favorites._ID, new String[]{owner, page, owner, page, folder})) {
            while (rows.moveToNext()) {
                Row row = new Row(rows.getLong(0), rows.getLong(1), rows.getInt(2), rows.getInt(3));
                result.put(row.id, row);
            }
        }
        return result;
    }

    private boolean hasChildren(long parent) {
        try (Cursor rows = db.rawQuery("SELECT 1 FROM " + Favorites.TABLE_NAME + " WHERE "
                + Favorites.CONTAINER + "=? LIMIT 1", new String[]{Long.toString(parent)})) {
            return rows.moveToNext();
        }
    }

    private boolean onlyOwner(int widget) {
        try (Cursor rows = db.rawQuery("SELECT COUNT(*) FROM " + Favorites.TABLE_NAME + " WHERE "
                + Favorites.APPWIDGET_ID + "=?", new String[]{Integer.toString(widget)})) {
            return rows.moveToNext() && rows.getLong(0) == 1;
        }
    }
}
