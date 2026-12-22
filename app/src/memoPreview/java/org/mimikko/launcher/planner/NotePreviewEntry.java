package org.mimikko.launcher.planner;

import android.app.Activity;
import android.view.View;
import java.util.function.BooleanSupplier;
import java.util.function.Supplier;

/** User-initiated local-debug exercise of the genuine shell. Never switches an existing draft. */
final class NotePreviewEntry {
    static void bind(View title, Activity host, Planner planner, FolderIndex.Folder folder,
            Supplier<Reminder> item, NotebookLockIndex.Visit visit, BooleanSupplier liveClean, Runnable accepted) {
        if (visit != null) return; // Protected lifecycle remains exclusively native pending device proof.
        title.setOnLongClickListener(v -> {
            if (!liveClean.getAsBoolean()) return false;
            final OriginalMemoPreview candidate;
            try {
                candidate = OriginalMemoPreview.create(host,planner,folder,item.get(),visit,
                        () -> title.isAttachedToWindow() && liveClean.getAsBoolean(), accepted);
            } catch (RuntimeException unavailable) {
                android.widget.Toast.makeText(host,com.android.launcher3.R.string.note_failed,
                        android.widget.Toast.LENGTH_SHORT).show();
                return true;
            }
            View.OnAttachStateChangeListener retirement = new View.OnAttachStateChangeListener() {
                @Override public void onViewAttachedToWindow(View view) {}
                @Override public void onViewDetachedFromWindow(View view) { candidate.dismiss(); }
            };
            title.addOnAttachStateChangeListener(retirement);
            if (!candidate.show(() -> title.removeOnAttachStateChangeListener(retirement))) {
                android.widget.Toast.makeText(host,com.android.launcher3.R.string.note_failed,
                        android.widget.Toast.LENGTH_SHORT).show();
            }
            return true;
        });
    }
}
