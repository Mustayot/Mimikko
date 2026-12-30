package org.mimikko.launcher.planner;

/** The P5 list presenter and the floating editor choice are distinct state machines. */
final class Notebook {
    static final int ROOT = -200, MEMOS = -100, CHECKLISTS = -101, DIARY = -102;
    static final String PREF = "fab_menu_status";

    static final class Entry {
        final Reminder item;
        final long updated;
        final boolean typed, locked;

        Entry(Reminder item, long updated, boolean typed) {
            this(item, updated, typed, false);
        }

        Entry(Reminder item, long updated, boolean typed, boolean locked) {
            this.locked = locked;
            this.typed = typed;
            this.item = item;
            this.updated = updated;
        }
    }

    private int parent = ROOT;
    private String query; // null: list; empty: search prompt, not a match-all request.
    private int searchFrom;
    private int resultFolder;
    private boolean expanded;
    private int choice;
    private long lastClick;

    Notebook(int savedChoice) {
        choice = savedChoice == 0 ? 0 : 1;
    }

    int parent() {
        return parent;
    }

    int searchResultFolder() { return resultFolder; }

    String submittedQuery() { return query; }

    boolean searching() {
        return query != null;
    }

    boolean results() {
        return searching() && resultFolder == 0;
    }

    String query() {
        return results() ? query : null;
    }

    void open(FolderIndex.Folder folder) {
        if (results()) resultFolder = folder.id;
        else if (folder.parent != parent) throw new IllegalArgumentException();
        expanded = false;
        parent = folder.id;
    }

    void enter(int category) {
        if (category != MEMOS && category != CHECKLISTS && category != DIARY) throw new IllegalArgumentException();
        parent = category;
        expanded = false;
    }

    void search() {
        expanded = false;
        searchFrom = parent;
        query = "";
    }

    void showFiles() {
        query = null;
        resultFolder = 0;
        expanded = false;
    }

    void submit(String raw) {
        if (!searching()) return;
        // Refining from inside a match changes the adapter, not the browsed
        // directory. File list still returns to the directory under the query.
        searchFrom = parent;
        resultFolder = 0;
        query = raw.trim();
    }

    /** Reloads must not leave a deleted folder selected or redirect a pending operation. */
    boolean reconcile(FolderIndex index) {
        if (searchFrom > 0 && !index.contains(searchFrom)) searchFrom = ROOT;
        if (results()) {
            parent = searchFrom;
            return false; // Keep unsubmitted text and the active IME.
        }
        if (parent <= 0 || (index.contains(parent)
                && (!searching() || index.inside(parent, resultFolder)))) return false;
        parent = searching() ? searchFrom : ROOT;
        resultFolder = 0;
        expanded = false;
        return true;
    }

    boolean back(FolderIndex index) {
        expanded = false;
        if (results()) query = null;
        else if (parent == resultFolder) {
            resultFolder = 0;
            parent = searchFrom;
        } else if (parent > 0) parent = index.get(parent).parent;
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
