package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.text.InputFilter;
import android.text.InputType;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;

import com.android.launcher3.R;

final class FolderDialogs {
    private final NotebookActions actions;
    private final Activity activity;
    private final Planner planner;

    FolderDialogs(NotebookActions actions) {
        this.actions = actions;
        this.activity = actions.activity;
        this.planner = actions.planner;
    }

    void options(FolderIndex.Folder source, Runnable move) {
        FolderIndex opened = planner.folderIndex();
        if (!opened.current(source)) throw new Planner.StaleEdit();
        String rename = activity.getString(R.string.book_folder_rename);
        String moveLabel = activity.getString(R.string.book_folder_move);
        String[] items = {rename, moveLabel, activity.getString(R.string.plan_delete)};
        actions.privateDialog(new AlertDialog.Builder(activity).setTitle(source.title)
                .setItems(items, (dialog, which) -> actions.guard(() -> {
                    if (which == 0) name(source.parent, source);
                    else if (which == 1) move.run();
                    else if (which == 2) confirmDelete(opened, source);
                })).setNegativeButton(android.R.string.cancel, null).create());
    }

    private void confirmDelete(FolderIndex opened, FolderIndex.Folder source) {
        FolderStore.Deletion deletion = planner.prepareFolderDeletion(opened, source);
        actions.privateDialog(new AlertDialog.Builder(activity).setTitle(source.title)
                .setMessage(deletion.hasContents()
                        ? R.string.book_folder_confirm_contents : R.string.book_folder_confirm)
                .setPositiveButton(R.string.plan_delete,
                        (d, i) -> actions.guard(() -> planner.deleteFolder(deletion)))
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
            name.setSelection(0, source.title.length());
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
