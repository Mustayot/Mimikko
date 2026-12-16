package com.android.launcher3;

import org.junit.Rule;
import org.junit.Test;
import org.junit.rules.TemporaryFolder;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;

import static org.junit.Assert.*;

public final class SettingsThemeTest {
    @Rule public final TemporaryFolder folder = new TemporaryFolder();

    @Test public void draftIsNotAppliedUntilExplicitCommitAndReloadIsExact() throws Exception {
        File root = folder.newFolder();
        SettingsTheme store = new SettingsTheme(root);
        SettingsTheme.Snapshot from = store.read();
        assertFalse(from.custom());
        SettingsTheme.Snapshot selected = SettingsTheme.Snapshot.custom(10, 78, 181, new byte[]{1, 2, 3});
        assertFalse(store.read().custom());
        store.apply(from, selected);
        SettingsTheme.Snapshot saved = new SettingsTheme(root).read();
        assertTrue(saved.custom());
        assertEquals(0xff389ee9, saved.accent());
        assertEquals(129, saved.imageAlpha());
        assertEquals(18, saved.radius());
        assertArrayEquals(new byte[]{1, 2, 3}, saved.photo());
        assertFalse(saved.same(from));
        assertTrue(saved.same(selected));
    }

    @Test public void resetAndStaleEditorsNeverReplaceNewerCommittedTheme() throws Exception {
        File root = folder.newFolder();
        SettingsTheme store = new SettingsTheme(root);
        SettingsTheme.Snapshot original = store.read();
        SettingsTheme.Snapshot selected = SettingsTheme.Snapshot.custom(7, 126, 25, new byte[]{2, 5});
        store.apply(original, selected);
        assertThrows(IOException.class, () -> store.apply(original, SettingsTheme.Snapshot.defaults()));
        assertTrue(store.read().same(selected));
        store.apply(selected, SettingsTheme.Snapshot.defaults());
        assertFalse(new SettingsTheme(root).read().custom());
        assertThrows(IOException.class, () -> store.apply(selected, selected));
    }

    @Test public void draftDataAndPhotoCopiesCannotMutateCommittedSelection() throws Exception {
        byte[] source = new byte[]{15, 42};
        SettingsTheme.Snapshot state = SettingsTheme.Snapshot.custom(0, 0, 0, source);
        source[0] = 1;
        state.photo()[1] = 4;
        assertArrayEquals(new byte[]{15, 42}, state.photo());
        assertEquals(51, state.imageAlpha());
        assertEquals(0, state.radius());
        assertEquals(252, SettingsTheme.Snapshot.custom(16, 201, 250, source).imageAlpha());
    }

    @Test public void rejectsUnsupportedPaletteExcessiveFieldsAndMissingPhoto() {
        assertThrows(IllegalArgumentException.class, () ->
                SettingsTheme.Snapshot.custom(-1, 0, 0, new byte[]{1}));
        assertThrows(IllegalArgumentException.class, () ->
                SettingsTheme.Snapshot.custom(17, 0, 0, new byte[]{1}));
        assertThrows(IllegalArgumentException.class, () ->
                SettingsTheme.Snapshot.custom(0, 202, 0, new byte[]{1}));
        assertThrows(IllegalArgumentException.class, () ->
                SettingsTheme.Snapshot.custom(0, 0, 251, new byte[]{1}));
        assertThrows(IllegalArgumentException.class, () ->
                SettingsTheme.Snapshot.custom(0, 0, 0, new byte[0]));
    }

    @Test public void malformedLocalRecordDoesNotLookLikeSuccessfulApply() throws Exception {
        File root = folder.newFolder();
        SettingsTheme store = new SettingsTheme(root);
        SettingsTheme.Snapshot selected = SettingsTheme.Snapshot.custom(10, 82, 0, new byte[]{11, 12});
        store.apply(store.read(), selected);
        File record = new File(root, "settings-theme.mmt");
        byte[] damaged = Files.readAllBytes(record.toPath());
        damaged[damaged.length - 5] ^= 1;
        Files.write(record.toPath(), damaged);
        assertThrows(IOException.class, store::read);
        assertThrows(IOException.class, () -> store.apply(selected, SettingsTheme.Snapshot.defaults()));
        assertArrayEquals(damaged, Files.readAllBytes(record.toPath()));
    }
}
