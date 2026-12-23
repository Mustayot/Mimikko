package com.android.launcher3;

import static com.android.launcher3.LauncherSettings.Favorites.CONTAINER_DESKTOP;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * UI-only view of a complete and owned workspace bind snapshot. The model, durable ranks, favorites,
 * widget allocations and legacy backup representation remain unchanged. No live authority yet:
 * only a coordinated provider/loader migration can authorize this view for the Launcher.
 */
final class CompanionWorkspaceProjection {
    private CompanionWorkspaceProjection() {}

    static final class Slice {
        final List<Long> screens;
        final List<ItemInfo> items;
        final List<LauncherAppWidgetInfo> widgets;
        private final CompanionPageTopology.Snapshot snapshot;
        private final Object bindOwner;

        private Slice(CompanionPageTopology.Snapshot snapshot, Object bindOwner, List<Long> screens,
                List<ItemInfo> items, List<LauncherAppWidgetInfo> widgets) {
            this.snapshot = snapshot;
            this.bindOwner = bindOwner;
            this.screens = Collections.unmodifiableList(screens);
            this.items = Collections.unmodifiableList(items);
            this.widgets = Collections.unmodifiableList(widgets);
        }

        /** Recheck on each queued bind stage, not only when the work was captured. */
        boolean belongsTo(CompanionPageTopology.Snapshot current, Object currentOwner) {
            return CompanionPageTopology.acceptsBind(current, snapshot, currentOwner, bindOwner);
        }
    }

    /**
     * Inputs must come from one complete BgDataModel snapshot: allItems includes folder descendants,
     * not just the top-level items Launcher receives. Returning null denies a typed bind. It is not
     * an instruction to omit rows in the model or to fall back to a potentially parked screen.
     */
    static Slice capture(CompanionPageTopology.Snapshot current, CompanionPageTopology.Snapshot captured,
            Object currentOwner, Object capturedOwner, List<Long> durableOrder, Iterable<ItemInfo> allItems,
            List<ItemInfo> items, List<LauncherAppWidgetInfo> widgets) {
        if (!CompanionPageTopology.acceptsBind(current, captured, currentOwner, capturedOwner)
                || durableOrder == null || !captured.durableOrder.equals(durableOrder)
                || allItems == null || items == null || widgets == null) return null;
        Map<Long, ItemInfo> byId = new HashMap<>();
        Map<Long, List<Long>> children = new HashMap<>();
        Set<Long> screens = new HashSet<>(durableOrder);
        Set<Long> hidden = new HashSet<>();
        ArrayDeque<Long> roots = new ArrayDeque<>();
        for (ItemInfo item : allItems) {
            if (item == null || item.id < 0 || byId.put(item.id, item) != null) return null;
            if (item.container >= 0) {
                children.computeIfAbsent(item.container, ignored -> new ArrayList<>()).add(item.id);
            } else {
                roots.add(item.id);
                if (item.container == CONTAINER_DESKTOP) {
                    if (!screens.contains(item.screenId)) return null;
                    if (!captured.present && item.screenId == CompanionPageTopology.COMPANION) {
                        hidden.add(item.id);
                    }
                }
            }
        }
        int rooted = 0;
        while (!roots.isEmpty()) {
            long id = roots.removeFirst();
            rooted++;
            List<Long> owned = children.get(id);
            if (owned != null) {
                roots.addAll(owned);
                if (hidden.contains(id)) hidden.addAll(owned);
            }
        }
        if (rooted != byId.size()) return null; // Missing ancestor or a cyclic container chain.

        Set<Long> seen = new HashSet<>();
        List<ItemInfo> visible = project(items, byId, hidden, seen);
        List<LauncherAppWidgetInfo> visibleWidgets = project(widgets, byId, hidden, seen);
        if (visible == null || visibleWidgets == null) return null;
        return new Slice(captured, capturedOwner, captured.visibleDesktop(), visible, visibleWidgets);
    }

    private static <T extends ItemInfo> List<T> project(List<T> source, Map<Long, ItemInfo> byId,
            Set<Long> hidden, Set<Long> seen) {
        List<T> visible = new ArrayList<>();
        for (T item : source) {
            if (item == null || byId.get(item.id) != item || !seen.add(item.id)) return null;
            if (!hidden.contains(item.id)) visible.add(item);
        }
        return visible;
    }
}
