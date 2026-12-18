package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.text.InputFilter;
import android.text.InputType;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;

import com.android.launcher3.R;

import java.util.function.BooleanSupplier;

final class FolderDialogs {
    private final NotebookActions actions;
    private final Activity activity;
    private final Planner planner;

    FolderDialogs(NotebookActions actions) {
        this.actions = actions;
        this.activity = actions.activity;
        this.planner = actions.planner;
    }

    // L3 NoteListFragment.g: Delete, Move, then Rename for directories.
    // Legacy untyped files cannot be moved until saved through their editor.
    void fileOptions(Reminder item, boolean typed, BooleanSupplier current, Runnable move,
            Runnable protection, boolean locked, boolean canChangeStructure) {
        String delete = activity.getString(R.string.plan_delete);
        String lock = activity.getString(locked ? R.string.book_unlock_action : R.string.book_lock_action);
        String[] items = locked || !canChangeStructure ? new String[]{lock}
                : typed ? new String[]{delete, activity.getString(R.string.book_folder_move), lock}
                : new String[]{delete, lock};
        actions.privateDialog(new AlertDialog.Builder(activity).setTitle(R.string.book_more_actions)
                .setItems(items, (dialog, which) -> actions.guard(() -> {
                    if (!current.getAsBoolean()) return;
                    if (which == items.length - 1) protection.run();
                    else if (which == 0) actions.confirmFileDelete(item, current);
                    else if (typed && which == 1) move.run();
                })).setNegativeButton(android.R.string.cancel, null).create());
    }

    void options(FolderIndex.Folder source, BooleanSupplier current, Runnable move,
            Runnable protection, boolean locked, boolean canChangeStructure) {
        FolderIndex opened = planner.folderIndex();
        if (!opened.current(source)) throw new Planner.StaleEdit();
        String lock = activity.getString(locked ? R.string.book_unlock_action : R.string.book_lock_action);
        String[] items = locked || !canChangeStructure ? new String[]{lock}
                : new String[]{activity.getString(R.string.plan_delete), activity.getString(R.string.book_folder_move),
                    activity.getString(R.string.book_folder_rename), lock};
        actions.privateDialog(new AlertDialog.Builder(activity).setTitle(R.string.book_more_actions)
                .setItems(items, (dialog, which) -> actions.guard(() -> {
                    if (!current.getAsBoolean()) return;
                    if (which == items.length - 1) protection.run();
                    else if (which == 0) confirmDelete(opened, source, current);
                    else if (which == 1) move.run();
                    else if (which == 2) name(source.parent, source);
                })).setNegativeButton(android.R.string.cancel, null).create());
    }

    private void confirmDelete(FolderIndex opened, FolderIndex.Folder source, BooleanSupplier current) {
        FolderStore.Deletion deletion = planner.prepareFolderDeletion(opened, source);
        actions.privateDialog(new AlertDialog.Builder(activity).setTitle(source.title)
                .setMessage(deletion.hasContents()
                        ? R.string.book_folder_confirm_contents : R.string.book_folder_confirm)
                .setPositiveButton(R.string.plan_delete,
                        (d, i) -> actions.guard(() -> {
                            if (current.getAsBoolean()) planner.deleteFolder(deletion);
                        }))
                .setNegativeButton(android.R.string.cancel, null).create());
    }

    void name(int parent, FolderIndex.Folder source) {
        FolderIndex opened = planner.folderIndex();
        EditText name = new EditText(activity);
        name.setInputType(InputType.TYPE_CLASS_TEXT);
        name.setSaveEnabled(false);
        name.setImeOptions(EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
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
        actions.privateDialog(prompt);
        prompt.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> actions.guard(() -> {
            String text = name.getText().toString().trim();
            if (text.isEmpty()) {
                name.setError(activity.getString(R.string.book_folder_name));
                return;
            }
            if (source == null) planner.createFolder(opened, parent, text);
            else planner.changeFolder(opened, source, parent, text);
            prompt.dismiss();
        }));
    }
}
