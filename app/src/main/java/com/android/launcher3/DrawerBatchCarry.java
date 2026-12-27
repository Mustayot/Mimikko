package com.android.launcher3;

import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;

/** In-memory marks of one Classic drawer adapter, never a pending placement or folder name. */
final class DrawerBatchCarry<A, P> {
    private final long screen;
    private final P page;
    private final Map<String, A> ordered;

    private DrawerBatchCarry(long screen, P page, Map<String, A> ordered) {
        this.screen = screen;
        this.page = page;
        this.ordered = ordered;
    }

    static <A, P> DrawerBatchCarry<A, P> capture(long screen, P page,
            DrawerBatchSelection selection, Map<A, String> bound) {
        if (!selection.hasSelection()) return null;
        Map<String, A> byKey = new HashMap<>();
        bound.forEach((app, key) -> byKey.put(key, app));
        Map<String, A> result = new LinkedHashMap<>();
        for (String key : selection.ordered()) {
            A app = byKey.get(key);
            if (app == null) return null;
            result.put(key, app);
        }
        return new DrawerBatchCarry<>(screen, page, result);
    }

    boolean restore(long screen, P page, Map<String, A> live, Map<A, String> eligible,
            DrawerBatchSelection selection) {
        if (screen != this.screen || page != this.page || ordered.size() > selection.remaining()) {
            return false;
        }
        for (Map.Entry<String, A> entry : ordered.entrySet()) {
            String key = entry.getKey();
            A app = entry.getValue();
            if (live.get(key) != app || !key.equals(eligible.get(app))) return false;
        }
        for (String key : ordered.keySet()) selection.toggle(key);
        return true;
    }
}
