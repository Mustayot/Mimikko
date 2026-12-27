package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.text.InputFilter;
import android.text.InputType;
import android.view.WindowManager;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;

import com.android.launcher3.R;

import java.util.function.BooleanSupplier;

final class FolderDialogs {
    private final NotebookActions actions;
    private final Activity activity;
    private final Planner planner;
    private AlertDialog namePrompt;

    FolderDialogs(NotebookActions actions) {
        this.actions = actions;
        this.activity = actions.activity;
        this.planner = actions.planner;
    }

    // L3 NoteListFragment.g: Delete, Move, then Rename for directories.
    // Legacy untyped files cannot be moved until saved through their editor.
    void fileOptions(Reminder item, boolean typed, BooleanSupplier current, Runnable move,
            Runnable protection, boolean locked, boolean canChangeStructure) {
        if (!actions.canShowNotebookQuestion() || !current.getAsBoolean()) return;
        String delete = activity.getString(R.string.plan_delete);
        String lock = activity.getString(locked ? R.string.book_unlock_action : R.string.book_lock_action);
        String[] items = locked || !canChangeStructure ? new String[]{lock}
                : typed ? new String[]{delete, activity.getString(R.string.book_folder_move), lock}
                : new String[]{delete, lock};
        actions.showNotebookQuestion(new AlertDialog.Builder(activity).setTitle(R.string.book_more_actions)
                .setItems(items, (dialog, which) -> actions.guard(() -> {
                    if (which < 0 || which >= items.length || !actions.takeNotebookMenu(dialog)
                            || !current.getAsBoolean()) return;
                    if (which == items.length - 1) protection.run();
                    else if (which == 0) actions.confirmFileDelete(item, current);
                    else if (typed && which == 1) move.run();
                })).setNegativeButton(android.R.string.cancel, null).create());
    }

    void options(FolderIndex.Folder source, BooleanSupplier current, Runnable move,
            Runnable protection, boolean locked, boolean canChangeStructure) {
        if (!actions.canShowNotebookQuestion() || !current.getAsBoolean()) return;
        FolderIndex opened = planner.folderIndex();
        if (!opened.current(source)) throw new Planner.StaleEdit();
        String lock = activity.getString(locked ? R.string.book_unlock_action : R.string.book_lock_action);
        String[] items = locked || !canChangeStructure ? new String[]{lock}
                : new String[]{activity.getString(R.string.plan_delete), activity.getString(R.string.book_folder_move),
                    activity.getString(R.string.book_folder_rename), lock};
        actions.showNotebookQuestion(new AlertDialog.Builder(activity).setTitle(R.string.book_more_actions)
                .setItems(items, (dialog, which) -> actions.guard(() -> {
                    if (which < 0 || which >= items.length || !actions.takeNotebookMenu(dialog)
                            || !current.getAsBoolean()) return;
                    if (which == items.length - 1) protection.run();
                    else if (which == 0) confirmDelete(opened, source, current);
                    else if (which == 1) move.run();
                    else if (which == 2) name(source.parent, source, current);
                })).setNegativeButton(android.R.string.cancel, null).create());
    }

    private void confirmDelete(FolderIndex opened, FolderIndex.Folder source, BooleanSupplier current) {
        FolderStore.Deletion deletion = planner.prepareFolderDeletion(opened, source);
        actions.confirmNotebookDelete(new AlertDialog.Builder(activity).setTitle(source.title)
                .setMessage(deletion.hasContents()
                        ? R.string.book_folder_confirm_contents : R.string.book_folder_confirm),
                current, () -> planner.deleteFolder(deletion));
    }

    void name(int parent, FolderIndex.Folder source, BooleanSupplier current) {
        if (!current.getAsBoolean() || activity.isFinishing() || activity.isDestroyed()) return;
        if (namePrompt != null) namePrompt.dismiss();
        FolderIndex opened = planner.folderIndex();
        if (source != null && !opened.current(source)) throw new Planner.StaleEdit();
        EditText name = new EditText(activity);
        name.setInputType(InputType.TYPE_CLASS_TEXT);
        name.setSingleLine(true);
        name.setSaveEnabled(false);
        name.setImeOptions(EditorInfo.IME_ACTION_DONE | EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
        name.setFilters(new InputFilter[]{new InputFilter.LengthFilter(1024)});
        name.setHint(R.string.book_folder_name);
        if (source != null) {
            name.setText(source.title);
            name.setSelection(source.title.length());
        }
        AlertDialog prompt = new AlertDialog.Builder(activity)
                .setTitle(source == null ? R.string.book_folder_new : R.string.book_folder_rename)
                .setView(name).setPositiveButton(android.R.string.ok, null)
                .setNegativeButton(android.R.string.cancel, null).create();
        name.requestFocus();
        prompt.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_VISIBLE);
        namePrompt = prompt;
        actions.privateDialog(prompt, () -> {
            if (namePrompt == prompt) namePrompt = null;
        });
        if (!prompt.isShowing()) {
            if (namePrompt == prompt) namePrompt = null;
            return;
        }
        Runnable submit = () -> actions.guard(() -> {
            if (namePrompt != prompt || !prompt.isShowing() || activity.isFinishing()
                    || activity.isDestroyed() || !name.isAttachedToWindow() || !name.hasWindowFocus()
                    || !current.getAsBoolean()) return;
            String text = name.getText().toString().trim();
            if (text.isEmpty()) {
                name.setError(activity.getString(R.string.book_folder_name));
                return;
            }
            if (source == null) planner.createFolder(opened, parent, text);
            else planner.changeFolder(opened, source, parent, text);
            prompt.dismiss();
        });
        prompt.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> submit.run());
        // L3 NoteListFragment.aoH: IME Done creates a folder like the affirmative button.
        if (source == null) name.setOnEditorActionListener((v, action, event) -> {
            if (action != EditorInfo.IME_ACTION_DONE) return false;
            submit.run();
            return true;
        });
    }
}
