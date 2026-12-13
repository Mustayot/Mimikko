package org.mimikko.launcher.planner;

/** FloatingButtonMenu.apP/em/en: the alternate editor is committed only on a completed close. */
final class NotebookChoice {
    static final class Motion {
        final boolean reveal;
        final boolean swap;

        private Motion(boolean reveal, boolean swap) {
            this.reveal = reveal;
            this.swap = swap;
        }
    }

    private final Notebook book;
    private Motion pending;

    NotebookChoice(Notebook book) {
        this.book = book;
    }

    boolean active() {
        return pending != null || book.expanded();
    }

    Motion begin(boolean other) {
        if (pending != null || book.searching() || (other && !book.expanded())) return null;
        pending = new Motion(!book.expanded(), other);
        return pending;
    }

    Motion hide() {
        if (pending != null) return null;
        // An accepted list item already clears the presenter's expanded flag.
        pending = new Motion(false, false);
        return pending;
    }

    boolean complete(Motion motion) {
        if (motion == null || pending != motion) return false;
        pending = null;
        if (book.searching()) return false;
        if (motion.swap && book.expanded()) {
            book.selectOther();
            return true;
        }
        if (motion.reveal != book.expanded()) book.expandOrClose();
        return false;
    }

    void reset() {
        pending = null;
        if (book.expanded()) book.expandOrClose();
    }
}
