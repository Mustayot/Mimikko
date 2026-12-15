package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.net.Uri;
import android.os.CancellationSignal;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.Consumer;

/** Owner of a Notes-only export or import preview in the existing private Planner activity. */
final class NotebookBackupFlow {
    private static final AtomicInteger NEXT = new AtomicInteger(0x5100);
    private static final ThreadPoolExecutor IO = pool(1);
    private static final ThreadPoolExecutor ABORT = pool(1);

    private static ThreadPoolExecutor pool(int threads) {
        ThreadPoolExecutor pool = new ThreadPoolExecutor(threads, threads, 20, TimeUnit.SECONDS,
                new ArrayBlockingQueue<>(2));
        pool.allowCoreThreadTimeOut(true);
        return pool;
    }

    private static final class Work {
        final CancellationSignal cancel = new CancellationSignal();
        volatile boolean retired;
    }

    private interface Action<T> { T run(CancellationSignal cancel) throws Exception; }

    private final Activity activity;
    private final Planner planner;
    private final TextView status;
    private final Button save, load;
    private AlertDialog dialog;
    private Work work;
    private byte[] export;
    private int pending;
    private boolean closed;

    NotebookBackupFlow(Activity activity, LinearLayout view, Planner planner, boolean interrupted) {
        this.activity = activity;
        this.planner = planner;
        activity.setTitle(R.string.notes_backup_title);
        TextView heading = new TextView(activity);
        heading.setText(R.string.notes_backup_title);
        heading.setTextSize(20);
        view.addView(heading);
        TextView explanation = new TextView(activity);
        explanation.setText(R.string.notes_backup_scope);
        view.addView(explanation);
        save = button(view, R.string.notes_backup_save, this::prepareExport);
        load = button(view, R.string.notes_backup_load, () -> openDocument(false));
        button(view, R.string.book_title, () -> {
            if (ready()) PlannerActivity.openNotebook(activity);
        });
        status = new TextView(activity);
        status.setAccessibilityLiveRegion(TextView.ACCESSIBILITY_LIVE_REGION_POLITE);
        view.addView(status);
        if (interrupted) status.setText(R.string.notes_backup_interrupted);
    }

    private Button button(LinearLayout parent, int text, Runnable click) {
        Button view = new Button(activity);
        view.setAllCaps(false);
        view.setText(text);
        view.setOnClickListener(widget -> click.run());
        parent.addView(view);
        return view;
    }

    private boolean ready() {
        return owns() && work == null && dialog == null && pending == 0;
    }

    private boolean owns() {
        return !closed && !activity.isFinishing() && !activity.isDestroyed();
    }

    boolean inProgress() { return !ready(); }

    private void controls() {
        boolean enabled = ready();
        save.setEnabled(enabled);
        load.setEnabled(enabled);
    }

    private void prepareExport() {
        if (!ready()) return;
        perform(cancel -> {
            NotebookArchive archive = planner.notesBackupSnapshot();
            return new Export(archive.encode(), archive);
        }, snapshot -> {
            confirm(R.string.notes_backup_save,
                    counts(snapshot.archive) + "\n\n" + activity.getString(R.string.notes_backup_unencrypted),
                    R.string.notes_backup_choose, () -> {
                        export = snapshot.bytes;
                        openDocument(true);
                    });
        }, R.string.notes_backup_bad);
    }

    private static final class Export {
        final byte[] bytes;
        final NotebookArchive archive;

        Export(byte[] bytes, NotebookArchive archive) {
            this.bytes = bytes;
            this.archive = archive;
        }
    }

    private String counts(NotebookArchive archive) {
        return activity.getString(R.string.notes_backup_counts, archive.folders, archive.memos, archive.checklists);
    }

    private void openDocument(boolean writing) {
        if (!ready() || (writing && export == null)) return;
        int code = NEXT.getAndIncrement();
        if (code < 0x5100 || code >= 0x6100) {
            export = null;
            status.setText(R.string.tool_unavailable);
            return;
        }
        pending = code;
        controls();
        try {
            Intent intent = new Intent(writing ? Intent.ACTION_CREATE_DOCUMENT : Intent.ACTION_OPEN_DOCUMENT)
                    .addCategory(Intent.CATEGORY_OPENABLE).putExtra(Intent.EXTRA_LOCAL_ONLY, true)
                    .setType(writing ? "application/octet-stream" : "*/*")
                    .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            if (writing) {
                String timestamp = new SimpleDateFormat("yyyy-MM-dd HH.mm.ss", Locale.ROOT).format(new Date());
                intent.addFlags(Intent.FLAG_GRANT_WRITE_URI_PERMISSION);
                intent.putExtra(Intent.EXTRA_TITLE, "Notes " + timestamp + ".mnb");
            }
            activity.startActivityForResult(intent, code);
        } catch (RuntimeException unavailable) {
            pending = 0;
            export = null;
            status.setText(R.string.tool_unavailable);
            controls();
        }
    }

    void result(int request, int result, Intent receipt) {
        if (!owns() || pending == 0 || request != pending) return;
        pending = 0;
        byte[] bytes = export;
        export = null;
        controls();
        if (result != Activity.RESULT_OK) return;
        boolean writing = bytes != null;
        Uri uri;
        try {
            uri = NotebookBackupDocuments.selected(receipt, writing, activity.getPackageName());
        } catch (RuntimeException invalid) {
            uri = null;
        }
        if (uri == null) {
            status.setText(R.string.notes_backup_bad);
            return;
        }
        final Uri selected = uri;
        if (writing) {
            perform(cancel -> {
                NotebookBackupDocuments.create(activity.getContentResolver(), selected, bytes, cancel);
                return null;
            }, ignored -> status.setText(R.string.notes_backup_saved), R.string.notes_backup_write_failed);
        } else {
            final String folder = activity.getString(R.string.notes_backup_folder);
            perform(cancel -> {
                NotebookArchive archive = NotebookBackupDocuments.read(activity.getContentResolver(), selected, cancel);
                cancel.throwIfCanceled();
                return planner.notesBackupPreview(archive, folder);
            }, this::showPreview, R.string.notes_backup_bad);
        }
    }

    private void showPreview(NotebookBackupStore.Offer offer) {
        StringBuilder message = new StringBuilder(counts(offer.archive)).append("\n\n")
                .append(activity.getString(R.string.notes_backup_copy_only));
        if (offer.memoFolder != null) message.append("\n")
                .append(activity.getString(R.string.notes_backup_memo_target, offer.memoFolder));
        if (offer.checklistFolder != null) message.append("\n")
                .append(activity.getString(R.string.notes_backup_todo_target, offer.checklistFolder));
        confirm(R.string.notes_backup_preview, message.toString(), R.string.notes_backup_restore, () ->
                perform(cancel -> {
                    cancel.throwIfCanceled();
                    planner.restoreNotesCopies(offer);
                    return null;
                }, ignored -> status.setText(R.string.notes_backup_restored), R.string.notes_backup_restore_failed));
    }

    private void confirm(int title, String message, int positive, Runnable action) {
        if (!ready()) return;
        AlertDialog choice = new AlertDialog.Builder(activity).setTitle(title).setMessage(message)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(positive, null).create();
        dialog = choice;
        controls();
        try {
            choice.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
            choice.setOnDismissListener(closedDialog -> {
                if (dialog == closedDialog) {
                    dialog = null;
                    controls();
                }
            });
            choice.show();
            choice.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> {
                if (!owns() || dialog != choice || !choice.isShowing()) return;
                dialog = null;
                choice.dismiss();
                controls();
                action.run();
            });
        } catch (RuntimeException unavailable) {
            dialog = null;
            choice.dismiss();
            status.setText(R.string.tool_unavailable);
            controls();
        }
    }

    private <T> void perform(Action<T> operation, Consumer<T> success, int failure) {
        if (!ready()) return;
        Work ticket = new Work();
        work = ticket;
        status.setText(R.string.notes_backup_busy);
        controls();
        try {
            IO.execute(() -> {
                T value = null;
                boolean completed = false;
                try {
                    if (ticket.retired) return;
                    ticket.cancel.throwIfCanceled();
                    value = operation.run(ticket.cancel);
                    completed = true;
                } catch (Exception invalid) {
                    // Never log backup text, titles, provider URIs or raw exceptions.
                }
                T result = value;
                boolean done = completed;
                activity.runOnUiThread(() -> {
                    if (!owns() || work != ticket) return;
                    work = null;
                    controls();
                    if (done) status.setText(null);
                    else status.setText(failure);
                    if (done) success.accept(result);
                });
            });
        } catch (RejectedExecutionException busy) {
            work = null;
            status.setText(R.string.notes_backup_busy);
            controls();
        }
    }

    void close() {
        closed = true;
        pending = 0;
        export = null;
        if (dialog != null) dialog.dismiss();
        Work retired = work;
        work = null;
        if (retired != null) {
            retired.retired = true;
            try {
                ABORT.execute(retired.cancel::cancel);
            } catch (RejectedExecutionException busy) {
                // Provider-side cancellation can be delayed; retired owners cannot publish results.
            }
        }
    }
}
