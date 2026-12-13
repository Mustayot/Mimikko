package org.mimikko.launcher.planner;

import static org.junit.Assert.*;

import org.junit.Test;

public class NotebookTest {
    @Test public void rootCategoriesAndNavigationAreSeparateFromEditorChoice() {
        Notebook book = new Notebook(0);
        assertEquals(-200, book.parent());
        assertEquals(Reminder.Kind.NOTE, book.createKind());
        book.enter(Notebook.CHECKLISTS);
        assertEquals(-101, book.parent());
        assertEquals(Reminder.Kind.NOTE, book.createKind());
        assertTrue(book.back());
        book.enter(Notebook.MEMOS);
        assertEquals(-100, book.parent());
        assertTrue(book.back());
        book.enter(Notebook.DIARY);
        assertEquals(-102, book.parent());
        assertTrue(book.back());
        assertFalse(book.back());
    }

    @Test public void expandAndDismissDoNotFlipTheDefault() {
        Notebook book = new Notebook(0);
        book.expandOrClose();
        assertTrue(book.expanded());
        book.expandOrClose();
        assertFalse(book.expanded());
        assertEquals(0, book.choice());
        book.expandOrClose();
        book.selectOther();
        assertFalse(book.expanded());
        assertEquals(1, book.choice());
        Notebook reopened = new Notebook(book.choice());
        assertEquals(Reminder.Kind.TODO, reopened.createKind());
        reopened.expandOrClose();
        reopened.selectOther();
        assertEquals(Reminder.Kind.NOTE, reopened.createKind());
    }

    @Test public void searchStaysSeparateFromTheCurrentFolderAndBackReturnsToIt() {
        Notebook book = new Notebook(0);
        book.enter(Notebook.MEMOS);
        book.expandOrClose();
        book.search();
        assertTrue(book.searching());
        assertFalse(book.expanded());
        assertEquals("", book.query());
        book.submit("   寒假  ");
        assertEquals("寒假", book.query());
        assertTrue(book.back());
        assertFalse(book.searching());
        assertEquals(Notebook.MEMOS, book.parent());
        assertTrue(book.back());
        assertFalse(book.back());
    }

    @Test public void listClickGuardUsesLastAcceptedTimestamp() {
        Notebook book = new Notebook(0);
        assertTrue(book.accept(1000));
        assertFalse(book.accept(1399));
        assertTrue(book.accept(1400));
        assertFalse(book.accept(1400));
        assertTrue(book.accept(1800));
    }
}
