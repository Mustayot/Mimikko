package org.mimikko.launcher.planner;

import android.app.AlertDialog;
import android.text.InputFilter;
import android.text.InputType;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;

import com.android.launcher3.R;

final class FolderDialogs {
    private final PlannerActivity activity;
    private final Planner planner;

    FolderDialogs(PlannerActivity activity, Planner planner) {
        this.activity = activity;
        this.planner = planner;
    }

    void options(FolderIndex.Folder source, Runnable move) {
        FolderIndex opened = planner.folderIndex();
        if (!opened.current(source)) throw new Planner.StaleEdit();
        String rename = activity.getString(R.string.book_folder_rename);
        String moveLabel = activity.getString(R.string.book_folder_move);
        boolean empty = planner.childCount(source.id) == 0;
        String[] actions = empty ? new String[]{rename, moveLabel, activity.getString(R.string.plan_delete)}
                : new String[]{rename, moveLabel};
        activity.privateDialog(new AlertDialog.Builder(activity).setTitle(source.title)
                .setItems(actions, (dialog, which) -> activity.guard(() -> {
                    if (which == 0) name(source.parent, source);
                    else if (which == 1) move.run();
                    else if (which == 2 && empty) confirmDelete(opened, source);
                })).setNegativeButton(android.R.string.cancel, null).create());
    }

    private void confirmDelete(FolderIndex opened, FolderIndex.Folder source) {
        activity.privateDialog(new AlertDialog.Builder(activity).setTitle(source.title)
                .setMessage(R.string.book_folder_confirm)
                .setPositiveButton(R.string.plan_delete,
                        (d, i) -> activity.guard(() -> planner.deleteEmptyFolder(opened, source)))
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
        activity.privateDialog(prompt);
        prompt.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> activity.guard(() -> {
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
