package org.mimikko.launcher.planner;

import static org.junit.Assert.*;

import org.junit.Test;

public class TodoDocumentTest {
    @Test public void enterInsertsAfterCurrentAndKeepsCompletionOnTheOriginalRow() {
        TodoDocument doc = TodoDocument.empty();
        doc.rows.get(0).content = "first";
        doc.rows.get(0).completed = true;
        doc.insertAfter(0);
        doc.rows.get(1).content = "last";
        assertEquals(1, doc.insertAfter(0));
        assertEquals(3, doc.rows.size());
        assertTrue(doc.rows.get(0).completed);
        assertEquals("", doc.rows.get(1).content);
        assertFalse(doc.rows.get(1).completed);
        assertEquals("last", doc.rows.get(2).content);
        assertEquals("first", doc.displayTitle());
    }

    @Test public void removalFocusesPreviousOrNextAndAlwaysLeavesAnEditor() {
        TodoDocument doc = TodoDocument.empty();
        doc.insertAfter(0);
        doc.rows.get(1).content = "second";
        assertEquals(0, doc.remove(0));
        assertEquals("second", doc.rows.get(0).content);
        doc.insertAfter(0);
        doc.insertAfter(1);
        assertEquals(1, doc.remove(2));
        doc.remove(1);
        assertEquals(0, doc.remove(0));
        assertEquals(1, doc.rows.size());
        assertTrue(doc.blank());
    }

    @Test public void emptyContentIsNotADeleteOrATitleOnlySave() {
        TodoDocument doc = TodoDocument.empty();
        doc.title = "title";
        doc.rows.get(0).content = " \n\t\u3000";
        assertTrue(doc.blank());
        doc.insertAfter(0);
        doc.rows.get(1).content = "正文";
        assertFalse(doc.blank());
        assertEquals("title", doc.displayTitle());
        doc.title = "";
        assertThrows(IllegalArgumentException.class, doc::displayTitle);
    }

    @Test public void plainLegacyBodyIsOneLiteralEntryEvenWhenItLooksLikeJson() {
        String original = " {\"entries\":[]}\n☃ ";
        Reminder row = new Reminder(2, 3, Reminder.Kind.TODO, original, 0, Reminder.State.DONE);
        TodoDocument doc = TodoDocument.legacy(row);
        assertEquals(original, doc.rows.get(0).content);
        assertTrue(doc.rows.get(0).completed);
        TodoDocument copy = doc.copy();
        copy.rows.get(0).requiredRows = 3;
        copy.viewport = 320;
        assertTrue(doc.sameEdits(copy));
        copy.rows.get(0).completed = false;
        assertFalse(doc.sameEdits(copy));
        assertEquals(original, row.text);
        Reminder note = new Reminder(2, 3, Reminder.Kind.NOTE, original, 0, Reminder.State.LOCAL);
        assertThrows(IllegalArgumentException.class, () -> TodoDocument.legacy(note));
    }

    @Test public void rejectOversizeBeforeMutation() {
        TodoDocument doc = TodoDocument.empty();
        for (int i = 1; i < TodoDocument.MAX_ROWS; i++) doc.insertAfter(i - 1);
        assertThrows(IllegalStateException.class, () -> doc.insertAfter(0));
        assertEquals(TodoDocument.MAX_ROWS, doc.rows.size());
    }
    @Test public void resumedBodyEditsKeepTheResolvedTitleUntilAnExplicitRename() {
        TodoDocument draft = TodoDocument.empty();
        draft.rows.get(0).content = "second";
        draft.title = "same";
        TodoDocument saved = draft.committed("same(1)");
        assertTrue(draft.sameEdits(saved));
        assertEquals("same(1)", draft.displayTitle());
        draft.rows.get(0).content = "changed";
        assertFalse(draft.sameEdits(saved));
        assertEquals("second", saved.rows.get(0).content);
        assertEquals("same(1)", draft.displayTitle());
        draft.title = "same";
        assertEquals("same", draft.displayTitle());
        saved = draft.committed("same(3)");
        assertEquals("same(3)", draft.displayTitle());
        assertTrue(draft.sameEdits(saved));
        assertEquals("changed", saved.rows.get(0).content);
    }
}
