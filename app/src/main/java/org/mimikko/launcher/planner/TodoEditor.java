package org.mimikko.launcher.planner;

import android.app.Activity;
import android.content.res.ColorStateList;
import android.graphics.Paint;
import android.text.InputType;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.accessibility.AccessibilityManager;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.view.inputmethod.InputConnectionWrapper;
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
    private final String[] enterRules;
    private final EditText title;
    private final LinearLayout entries;
    private final List<EditText> fields = new ArrayList<>();
    private final NotebookEditorDialog dialog;
    private TodoDocument saved;
    private final FolderIndex.Folder folder;
    private final NotebookLockIndex.Visit visit;
    private Reminder item;

    TodoEditor(Activity activity, Planner planner, Reminder item, FolderIndex.Folder folder,
            NotebookLockIndex.Visit visit) {
        this.folder = folder;
        this.visit = visit;
        this.activity = activity;
        this.planner = planner;
        this.item = item;
        draft = item == null ? TodoDocument.empty() : planner.readTodo(item, visit);
        saved = draft.copy();
        LinearLayout panel = column();
        if (item != null) panel.setFocusableInTouchMode(true);
        ScrollView scroll = new ScrollView(activity);
        LinearLayout body = column();
        NotebookPaper.paint(NotebookPaper.preferences(activity), panel);
        scroll.addView(body);
        enterRules = activity.getResources().getStringArray(R.array.todo_enter_rules);
        title = new EditText(activity);
        title.setSingleLine(true);
        title.setTextSize(17);
        title.setTextColor(0xff666666);
        title.setBackground(null);
        title.setPaddingRelative(dp(13), dp(10), dp(13), dp(5));
        title.setHint(R.string.todo_title);
        title.setImeOptions(EditorInfo.IME_ACTION_NEXT | EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
        title.setOnEditorActionListener((v, action, event) -> {
            if (action != EditorInfo.IME_ACTION_NEXT) return false;
            if (active()) fields.get(0).requestFocus();
            return true;
        });
        title.setText(draft.title);
        panel.addView(title);
        View divider = new View(activity);
        divider.setBackgroundColor(0xffe7e7e7);
        LinearLayout.LayoutParams rule = new LinearLayout.LayoutParams(-1, dp(1));
        rule.setMarginStart(dp(13));
        rule.setMargins(0, dp(7), 0, dp(7));
        panel.addView(divider, rule);
        entries = column();
        body.addView(entries);
        Button add = new Button(activity);
        add.setText(R.string.todo_insert);
        add.setOnClickListener(v -> {
            if (active()) insert(draft.rows.size() - 1, false);
        });
        body.addView(add);
        TextView note = new TextView(activity);
        note.setText(R.string.todo_autosave);
        body.addView(note);
        // f3 keeps the editable name above the scrolling checklist rows.
        panel.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
        dialog = new NotebookEditorDialog(activity, panel, R.string.plan_todo, item, this::save);
        View toolbar = activity.getLayoutInflater().inflate(R.layout.todo_editor_toolbar, null);
        TextView heading = toolbar.findViewById(R.id.todo_editor_heading);
        if (item == null || item.text.isEmpty()) {
            heading.setText(R.string.todo_editor_new_heading);
        } else {
            heading.setText(item.text);
        }
        dialog.bindToolbar(toolbar, toolbar.findViewById(R.id.todo_editor_back));
        bind();
    }

    void show(Runnable closed) {
        dialog.showEditor(closed);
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
            item = visit == null ? planner.saveTodo(item, draft, folder)
                    : planner.saveTodo(item, draft, folder, visit);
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

    private boolean active() {
        return dialog.isShowing() && !activity.isFinishing() && !activity.isDestroyed();
    }

    private boolean current(int index, EditText field) {
        return active() && index < fields.size() && fields.get(index) == field;
    }

    private void insert(int index, boolean keyboard) {
        collect();
        int target = draft.enter(index, keyboard ? enterRules : new String[0]);
        if (target < 0) {
            Toast.makeText(activity, target == TodoDocument.ROW_LIMIT
                    ? R.string.todo_limit : R.string.todo_reply_limit,
                    Toast.LENGTH_LONG).show();
            return;
        }
        focus(target);
    }

    private void focus(int index) {
        bind();
        EditText field = fields.get(index);
        field.requestFocus();
        field.setSelection(field.getText().length());
    }

    private void bind() {
        fields.clear();
        entries.removeAllViews();
        for (int i = 0; i < draft.rows.size(); i++) addRow(i, draft.rows.get(i));
    }

    private void addRow(int index, TodoDocument.Row row) {
        LinearLayout line = new LinearLayout(activity);
        line.setGravity(Gravity.CENTER_VERTICAL);
        CheckBox checked = new CheckBox(activity);
        checked.setButtonTintList(new ColorStateList(
                new int[][]{{android.R.attr.state_checked}, {}}, new int[]{0xfff7657c, 0xff888888}));
        checked.setContentDescription(activity.getString(R.string.todo_check, index + 1));
        checked.setChecked(row.completed);
        EditText field = new EditText(activity) {
            @Override public InputConnection onCreateInputConnection(EditorInfo info) {
                InputConnection base = super.onCreateInputConnection(info);
                if (base == null) return null;
                // Multi-line keyboards may commit a literal newline rather than send Enter.
                // Preserve multi-character edits, including pasted multiline content.
                EditText owner = this;
                return new InputConnectionWrapper(base, false) {
                    @Override public boolean commitText(CharSequence text, int position) {
                        if (!"\n".contentEquals(text)) return super.commitText(text, position);
                        return onEditorReturn(index, owner);
                    }
                };
            }
        };
        field.setBackground(null);
        field.setTextSize(16);
        field.setPadding(dp(4), dp(4), dp(4), dp(4));
        field.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        field.setImeOptions(EditorInfo.IME_ACTION_NEXT | EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
        field.setHint(activity.getString(R.string.todo_row, index + 1));
        field.setText(row.content);
        strike(field, row.completed);
        checked.setOnCheckedChangeListener((button, on) -> {
            if (!current(index, field)) return;
            row.completed = on;
            strike(field, on);
        });
        field.setOnEditorActionListener((v, action, event) -> {
            if (event == null) {
                if (action != EditorInfo.IME_ACTION_NEXT && action != EditorInfo.IME_ACTION_NONE) return false;
                return onEditorReturn(index, field);
            } else {
                if (event.getKeyCode() != KeyEvent.KEYCODE_ENTER) return false;
                if (event.getAction() == KeyEvent.ACTION_DOWN && event.getRepeatCount() == 0) {
                    return onEditorReturn(index, field);
                }
            }
            return true;
        });
        Button remove = new Button(activity);
        remove.setText(R.string.todo_remove);
        remove.setContentDescription(activity.getString(R.string.todo_remove_row, index + 1));
        remove.setBackground(null);
        remove.setTextColor(0xff666666);
        remove.setPadding(0, 0, 0, 0);
        // Keep a keyboard/accessibility path even when the soft keyboard is hidden.
        AccessibilityManager access = activity.getSystemService(AccessibilityManager.class);
        Runnable visibility = () -> remove.setVisibility(field.hasFocus() || remove.hasFocus()
                || !line.isInTouchMode() || (access != null && access.isEnabled())
                ? View.VISIBLE : View.INVISIBLE);
        field.setOnFocusChangeListener((view, focused) -> visibility.run());
        remove.setOnFocusChangeListener((view, focused) -> visibility.run());
        // Detached views may still report the previous window's touch mode.
        remove.setVisibility(View.INVISIBLE);
        line.post(visibility);
        remove.setOnClickListener(v -> {
            if (!current(index, field)) return;
            collect();
            focus(draft.remove(index));
        });
        fields.add(field);
        line.addView(checked, dp(48), dp(48));
        line.addView(field, new LinearLayout.LayoutParams(0, -2, 1));
        line.addView(remove, dp(48), dp(48));
        entries.addView(line);
    }

    private boolean onEditorReturn(int index, EditText field) {
        if (current(index, field) && field.hasFocus()) insert(index, true);
        return true;
    }

    private int dp(int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }

    private static void strike(EditText field, boolean on) {
        field.setTextColor(on ? 0xff747474 : 0xff666666);
        int flags = field.getPaintFlags();
        field.setPaintFlags(on ? flags | Paint.STRIKE_THRU_TEXT_FLAG : flags & ~Paint.STRIKE_THRU_TEXT_FLAG);
    }

    private LinearLayout column() {
        LinearLayout layout = new LinearLayout(activity);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }
}
