package com.android.launcher3;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.function.Predicate;

/** One pointer drag: preview is isolated and only a changed, completed drop yields an order. */
final class ShortcutDragOrder<T> {
    private final List<T> initial;
    private final List<T> preview;
    private int position;
    private boolean active = true;

    ShortcutDragOrder(List<T> initial, int position) {
        if (position < 0 || position >= initial.size()) {
            throw new IllegalArgumentException("Invalid drag start position");
        }
        this.initial = new ArrayList<>(initial);
        preview = new ArrayList<>(initial);
        this.position = position;
    }

    List<T> preview() { return Collections.unmodifiableList(preview); }

    boolean move(int from, int to) {
        return move(from, to, next -> true);
    }

    boolean move(int from, int to, Predicate<List<T>> allowed) {
        if (!active || from != position || to < 0 || to >= preview.size() || from == to) return false;
        List<T> next = new ArrayList<>(preview);
        next.add(to, next.remove(from));
        if (!allowed.test(next)) return false;
        preview.clear();
        preview.addAll(next);
        position = to;
        return true;
    }

    List<T> finish(boolean committedDrop) {
        if (!active) return null;
        active = false;
        return committedDrop && !initial.equals(preview) ? new ArrayList<>(preview) : null;
    }
}
