package com.android.launcher3;

import com.android.launcher3.DockIcons.Icon;

import java.util.function.Consumer;

/** Dialog-local state; dismissal invalidates late or duplicate callbacks. */
final class DockSelection {
    private Icon current;
    private boolean closed;

    DockSelection(Icon saved) {
        current = saved;
    }

    Icon current() {
        return current;
    }

    void select(Icon selected) {
        if (!closed) current = selected;
    }

    void confirm(Consumer<Icon> save) {
        if (closed) return;
        closed = true;
        save.accept(current);
    }

    void cancel() {
        closed = true;
    }
}
