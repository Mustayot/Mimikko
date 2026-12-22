package org.mimikko.launcher.planner;

import android.app.Activity;
import android.view.View;
import java.util.function.BooleanSupplier;
import java.util.function.Supplier;

/** Ordinary product uses the native editor. */
final class NotePreviewEntry {
    static void bind(View title, Activity host, Planner planner, FolderIndex.Folder folder,
            Supplier<Reminder> item, NotebookLockIndex.Visit visit, BooleanSupplier liveClean, Runnable accepted) {}
}
