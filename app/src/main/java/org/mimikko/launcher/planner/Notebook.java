package org.mimikko.launcher.planner;

/** The P5 list presenter and the floating editor choice are distinct state machines. */
final class Notebook {
    static final int ROOT = -200, MEMOS = -100, CHECKLISTS = -101, DIARY = -102;
    static final String PREF = "fab_menu_status";

    static final class Entry {
        final Reminder item;
        final long updated;

        Entry(Reminder item, long updated) {
            this.item = item;
            this.updated = updated;
        }
    }

    private int parent = ROOT;
    private String query; // null: list; empty: search prompt, not a match-all request.
    private boolean expanded;
    private int choice;
    private long lastClick;

    Notebook(int savedChoice) {
        choice = savedChoice == 0 ? 0 : 1;
    }

    int parent() {
        return parent;
    }

    boolean searching() {
        return query != null;
    }

    String query() {
        return query;
    }

    void enter(int category) {
        if (category != MEMOS && category != CHECKLISTS && category != DIARY) throw new IllegalArgumentException();
        parent = category;
        expanded = false;
    }

    void search() {
        expanded = false;
        query = "";
    }

    void submit(String raw) {
        if (searching()) query = raw.trim();
    }

    boolean back() {
        expanded = false;
        if (searching()) query = null;
        else if (parent != ROOT) parent = ROOT;
        else return false;
        return true;
    }

    boolean accept(long elapsed) {
        if (Math.abs(elapsed - lastClick) < 400) return false;
        expanded = false;
        lastClick = elapsed;
        return true;
    }

    int choice() {
        return choice;
    }

    Reminder.Kind createKind() {
        return choice == 0 ? Reminder.Kind.NOTE : Reminder.Kind.TODO;
    }

    boolean expanded() {
        return expanded;
    }

    void expandOrClose() {
        expanded = !expanded;
    }

    void selectOther() {
        if (!expanded) return;
        expanded = false;
        choice = 1 - choice;
    }
}
