package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;

import com.android.launcher3.R;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.Set;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Shared private editors and menus. No journal payload crosses the launcher boundary. */
final class NotebookActions {
    final Activity activity;
    final Planner planner;
    private final Runnable refresh;
    private final Runnable requestClose;
    private final Consumer<Runnable> guarded;
    private final Consumer<Reminder> editTimed;
    private final Set<AlertDialog> dialogs = new HashSet<>();
    private NoteEditor note;
    private TodoEditor todo;
    private NotebookLockIndex.Visit noteVisit, todoVisit;
    private boolean closed;
    private boolean notebookQuestionsResumed;
    private AlertDialog notebookQuestion;

    NotebookActions(Activity activity, Planner planner, Runnable refresh, Runnable requestClose,
            Consumer<Runnable> guarded, Consumer<Reminder> editTimed) {
        this.activity = activity;
        this.planner = planner;
        this.refresh = refresh;
        this.requestClose = requestClose;
        this.guarded = guarded;
        this.editTimed = editTimed;
    }

    void guard(Runnable action) {
        if (!closed) guarded.accept(action);
    }

    void closeNotebook() {
        guard(requestClose);
    }

    void options(Reminder item) {
        AlertDialog.Builder actions = new AlertDialog.Builder(activity).setMessage(item.text);
        privateDialog(actions.setPositiveButton(R.string.plan_edit, (d, i) -> guard(() -> {
                    if (Reminder.timed(item.kind)) editTimed.accept(item);
                    else edit(item.kind, item, null);
                }))
                .setNeutralButton(R.string.plan_done, (d, i) -> guard(() -> {
                    planner.save(item, item.kind, item.text, item.due, true);
                    refresh.run();
                }))
                .setNegativeButton(R.string.plan_delete,
                        (d, i) -> guard(() -> confirmDelete(item, false, () -> true))).create());
    }

    void confirmRosterDelete(Reminder item) {
        if (Reminder.timed(item.kind)) confirmDelete(item, true, () -> true);
    }

    void confirmFileDelete(Reminder item, BooleanSupplier current) {
        if (Reminder.timed(item.kind)) return;
        confirmNotebookDelete(new AlertDialog.Builder(activity).setTitle(item.text)
                .setMessage(R.string.plan_confirm), current, () -> {
                    planner.delete(item);
                    refresh.run();
                });
    }

    void confirmNotebookDelete(AlertDialog.Builder builder, BooleanSupplier current, Runnable delete) {
        if (!canShowNotebookQuestion() || !current.getAsBoolean()) return;
        AlertDialog confirmation = builder.setPositiveButton(R.string.plan_delete, null)
                .setNegativeButton(android.R.string.cancel, null).create();
        showNotebookQuestion(confirmation);
        if (notebookQuestion != confirmation || !confirmation.isShowing()) return;
        View cancel = confirmation.getButton(AlertDialog.BUTTON_NEGATIVE);
        cancel.setOnClickListener(view -> {
            // The framework's stock Cancel posts dismissal behind already queued clicks.
            if (view == cancel) takeNotebookQuestion(confirmation, cancel);
        });
        View positive = confirmation.getButton(AlertDialog.BUTTON_POSITIVE);
        positive.setOnClickListener(view -> guard(() -> {
            if (view == positive && takeNotebookQuestion(confirmation, positive)
                    && current.getAsBoolean()) delete.run();
        }));
    }

    boolean canShowNotebookQuestion() {
        return notebookQuestionsResumed && ownsConfirmation();
    }

    void resumeNotebookQuestions() {
        notebookQuestionsResumed = true;
    }

    void pauseNotebookQuestions() {
        notebookQuestionsResumed = false;
        retireNotebookQuestion();
    }

    void showNotebookQuestion(AlertDialog question) {
        if (!canShowNotebookQuestion()) return;
        retireNotebookQuestion();
        notebookQuestion = question;
        privateDialog(question, () -> {
            if (notebookQuestion == question) notebookQuestion = null;
        });
    }

    boolean takeNotebookMenu(DialogInterface dialog) {
        AlertDialog current = notebookQuestion;
        return current != null && current == dialog && takeNotebookQuestion(current, current.getListView());
    }

    private boolean takeNotebookQuestion(AlertDialog exact, View control) {
        if (notebookQuestion != exact || !canShowNotebookQuestion() || !exact.isShowing()
                || control == null || !control.isAttachedToWindow() || !control.isShown()
                || !control.isEnabled() || !control.hasWindowFocus()) return false;
        Window window = exact.getWindow();
        if (window == null || window.peekDecorView() != control.getRootView()
                || (window.getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) == 0) return false;
        // Retire before any model write or replacement-menu callback.
        retireNotebookQuestion();
        return true;
    }

    private void retireNotebookQuestion() {
        AlertDialog prior = notebookQuestion;
        notebookQuestion = null;
        if (prior != null) prior.dismiss();
    }

    private void confirmDelete(Reminder item, boolean showTitle, BooleanSupplier current) {
        if (!ownsConfirmation()) return;
        AlertDialog.Builder builder = new AlertDialog.Builder(activity).setMessage(R.string.plan_confirm);
        if (showTitle) builder.setTitle(item.text);
        privateDialog(builder
                .setPositiveButton(R.string.plan_delete, (dialog, which) -> guard(() -> {
                    if (!ownsConfirmation() || !current.getAsBoolean()) return;
                    planner.delete(item);
                    refresh.run();
                })).setNegativeButton(android.R.string.cancel, null).create());
    }

    private boolean ownsConfirmation() {
        return !closed && !activity.isFinishing() && !activity.isDestroyed();
    }

    void privateDialog(AlertDialog dialog) {
        privateDialog(dialog, () -> {});
    }

    void privateDialog(AlertDialog dialog, Runnable dismissed) {
        if (closed) return;
        secure(dialog);
        dialogs.add(dialog);
        dialog.setOnDismissListener(d -> {
            dialogs.remove(dialog);
            dismissed.run();
        });
        dialog.show();
    }

    static void secure(AlertDialog dialog) {
        Window window = dialog.getWindow();
        if (window == null) throw new IllegalStateException();
        window.addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        if ((window.getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) == 0) {
            throw new IllegalStateException();
        }
    }

    void edit(Reminder.Kind kind, Reminder item, FolderIndex.Folder folder) {
        edit(kind, item, folder, null, null);
    }

    void edit(Reminder.Kind kind, Reminder item, FolderIndex.Folder folder,
            NotebookLockIndex.Visit visit, Runnable returned) {
        if (closed || (note != null && note.showing()) || (todo != null && todo.showing())) return;
        if (kind == Reminder.Kind.NOTE) {
            NoteEditor editor = new NoteEditor(activity, planner, item, folder, visit);
            noteVisit = visit;
            note = editor;
            editor.show(() -> {
                if (note != editor) return;
                note = null;
                noteVisit = null;
                if (returned != null && ownsConfirmation()) guard(returned);
            });
        } else if (kind == Reminder.Kind.TODO) {
            TodoEditor editor = new TodoEditor(activity, planner, item, folder, visit);
            todoVisit = visit;
            todo = editor;
            editor.show(() -> {
                if (todo != editor) return;
                todo = null;
                todoVisit = null;
                if (returned != null && ownsConfirmation()) guard(returned);
            });
        } else {
            throw new IllegalArgumentException();
        }
    }

    void retireProtected(NotebookLockIndex.Visit visit) {
        if (note != null && noteVisit == visit) note.dismiss();
        if (todo != null && todoVisit == visit) todo.dismiss();
    }

    boolean save() {
        boolean ok = note == null || note.onPause();
        if (todo != null) ok &= todo.onPause();
        return ok;
    }

    void dismiss() {
        closed = true;
        pauseNotebookQuestions();
        if (note != null) note.dismiss();
        if (todo != null) todo.dismiss();
        for (AlertDialog dialog : new ArrayList<>(dialogs)) dialog.dismiss();
        dialogs.clear();
    }
}
