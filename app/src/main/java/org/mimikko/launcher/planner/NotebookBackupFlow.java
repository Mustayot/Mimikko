package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.CancellationSignal;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

import java.io.File;
import java.io.IOException;
import java.text.DateFormat;
import java.util.Arrays;
import java.util.Date;
import java.util.List;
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

        synchronized void retire() { retired = true; }

        synchronized void check() throws IOException {
            if (retired) throw new IOException("Notes backup owner retired");
            cancel.throwIfCanceled();
        }

        synchronized void publish(NotebookBackupFiles.Publish mutation) throws IOException {
            check();
            mutation.run();
        }
    }

    private interface Action<T> { T run(CancellationSignal cancel) throws Exception; }
    private interface OwnedAction<T> { T run(Work ticket) throws Exception; }

    private final Activity activity;
    private final Planner planner;
    private final TextView status;
    private final LinearLayout saved;
    private final NotebookBackupFiles files;
    private final Button save, load;
    private AlertDialog dialog;
    private Work work;
    private int pending;
    private Planner.NotesExport outputOffer;
    private boolean closed;

    NotebookBackupFlow(Activity activity, LinearLayout view, Planner planner, boolean interrupted) {
        this.activity = activity;
        this.planner = planner;
        files = new NotebookBackupFiles(activity.getNoBackupFilesDir());
        activity.setTitle(R.string.notes_backup_title);
        TextView heading = new TextView(activity);
        heading.setText(R.string.notes_backup_title);
        heading.setTextSize(20);
        view.addView(heading);
        TextView explanation = new TextView(activity);
        explanation.setText(R.string.notes_backup_scope);
        view.addView(explanation);
        save = button(view, R.string.notes_backup_save, this::prepareExport);
        load = button(view, R.string.notes_backup_load, this::openDocument);
        button(view, R.string.book_title, () -> {
            if (ready()) PlannerActivity.openNotebook(activity);
        });
        status = new TextView(activity);
        status.setAccessibilityLiveRegion(TextView.ACCESSIBILITY_LIVE_REGION_POLITE);
        view.addView(status);
        saved = new LinearLayout(activity);
        saved.setOrientation(LinearLayout.VERTICAL);
        view.addView(saved);
        refresh(interrupted ? R.string.notes_backup_interrupted : 0);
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
        perform(cancel -> planner.notesBackupSnapshot(), offer ->
                confirm(R.string.notes_backup_save,
                        counts(offer.archive) + "\n\n" + activity.getString(R.string.notes_backup_unencrypted),
                        R.string.notes_backup_save_here, () ->
                                performOwned(ticket -> planner.commitNotesBackup(offer, files, ticket::publish),
                                        savedCopy -> refresh(R.string.notes_backup_saved),
                                        R.string.notes_backup_write_failed),
                        () -> openOutputDocument(offer)),
                R.string.notes_backup_bad);
    }

    private void refresh(int notification) {
        perform(cancel -> files.list(), records -> {
            renderCopies(records);
            if (notification != 0) status.setText(notification);
        }, R.string.notes_backup_list_failed);
    }

    private void renderCopies(List<NotebookBackupFiles.Saved> records) {
        saved.removeAllViews();
        TextView heading = new TextView(activity);
        heading.setText(records.isEmpty() ? R.string.notes_backup_empty : R.string.notes_backup_device);
        if (Build.VERSION.SDK_INT >= 28) heading.setAccessibilityHeading(true);
        saved.addView(heading);
        for (NotebookBackupFiles.Saved record : records) {
            String date = DateFormat.getDateTimeInstance().format(new Date(record.created));
            String label = activity.getString(R.string.notes_backup_device_copy, date, record.id.substring(5));
            TextView name = new TextView(activity);
            name.setText(label);
            saved.addView(name);
            button(saved, R.string.notes_backup_review_saved, () -> openSaved(record));
            button(saved, R.string.notes_backup_share, () -> share(record));
            button(saved, R.string.notes_backup_delete, () -> delete(record, label));
        }
    }

    private void openSaved(NotebookBackupFiles.Saved record) {
        if (!ready()) return;
        final String folder = activity.getString(R.string.notes_backup_folder);
        perform(cancel -> {
            NotebookArchive archive = files.read(record);
            cancel.throwIfCanceled();
            return planner.notesBackupPreview(archive, folder);
        }, this::showPreview, R.string.notes_backup_bad);
    }

    private void share(NotebookBackupFiles.Saved record) {
        if (!ready() || !activity.hasWindowFocus()) return;
        perform(cancel -> files.stage(record, activity.getCacheDir(), System.currentTimeMillis()), this::handoff,
                R.string.notes_backup_share_failed);
    }

    private void handoff(File copy) {
        if (!activity.hasWindowFocus()) {
            status.setText(R.string.notes_backup_share_failed);
            return;
        }
        try {
            activity.startActivity(NotebookBackupHandoff.chooser(activity, copy));
        } catch (Exception unavailable) {
            status.setText(R.string.notes_backup_share_failed);
        }
    }

    private void delete(NotebookBackupFiles.Saved record, String label) {
        confirm(R.string.notes_backup_delete, activity.getString(R.string.notes_backup_delete_confirm, label),
                R.string.notes_backup_delete, () -> perform(cancel -> {
                    cancel.throwIfCanceled();
                    files.delete(record);
                    return null;
                }, removed -> refresh(R.string.notes_backup_deleted), R.string.notes_backup_list_failed));
    }

    private String counts(NotebookArchive archive) {
        return activity.getString(R.string.notes_backup_counts, archive.folders, archive.memos, archive.checklists);
    }

    private void openDocument() {
        if (!ready()) return;
        int code = NEXT.getAndIncrement();
        if (code < 0x5100 || code >= 0x6100) {
            status.setText(R.string.tool_unavailable);
            return;
        }
        pending = code;
        controls();
        try {
            Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE)
                    .putExtra(Intent.EXTRA_LOCAL_ONLY, true).setType("*/*")
                    .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            activity.startActivityForResult(intent, code);
        } catch (RuntimeException unavailable) {
            pending = 0;
            status.setText(R.string.tool_unavailable);
            controls();
        }
    }

    private void openOutputDocument(Planner.NotesExport offer) {
        if (!ready()) return;
        int code = NEXT.getAndIncrement();
        if (code < 0x5100 || code >= 0x6100) {
            status.setText(R.string.tool_unavailable);
            return;
        }
        try {
            Intent request = NotebookBackupOutput.picker(activity);
            if (request == null) {
                status.setText(R.string.tool_unavailable);
                return;
            }
            pending = code;
            outputOffer = offer;
            controls();
            activity.startActivityForResult(request, code);
        } catch (RuntimeException unavailable) {
            pending = 0;
            outputOffer = null;
            status.setText(R.string.tool_unavailable);
            controls();
        }
    }

    boolean outputResult(int request, int result, Intent receipt) {
        if (outputOffer == null || pending != request) return false;
        Planner.NotesExport offer = outputOffer;
        outputOffer = null;
        pending = 0;
        if (!owns()) return true;
        controls();
        if (result != Activity.RESULT_OK) return true;
        final Uri destination;
        try {
            destination = NotebookBackupOutput.selected(activity, receipt);
        } catch (RuntimeException invalid) {
            status.setText(R.string.notes_backup_output_invalid);
            return true;
        }
        if (destination == null) {
            status.setText(R.string.notes_backup_output_invalid);
            return true;
        }
        performOwned(ticket -> {
            planner.admitNotesDocument(offer, ticket::check);
            byte[] bytes = offer.archive.encode();
            try {
                NotebookBackupOutput.write(activity.getContentResolver(), destination, bytes, ticket.cancel,
                        () -> planner.admitNotesDocument(offer, ticket::check));
            } finally {
                Arrays.fill(bytes, (byte) 0);
            }
            return null;
        }, savedFile -> status.setText(R.string.notes_backup_output_saved),
                R.string.notes_backup_output_failed);
        return true;
    }

    void result(int request, int result, Intent receipt) {
        if (!owns() || pending == 0 || request != pending) return;
        pending = 0;
        controls();
        if (result != Activity.RESULT_OK) return;
        Uri uri;
        try {
            uri = NotebookBackupDocuments.selected(receipt, activity.getPackageName());
        } catch (RuntimeException invalid) {
            uri = null;
        }
        if (uri == null) {
            status.setText(R.string.notes_backup_bad);
            return;
        }
        final Uri selected = uri;
        final String folder = activity.getString(R.string.notes_backup_folder);
        perform(cancel -> {
            NotebookArchive archive = NotebookBackupDocuments.read(activity.getContentResolver(), selected, cancel);
            cancel.throwIfCanceled();
            return planner.notesBackupPreview(archive, folder);
        }, this::showPreview, R.string.notes_backup_bad);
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
        confirm(title, message, positive, action, null);
    }

    private void confirm(int title, String message, int positive, Runnable action, Runnable document) {
        if (!ready()) return;
        AlertDialog.Builder builder = new AlertDialog.Builder(activity).setTitle(title).setMessage(message)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(positive, null);
        if (document != null) builder.setNeutralButton(R.string.notes_backup_save_file, null);
        AlertDialog choice = builder.create();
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
            choice.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v ->
                    choose(choice, action, document != null));
            if (document != null) {
                choice.getButton(AlertDialog.BUTTON_NEUTRAL).setOnClickListener(v ->
                        choose(choice, document, true));
                // Retire inline. A posted action must not win after Cancel but before dismissal.
                choice.getButton(AlertDialog.BUTTON_NEGATIVE).setOnClickListener(v ->
                        choose(choice, null, true));
            }
        } catch (RuntimeException unavailable) {
            dialog = null;
            choice.dismiss();
            status.setText(R.string.tool_unavailable);
            controls();
        }
    }

    private void choose(AlertDialog choice, Runnable action, boolean requireFocus) {
        if (!owns() || dialog != choice || !choice.isShowing()) return;
        if (requireFocus) {
            if (choice.getWindow() == null) return;
            android.view.View decor = choice.getWindow().getDecorView();
            if (!decor.isAttachedToWindow() || !decor.hasWindowFocus()) return;
        }
        dialog = null;
        choice.dismiss();
        controls();
        if (action != null) action.run();
    }

    private <T> void perform(Action<T> operation, Consumer<T> success, int failure) {
        performOwned(ticket -> operation.run(ticket.cancel), success, failure);
    }

    private <T> void performOwned(OwnedAction<T> operation, Consumer<T> success, int failure) {
        if (!ready()) return;
        Work ticket = new Work();
        work = ticket;
        status.setText(R.string.notes_backup_busy);
        controls();
        try {
            IO.execute(() -> {
                T value = null;
                boolean completed = false;
                int error = failure;
                try {
                    if (ticket.retired) return;
                    ticket.cancel.throwIfCanceled();
                    value = operation.run(ticket);
                    completed = true;
                } catch (Planner.NotesExportBlocked blocked) {
                    error = R.string.notes_backup_lock_changed;
                } catch (Exception invalid) {
                    // Never log backup text, titles, provider URIs or raw exceptions.
                }
                T result = value;
                boolean done = completed;
                int message = error;
                activity.runOnUiThread(() -> {
                    if (!owns() || work != ticket) return;
                    work = null;
                    controls();
                    if (done) status.setText(null);
                    else status.setText(message);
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
        outputOffer = null;
        if (dialog != null) dialog.dismiss();
        Work retired = work;
        work = null;
        if (retired != null) {
            retired.retire();
            try {
                ABORT.execute(retired.cancel::cancel);
            } catch (RejectedExecutionException busy) {
                // Provider-side cancellation can be delayed; retired owners cannot publish results.
            }
        }
    }
}
