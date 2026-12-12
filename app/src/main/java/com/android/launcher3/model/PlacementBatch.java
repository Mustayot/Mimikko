package com.android.launcher3.model;

import android.content.ContentProviderOperation;
import android.content.Context;
import android.content.OperationApplicationException;
import android.database.sqlite.SQLiteException;
import android.os.RemoteException;
import android.util.Log;

import com.android.launcher3.LauncherAppState;
import com.android.launcher3.LauncherProvider;
import com.android.launcher3.MainThreadExecutor;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Executor;
import java.util.function.Predicate;
import java.util.function.Supplier;

/** Collect synchronous edits on one UI ModelWriter. Encode icons and commit on its worker. */
final class PlacementBatch {
    private final Predicate<ArrayList<ContentProviderOperation>> apply;
    private final Executor worker;
    private List<Change> pending;

    PlacementBatch(Context context, Executor worker) {
        this(worker, operations -> submit(context, operations));
    }

    PlacementBatch(Executor worker, Predicate<ArrayList<ContentProviderOperation>> apply) {
        this.apply = apply;
        this.worker = worker;
    }

    void run(Runnable edit) {
        if (pending != null) {
            edit.run(); // A cell shuffle inside a drop belongs to the outer transaction.
            return;
        }
        List<Change> changes = new ArrayList<>();
        pending = changes;
        try {
            edit.run();
        } finally {
            pending = null;
        }
        if (!changes.isEmpty()) worker.execute(() -> commit(changes));
    }

    boolean active() {
        return pending != null;
    }

    void add(Supplier<ContentProviderOperation> operation, Runnable committed) {
        pending.add(new Change(operation, committed));
    }

    private void commit(List<Change> changes) {
        ArrayList<ContentProviderOperation> operations = new ArrayList<>();
        for (Change change : changes) operations.add(change.operation.get());
        if (apply.test(operations)) {
            for (Change change : changes) change.committed.run();
        }
    }

    private static boolean submit(Context context, ArrayList<ContentProviderOperation> operations) {
        try {
            context.getContentResolver().applyBatch(LauncherProvider.AUTHORITY, operations);
        } catch (OperationApplicationException | RemoteException | SQLiteException failure) {
            Log.w("Workspace", "Placement failed; restoring saved layout");
            new MainThreadExecutor().execute(
                    () -> LauncherAppState.getInstance(context).getModel().forceReload());
            return false;
        }
        return true;
    }

    private static final class Change {
        final Supplier<ContentProviderOperation> operation;
        final Runnable committed;

        Change(Supplier<ContentProviderOperation> operation, Runnable committed) {
            this.operation = operation;
            this.committed = committed;
        }
    }
}
