package com.android.launcher3;

import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;

import java.util.Collections;
import java.util.Set;
import java.util.function.IntSupplier;
import java.util.function.Supplier;

/** Worker-owned choice with a coherent read snapshot for the existing icon cache. */
final class IconPackSession {
    private static final String SELECTION = "local_icon_pack";

    enum Result { UNCHANGED, APPLIED, STALE, REJECTED }

    private static final class State {
        final LocalIconPack pack;
        final int day;

        State(LocalIconPack pack, int day) {
            this.pack = pack;
            this.day = day;
        }
    }

    private final PackageManager pm;
    private final SharedPreferences prefs;
    private final IntSupplier localDay;
    private volatile State active = new State(null, 0);
    private boolean ready;

    IconPackSession(PackageManager pm, SharedPreferences prefs, IntSupplier localDay) {
        this.pm = pm;
        this.prefs = prefs;
        this.localDay = localDay;
    }

    String selection() {
        return prefs.getString(SELECTION, "");
    }

    void ensurePrepared() {
        if (ready) return;
        String current = selection();
        active = new State(current.isEmpty() ? null : LocalIconPack.load(pm, current),
                localDay.getAsInt());
        ready = true;
    }

    Result choose(String expected, String next) {
        ensurePrepared();
        String selected = selection();
        if (!selected.equals(expected)) return Result.STALE;
        if (selected.equals(next)) return Result.UNCHANGED;
        if (next == null) return Result.REJECTED;
        LocalIconPack pack = next.isEmpty() ? null : LocalIconPack.load(pm, next);
        if (!next.isEmpty() && pack == null) return Result.REJECTED;
        prefs.edit().putString(SELECTION, next).apply();
        active = new State(pack, localDay.getAsInt());
        return Result.APPLIED;
    }

    boolean refreshPackages(String... names) {
        ensurePrepared();
        String selected = selection();
        if (selected.isEmpty()) return false;
        for (String name : names) {
            if (!selected.equals(name)) continue;
            State before = active;
            LocalIconPack candidate = LocalIconPack.load(pm, selected);
            LocalIconPack old = before.pack;
            if (candidate == old || (candidate != null && old != null
                    && candidate.version == old.version && candidate.lastUpdate == old.lastUpdate)) {
                return false;
            }
            active = new State(candidate, localDay.getAsInt());
            return true;
        }
        return false;
    }

    boolean refreshDate() {
        ensurePrepared();
        State before = active;
        if (before.pack == null || !before.pack.mapping.hasCalendars()) return false;
        int day = localDay.getAsInt();
        if (before.day == day) return false;
        active = new State(before.pack, day);
        return true;
    }

    Set<String> calendarComponents() {
        LocalIconPack pack = active.pack;
        return pack == null ? Collections.emptySet() : pack.mapping.calendarComponents();
    }

    boolean affects(String component) {
        State current = active;
        return current.pack != null && affects(current, component);
    }

    private static boolean affects(State current, String component) {
        return current.pack.hasLayers() || current.pack.mapping.staticIcon(component) != 0
                || current.pack.mapping.calendarIcon(component, current.day) != 0;
    }

    String stamp(String stock, String component, boolean personal) {
        State current = active;
        LocalIconPack pack = current.pack;
        if (!personal || pack == null || !affects(current, component)) return stock;
        boolean dynamic = pack.mapping.calendarIcon(component, current.day) != 0;
        // The same pack version can now affect more components than its earlier cache stamp.
        return stock + "|local-iconpack:2:" + pack.packageName + ":" + pack.version
                + ":" + pack.lastUpdate + (dynamic ? ":" + current.day : "");
    }

    Drawable render(String component, boolean personal, Resources resources, Supplier<Drawable> stock) {
        State current = active;
        return personal && current.pack != null
                ? current.pack.render(component, current.day, resources, stock) : stock.get();
    }
}
