package org.mimikko.launcher.planner;

import static org.junit.Assert.*;

import java.util.Arrays;
import java.util.Collections;
import java.util.List;

import org.junit.Test;

public class FolderIndexTest {
    private static FolderIndex.Folder folder(int id, int parent) {
        return new FolderIndex.Folder(id, parent, 1, "Folder " + id);
    }

    @Test public void resolveOnlyWritableRootsWithoutCrossCategoryOrSelfMoves() {
        FolderIndex index = new FolderIndex(Arrays.asList(folder(1, Notebook.MEMOS), folder(2, 1),
                folder(3, 2), folder(4, Notebook.CHECKLISTS), folder(5, Notebook.MEMOS)));
        assertEquals(Notebook.MEMOS, index.root(3));
        assertEquals(Notebook.CHECKLISTS, index.root(4));
        assertFalse(index.canMove(1, 1));
        assertFalse(index.canMove(1, 3));
        assertFalse(index.canMove(1, 4));
        assertFalse(index.canMove(1, Notebook.MEMOS));
        assertTrue(index.canMove(1, 5));
        assertTrue(index.canMove(3, Notebook.MEMOS));
        assertThrows(IllegalArgumentException.class, () -> index.root(Notebook.DIARY));
        assertThrows(IllegalArgumentException.class, () -> index.root(Notebook.ROOT));
        assertThrows(IllegalArgumentException.class, () -> index.get(Notebook.MEMOS));
        assertThrows(IllegalArgumentException.class, () -> index.get(17));
    }

    @Test public void invalidFolderGraphsFailClosed() {
        assertThrows(IllegalArgumentException.class, () -> new FolderIndex(Arrays.asList(folder(1, 2), folder(2, 1))));
        assertThrows(IllegalArgumentException.class, () -> new FolderIndex(Collections.singletonList(folder(1, 99))));
        assertThrows(IllegalArgumentException.class,
                () -> new FolderIndex(Collections.singletonList(folder(-100, -101))));
        assertThrows(IllegalArgumentException.class,
                () -> new FolderIndex(Arrays.asList(folder(3, Notebook.MEMOS), folder(3, Notebook.CHECKLISTS))));
    }

    @Test public void chooseAnEditorIndependentlyOfTheFolder() {
        FolderIndex index = new FolderIndex(Arrays.asList(folder(1, Notebook.MEMOS), folder(2, Notebook.CHECKLISTS)));
        assertEquals(1, index.forEditor(1, Reminder.Kind.NOTE));
        assertEquals(2, index.forEditor(2, Reminder.Kind.TODO));
        assertEquals(Notebook.CHECKLISTS, index.forEditor(1, Reminder.Kind.TODO));
        assertEquals(Notebook.MEMOS, index.forEditor(2, Reminder.Kind.NOTE));
        assertEquals(Notebook.MEMOS, index.forEditor(Notebook.ROOT, Reminder.Kind.NOTE));
        assertEquals(Notebook.CHECKLISTS, index.forEditor(Notebook.DIARY, Reminder.Kind.TODO));
        assertThrows(IllegalArgumentException.class, () -> index.forEditor(1, Reminder.Kind.EVENT));
    }

    @Test public void conflictsUseLiteralNamesAndNeverOverwriteAnExistingSuffix() {
        List<String> existing = Arrays.asList("a", "abc", "a(3)", "a(9)", "a(10)", "100%", "x_y", "b(word)");
        assertEquals("a(11)", FolderIndex.unique("a", existing));
        assertEquals("abc(1)", FolderIndex.unique("abc", existing));
        assertEquals("b(1)", FolderIndex.unique("b", existing));
        assertEquals("100%(1)", FolderIndex.unique("100%", existing));
        assertEquals("x_y(1)", FolderIndex.unique("x_y", existing));
        assertEquals("x%y", FolderIndex.unique("x%y", existing));
        assertEquals("A", FolderIndex.unique("A", existing));
        assertEquals("new", FolderIndex.unique("new", existing));
        assertThrows(IllegalArgumentException.class, () -> FolderIndex.unique("  ", existing));
        assertThrows(IllegalArgumentException.class, () -> FolderIndex.unique("unsafe\u0000tail", existing));
        String full = String.join("", Collections.nCopies(1024, "A"));
        assertThrows(IllegalArgumentException.class, () -> FolderIndex.unique(full, Collections.singletonList(full)));
    }
    @Test public void searchFolderBackRestoresSubmittedQueryThenOriginalLocation() {
        FolderIndex index = new FolderIndex(Arrays.asList(folder(1, Notebook.MEMOS), folder(2, 1),
                folder(3, Notebook.CHECKLISTS)));
        Notebook list = new Notebook(0);
        list.enter(Notebook.CHECKLISTS);
        list.open(index.get(3));
        list.search();
        list.submit("  Folder  ");
        list.open(index.get(1));
        assertTrue(list.searching());
        assertFalse(list.results());
        assertNull(list.query());
        list.open(index.get(2));
        assertTrue(list.back(index));
        assertEquals(1, list.parent());
        assertTrue(list.back(index));
        assertTrue(list.results());
        assertEquals("Folder", list.query());
        assertTrue(list.back(index));
        assertEquals(3, list.parent());
        assertFalse(list.searching());
        assertTrue(list.back(index));
        assertEquals(Notebook.CHECKLISTS, list.parent());
    }

    @Test public void moveStaysInCategoryAndOnlyHidesTheTypedSource() {
        FolderIndex index = new FolderIndex(Arrays.asList(folder(1, Notebook.MEMOS), folder(2, 1),
                folder(3, Notebook.CHECKLISTS), folder(4, Notebook.MEMOS)));
        FolderMove source = new FolderMove(index, Notebook.MEMOS, index.get(1), null);
        assertFalse(source.destination(Notebook.MEMOS));
        assertFalse(source.destination(1));
        assertFalse(source.destination(2));
        assertFalse(source.destination(3));
        assertTrue(source.destination(4));
        Reminder file = new Reminder(1, 1, Reminder.Kind.NOTE, "title", 0, Reminder.State.LOCAL);
        FolderMove move = new FolderMove(index, 1, null, file);
        assertTrue(move.destination(Notebook.MEMOS));
        assertTrue(move.destination(2));
        assertFalse(move.destination(3));
        assertFalse(move.destination(1));
        assertThrows(IllegalArgumentException.class, () -> new FolderMove(index, 1, index.get(1), file));
        assertThrows(IllegalArgumentException.class, () -> new FolderMove(index, 1, null, null));
    }
    @Test public void removedLocationReturnsToSafetyWithoutDroppingTheSubmittedSearch() {
        FolderIndex opened = new FolderIndex(Arrays.asList(folder(1, Notebook.MEMOS), folder(2, 1)));
        FolderIndex now = new FolderIndex(Collections.singletonList(folder(1, Notebook.MEMOS)));
        Notebook list = new Notebook(0);
        list.enter(Notebook.MEMOS);
        list.open(opened.get(1));
        list.open(opened.get(2));
        assertTrue(list.reconcile(now));
        assertEquals(Notebook.ROOT, list.parent());
        list.search();
        list.submit("folder");
        list.open(opened.get(2));
        assertTrue(list.reconcile(now));
        assertEquals("folder", list.query());
        assertEquals(Notebook.ROOT, list.parent());
        assertFalse(now.current(opened.get(2)));
        assertFalse(now.unchangedPath(opened, 2));
    }

    @Test public void deletionScopeIncludesNestedUserFoldersButNotPresetsOrSiblings() {
        FolderIndex index = new FolderIndex(Arrays.asList(folder(1, Notebook.MEMOS), folder(2, 1),
                folder(3, 2), folder(4, Notebook.MEMOS), folder(5, Notebook.CHECKLISTS)));
        assertEquals(Arrays.asList(index.get(1), index.get(2), index.get(3)), index.subtree(1));
        assertEquals(Collections.singletonList(index.get(4)), index.subtree(4));
        for (int unavailable : new int[]{Notebook.ROOT, Notebook.MEMOS, Notebook.CHECKLISTS, Notebook.DIARY, 99}) {
            assertThrows(IllegalArgumentException.class, () -> index.subtree(unavailable));
        }
    }

    @Test public void deletionScopeRejectsChangedMembershipEvenAtTheSameSize() {
        FolderIndex opened = new FolderIndex(Arrays.asList(folder(1, Notebook.MEMOS), folder(2, 1),
                folder(3, 2), folder(4, Notebook.MEMOS)));
        FolderIndex outsideRenamed = new FolderIndex(Arrays.asList(folder(1, Notebook.MEMOS), folder(2, 1),
                folder(3, 2), new FolderIndex.Folder(4, Notebook.MEMOS, 2, "Outside edit")));
        FolderIndex childReplaced = new FolderIndex(Arrays.asList(folder(1, Notebook.MEMOS), folder(2, 1),
                folder(3, Notebook.MEMOS), folder(4, 2)));
        FolderIndex childRenamed = new FolderIndex(Arrays.asList(folder(1, Notebook.MEMOS), folder(2, 1),
                new FolderIndex.Folder(3, 2, 2, "Changed"), folder(4, Notebook.MEMOS)));
        assertTrue(outsideRenamed.unchangedSubtree(opened, 1));
        assertFalse(childReplaced.unchangedSubtree(opened, 1));
        assertFalse(childRenamed.unchangedSubtree(opened, 1));
    }

    @Test public void movingOrRenamingAnAncestorInvalidatesAnOldConfirmation() {
        FolderIndex opened = new FolderIndex(Arrays.asList(folder(1, Notebook.MEMOS), folder(2, 1)));
        FolderIndex changed = new FolderIndex(Arrays.asList(
                new FolderIndex.Folder(1, Notebook.MEMOS, 2, "Renamed"), folder(2, 1)));
        assertTrue(changed.current(opened.get(2)));
        assertFalse(changed.unchangedPath(opened, 2));
        assertTrue(changed.unchangedPath(changed, 2));
        assertFalse(opened.current(new FolderIndex.Folder(2, Notebook.CHECKLISTS, 1, "Folder 2")));
    }
    @Test public void aMovedChildCannotLeadBackOutsideTheSearchResult() {
        FolderIndex opened = new FolderIndex(Arrays.asList(folder(1, Notebook.MEMOS), folder(2, 1)));
        FolderIndex now = new FolderIndex(Arrays.asList(folder(1, Notebook.MEMOS), folder(2, Notebook.MEMOS)));
        Notebook book = new Notebook(0);
        book.search();
        book.submit("folder");
        book.open(opened.get(1));
        book.open(opened.get(2));
        assertTrue(book.reconcile(now));
        assertTrue(book.results());
        assertEquals("folder", book.query());
        assertTrue(book.back(now));
        assertEquals(Notebook.ROOT, book.parent());
    }
}
