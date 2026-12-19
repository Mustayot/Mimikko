package org.mimikko.launcher.bangumi;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/** M146 foreground visit. Only a submitted query arms the donor's destruction-time write. */
final class BangumiHistory {
    interface Store {
        Set<String> read();
        void write(Set<String> rows);
    }

    // Accessed on the Android UI thread. No Activity, context or search terms are held statically.
    private static long lastOwner;
    private final long owner = ++lastOwner;
    private final Store store;
    private final ArrayList<String> terms = new ArrayList<>();
    private boolean closed, dirty, visible, writable;
    private String submitted;

    BangumiHistory(Store store) {
        this.store = store;
        Set<String> raw = store.read();
        // Invalid data is not a verified empty shelf. Never overwrite it from this visit.
        if (raw == null || raw.size() > 10) return;
        for (int i = 0; i < 10; i++) {
            String prefix = i + "_";
            for (String entry : raw) {
                if (entry != null && entry.startsWith(prefix)) {
                    String term = entry.substring(prefix.length());
                    if (!term.isEmpty() && !terms.contains(term)) terms.add(term);
                    break;
                }
            }
        }
        writable = raw.size() == terms.size();
    }

    boolean active() { return !closed && owner == lastOwner; }
    boolean visible() { return active() && visible; }
    List<String> rows() { return Collections.unmodifiableList(terms); }
    String submitted() { return submitted; }
    void focus(boolean focused) { if (active()) visible = focused && !terms.isEmpty(); }
    boolean back() {
        if (!visible()) return false;
        visible = false;
        return true;
    }
    boolean submit(String input) {
        if (!active()) return false;
        visible = false;
        String term = input.trim();
        if (term.isEmpty()) return false;
        submitted = term;
        terms.remove(term);
        terms.add(0, term);
        if (terms.size() > 10) terms.remove(10);
        dirty = true;
        return true;
    }
    boolean replay(String row) { return visible() && terms.contains(row) && submit(row); }
    void remove(String row) { if (visible()) terms.remove(row); }
    void clear() {
        if (!visible()) return;
        terms.clear();
        visible = false;
    }
    void close() {
        if (active() && writable && dirty) {
            Set<String> rows = new HashSet<>();
            for (int i = 0; i < terms.size(); i++) rows.add(i + "_" + terms.get(i));
            store.write(rows);
        }
        closed = true;
    }
}
