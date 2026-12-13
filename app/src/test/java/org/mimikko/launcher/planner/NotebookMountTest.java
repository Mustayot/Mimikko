package org.mimikko.launcher.planner;

import static org.junit.Assert.*;

import org.junit.Test;

public class NotebookMountTest {
    @Test public void rejectAnUnsecuredWindowOrAViewInAnotherRoot() {
        NotebookMount mount = new NotebookMount();
        String root = new String("same label");
        assertFalse(mount.valid(true, root, root));
        assertFalse(mount.bind(false, root, root));
        assertFalse(mount.bind(true, root, root));
        assertFalse(new NotebookMount().bind(true, root, new String(root)));
        assertFalse(new NotebookMount().bind(true, null, null));
        assertTrue(mount.close());
        assertFalse(mount.bind(true, root, root));
        assertFalse(mount.close());
    }

    @Test public void recheckSecurityAndIdentityAndAllowOnlyOneTerminalClose() {
        NotebookMount mount = new NotebookMount();
        Object root = new Object();
        assertTrue(mount.bind(true, root, root));
        assertFalse(mount.bind(true, root, root));
        assertTrue(mount.valid(true, root, root));
        assertFalse(mount.valid(false, root, root));
        assertFalse(mount.valid(true, new Object(), root));
        Object replaced = new Object();
        assertFalse(mount.valid(true, replaced, replaced));
        assertTrue(mount.close());
        assertFalse(mount.valid(true, root, root));
        assertFalse(mount.close());
        assertFalse(mount.bind(true, root, root));
    }
}
