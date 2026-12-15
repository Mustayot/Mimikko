package com.android.launcher3;

import java.util.LinkedHashSet;
import java.util.Set;

/** One foreground hide-mode selection. Keys identify a component in a specific profile. */
final class HiddenAppPicker {
    private final Set<String> offered;
    private final Set<String> selected = new LinkedHashSet<>();
    private boolean active = true;

    HiddenAppPicker(Set<String> offered) {
        this.offered = new LinkedHashSet<>(offered);
    }

    void choose(String key, boolean checked) {
        if (!active || key == null || !offered.contains(key)) return;
        if (checked) selected.add(key);
        else selected.remove(key);
    }

    boolean canConfirm() {
        return active && !selected.isEmpty();
    }

    Set<String> selection() {
        return new LinkedHashSet<>(selected);
    }

    void cancel() {
        active = false;
        selected.clear();
    }
}
