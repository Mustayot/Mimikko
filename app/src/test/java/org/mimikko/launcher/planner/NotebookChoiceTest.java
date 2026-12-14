package org.mimikko.launcher.planner;

import static org.junit.Assert.*;

import org.junit.Test;

public class NotebookChoiceTest {
    @Test public void onlyCompletedAlternateCloseChangesWhatAddWillCreate() {
        Notebook book = new Notebook(0);
        NotebookChoice menu = new NotebookChoice(book);
        assertNull(menu.begin(true));
        NotebookChoice.Motion open = menu.begin(false);
        assertTrue(open.reveal);
        assertNull(menu.begin(false));
        assertFalse(menu.complete(open));
        assertTrue(book.expanded());
        NotebookChoice.Motion swap = menu.begin(true);
        assertFalse(swap.reveal);
        assertNull(menu.begin(false));
        assertEquals(Reminder.Kind.NOTE, book.createKind());
        assertTrue(menu.complete(swap));
        assertEquals(Reminder.Kind.TODO, book.createKind());
        assertFalse(menu.complete(swap));
        assertFalse(book.expanded());
    }

    @Test public void activeStateIncludesBothOpeningAndClosingWork() {
        Notebook book = new Notebook(0);
        NotebookChoice menu = new NotebookChoice(book);
        assertFalse(menu.active());
        NotebookChoice.Motion opening = menu.begin(false);
        assertTrue(menu.active());
        menu.complete(opening);
        assertTrue(menu.active());
        NotebookChoice.Motion closing = menu.begin(true);
        assertTrue(menu.active());
        menu.reset();
        assertFalse(menu.active());
        assertFalse(menu.complete(closing));
        assertEquals(Reminder.Kind.NOTE, book.createKind());
    }

    @Test public void primaryCloseLeavesTheCommittedKindAlone() {
        Notebook book = new Notebook(1);
        NotebookChoice menu = new NotebookChoice(book);
        menu.complete(menu.begin(false));
        assertFalse(menu.complete(menu.begin(false)));
        assertFalse(book.expanded());
        assertEquals(Reminder.Kind.TODO, book.createKind());
    }

    @Test public void pauseAndStaleAnimationEndsCannotReopenOrSwap() {
        Notebook book = new Notebook(1);
        NotebookChoice menu = new NotebookChoice(book);
        NotebookChoice.Motion old = menu.begin(false);
        menu.reset();
        NotebookChoice.Motion current = menu.begin(false);
        assertFalse(menu.complete(old));
        assertFalse(book.expanded());
        menu.complete(current);
        assertTrue(book.expanded());
        NotebookChoice.Motion swap = menu.begin(true);
        menu.reset();
        assertFalse(menu.complete(swap));
        assertFalse(book.expanded());
        assertEquals(1, book.choice());
    }

    @Test public void itemDismissalIsNotAnEditorSwitch() {
        Notebook book = new Notebook(0);
        NotebookChoice menu = new NotebookChoice(book);
        menu.complete(menu.begin(false));
        assertTrue(book.accept(1000));
        NotebookChoice.Motion close = menu.hide();
        assertFalse(close.reveal);
        assertFalse(close.swap);
        assertNull(menu.begin(true));
        assertNull(menu.hide());
        assertFalse(menu.complete(close));
        assertEquals(Reminder.Kind.NOTE, book.createKind());
    }

    @Test public void searchKeepsItsParentAndBlocksNewChoices() {
        Notebook book = new Notebook(0);
        book.enter(Notebook.CHECKLISTS);
        NotebookChoice menu = new NotebookChoice(book);
        menu.complete(menu.begin(false));
        NotebookChoice.Motion swap = menu.begin(true);
        book.search();
        assertFalse(menu.complete(swap));
        assertNull(menu.begin(false));
        assertTrue(book.back(new FolderIndex(java.util.Collections.emptyList())));
        assertEquals(Notebook.CHECKLISTS, book.parent());
        assertEquals(Reminder.Kind.NOTE, book.createKind());
    }
}
