package org.mimikko.launcher.planner;

/** One captured long-press. File and folder IDs are separate domains, even when numerically equal. */
final class FolderMove {
    final FolderIndex opened;
    final int origin;
    final FolderIndex.Folder folder;
    final Reminder file;

    FolderMove(FolderIndex opened, int origin, FolderIndex.Folder folder, Reminder file) {
        if ((folder == null) == (file == null)) throw new IllegalArgumentException();
        if (folder != null && (folder.parent != origin || !opened.current(folder))) {
            throw new IllegalArgumentException();
        }
        if (file != null && FolderIndex.rootOf(file.kind) != opened.root(origin)) {
            throw new IllegalArgumentException();
        }
        this.opened = opened;
        this.origin = origin;
        this.folder = folder;
        this.file = file;
    }

    boolean destination(int parent) {
        if (origin == parent || opened.root(parent) != opened.root(origin)) return false;
        return folder == null || opened.canMove(folder.id, parent);
    }
}
