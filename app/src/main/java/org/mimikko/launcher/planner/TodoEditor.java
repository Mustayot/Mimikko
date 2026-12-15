package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.graphics.Paint;
import android.text.InputType;
import android.view.KeyEvent;
import android.view.inputmethod.EditorInfo;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;

import java.util.ArrayList;
import java.util.List;

/** Native port of the ordinary NoteTodoFragment editing path, with no script or JS bridge. */
final class TodoEditor {
    private final Activity activity;
    private final Planner planner;
    private final TodoDocument draft;
    private final EditText title;
    private final LinearLayout entries;
    private final List<EditText> fields = new ArrayList<>();
    private final AlertDialog dialog;
    private TodoDocument saved;
    private final FolderIndex.Folder folder;
    private Reminder item;

    TodoEditor(Activity activity, Planner planner, Reminder item, FolderIndex.Folder folder) {
        this.folder = folder;
        this.activity = activity;
        this.planner = planner;
        this.item = item;
        draft = item == null ? TodoDocument.empty() : planner.readTodo(item);
        saved = draft.copy();
        ScrollView scroll = new ScrollView(activity);
        LinearLayout body = column();
        NotebookPaper.paint(NotebookPaper.preferences(activity), scroll);
        scroll.addView(body);
        title = new EditText(activity);
        title.setHint(R.string.todo_title);
        title.setImeOptions(EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
        title.setText(draft.title);
        body.addView(title);
        entries = column();
        body.addView(entries);
        Button add = new Button(activity);
        add.setText(R.string.todo_insert);
        add.setOnClickListener(v -> insert(draft.rows.size() - 1));
        body.addView(add);
        TextView note = new TextView(activity);
        note.setText(R.string.todo_autosave);
        body.addView(note);
        dialog = new AlertDialog.Builder(activity).setTitle(R.string.plan_todo)
                .setView(scroll)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, null).create();
        bind();
    }

    void show(Runnable closed) {
        NotebookActions.secure(dialog);
        dialog.setOnDismissListener(d -> closed.run());
        dialog.show();
        // Keep the editor and draft open on a rejected write.
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> {
            if (dialog.isShowing() && save()) dialog.dismiss();
        });
    }

    boolean onPause() {
        return !dialog.isShowing() || save();
    }

    boolean showing() {
        return dialog.isShowing();
    }

    void dismiss() {
        dialog.dismiss();
    }

    private boolean save() {
        collect();
        if (draft.sameEdits(saved)) return true;
        if (draft.blank()) {
            title.setError(activity.getString(R.string.todo_empty));
            return false;
        }
        try {
            item = planner.saveTodo(item, draft, folder);
            saved = draft.committed(item.text);
            if (!item.text.contentEquals(title.getText())) title.setText(item.text);
            return true;
        } catch (Planner.StaleEdit stale) {
            title.setError(activity.getString(R.string.todo_stale));
        } catch (RuntimeException failed) {
            title.setError(activity.getString(R.string.todo_failed));
        }
        return false;
    }

    private void collect() {
        draft.title = title.getText().toString();
        float density = activity.getResources().getDisplayMetrics().density;
        draft.viewport = Math.round(entries.getWidth() / density);
        for (int i = 0; i < fields.size(); i++) {
            EditText field = fields.get(i);
            TodoDocument.Row row = draft.rows.get(i);
            row.content = field.getText().toString();
            row.requiredRows = Math.max(1, field.getLineCount());
        }
    }

    private void insert(int index) {
        if (draft.rows.size() == TodoDocument.MAX_ROWS) {
            Toast.makeText(activity, R.string.todo_limit, Toast.LENGTH_LONG).show();
            return;
        }
        collect();
        focus(draft.insertAfter(index));
    }

    private void focus(int index) {
        bind();
        EditText field = fields.get(index);
        field.requestFocus();
        field.setSelection(field.getText().length());
    }

    private void bind() {
        entries.removeAllViews();
        fields.clear();
        for (int i = 0; i < draft.rows.size(); i++) addRow(i, draft.rows.get(i));
    }

    private void addRow(int index, TodoDocument.Row row) {
        LinearLayout line = new LinearLayout(activity);
        CheckBox checked = new CheckBox(activity);
        checked.setContentDescription(activity.getString(R.string.todo_check, index + 1));
        checked.setChecked(row.completed);
        EditText field = new EditText(activity);
        field.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        field.setImeOptions(EditorInfo.IME_ACTION_NEXT | EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
        field.setHint(activity.getString(R.string.todo_row, index + 1));
        field.setText(row.content);
        strike(field, row.completed);
        checked.setOnCheckedChangeListener((button, on) -> {
            row.completed = on;
            strike(field, on);
        });
        field.setOnEditorActionListener((v, action, event) -> {
            if (event == null) {
                if (action != EditorInfo.IME_ACTION_NEXT) return false;
                insert(index);
            } else {
                if (event.getKeyCode() != KeyEvent.KEYCODE_ENTER) return false;
                if (event.getAction() == KeyEvent.ACTION_DOWN && event.getRepeatCount() == 0) insert(index);
            }
            return true;
        });
        Button remove = new Button(activity);
        remove.setText(R.string.todo_remove);
        remove.setContentDescription(activity.getString(R.string.todo_remove_row, index + 1));
        remove.setOnClickListener(v -> {
            collect();
            focus(draft.remove(index));
        });
        fields.add(field);
        line.addView(checked);
        line.addView(field, new LinearLayout.LayoutParams(0, -2, 1));
        int size = Math.round(48 * activity.getResources().getDisplayMetrics().density);
        line.addView(remove, size, size);
        entries.addView(line);
    }

    private static void strike(EditText field, boolean on) {
        int flags = field.getPaintFlags();
        field.setPaintFlags(on ? flags | Paint.STRIKE_THRU_TEXT_FLAG : flags & ~Paint.STRIKE_THRU_TEXT_FLAG);
    }

    private LinearLayout column() {
        LinearLayout layout = new LinearLayout(activity);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }
}
