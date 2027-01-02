package org.mimikko.launcher.planner;

import android.app.Activity;
import android.graphics.Paint;
import android.text.Editable;
import android.text.InputType;
import android.text.TextWatcher;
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
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;

import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/** Native port of the ordinary NoteTodoFragment editing path, with no script or JS bridge. */
final class TodoEditor {
    private final Activity activity;
    private final Planner planner;
    private final TodoDocument draft;
    private final String[] enterRules;
    private final EditText title;
    private final LinearLayout entries;
    private final List<EditText> fields = new ArrayList<>();
    private final Map<TodoDocument.Row, RowView> mounted = new IdentityHashMap<>();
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
        // The original title field is edited independently of the mutable
        // document title resolved by a successful pause-save.
        title.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence text, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence text, int start, int before, int count) {}
            @Override public void afterTextChanged(Editable text) {
                if (active()) draft.title = text.toString();
            }
        });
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
        if (draft.documentEmpty()) {
            // M258 requestContent emits documentEmpty, not a document write.
            // Keep the live draft during cover; Back may finish without
            // creating, deleting or modifying the last durable checklist.
            title.setError(null);
            return true;
        }
        try {
            String modelTitle = draft.displayTitle();
            // The original compares the effective title and content before
            // assigning the model title. An unchanged fallback must leave a
            // deliberately cleared live title empty for the next edit.
            if (draft.sameEdits(saved, modelTitle)) return true;
            item = visit == null ? planner.saveTodo(item, draft, folder)
                    : planner.saveTodo(item, draft, folder, visit);
            // The original passes a clone to the database, which may
            // uniquify its title. Preserve the live model and field while
            // the returned journal item owns the durable resolved title.
            saved = draft.committed(modelTitle);
            return true;
        } catch (Planner.StaleEdit stale) {
            title.setError(activity.getString(R.string.todo_stale));
        } catch (RuntimeException failed) {
            title.setError(activity.getString(R.string.todo_failed));
        }
        return false;
    }

    private void collect() {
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

    private int rowIndex(TodoDocument.Row row) {
        for (int i = 0; i < draft.rows.size(); i++) if (draft.rows.get(i) == row) return i;
        return -1;
    }

    private int currentIndex(TodoDocument.Row row, EditText field) {
        RowView binding = mounted.get(row);
        return active() && binding != null && binding.field == field ? rowIndex(row) : -1;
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
        boolean retained = mounted.containsKey(draft.rows.get(index));
        bind();
        EditText field = fields.get(index);
        field.requestFocus();
        if (!retained) field.setSelection(field.getText().length());
    }

    private void bind() {
        // The source keys each entry by ID. Local document rows already have
        // stable object identities; insert/delete never reorder their survivors.
        Iterator<Map.Entry<TodoDocument.Row, RowView>> old = mounted.entrySet().iterator();
        while (old.hasNext()) {
            Map.Entry<TodoDocument.Row, RowView> binding = old.next();
            if (rowIndex(binding.getKey()) >= 0) continue;
            RowView retired = binding.getValue();
            old.remove();
            entries.removeView(retired.line);
        }

        fields.clear();
        for (int i = 0; i < draft.rows.size(); i++) {
            TodoDocument.Row row = draft.rows.get(i);
            RowView binding = mounted.get(row);
            if (binding == null) {
                binding = createRow(row);
                mounted.put(row, binding);
                entries.addView(binding.line, i);
            }
            binding.checked.setContentDescription(activity.getString(R.string.todo_check, i + 1));
            binding.field.setHint(activity.getString(R.string.todo_row, i + 1));
            binding.remove.setContentDescription(activity.getString(R.string.todo_remove_row, i + 1));
            fields.add(binding.field);
        }
    }

    private static final class RowView {
        final LinearLayout line;
        final CheckBox checked;
        final EditText field;
        final ImageButton remove;

        RowView(LinearLayout line, CheckBox checked, EditText field, ImageButton remove) {
            this.line = line;
            this.checked = checked;
            this.field = field;
            this.remove = remove;
        }
    }

    private RowView createRow(TodoDocument.Row row) {
        LinearLayout line = new LinearLayout(activity);
        line.setGravity(Gravity.CENTER_VERTICAL);
        CheckBox checked = new CheckBox(activity);
        // M258 draws a 16-unit mark; the native control retains its 48 dp target.
        checked.setButtonTintList(null);
        checked.setButtonDrawable(R.drawable.todo_row_check);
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
                        return onEditorReturn(row, owner);
                    }
                };
            }
        };
        field.setBackground(null);
        field.setTextSize(16);
        field.setPadding(dp(4), dp(4), dp(4), dp(4));
        field.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        field.setImeOptions(EditorInfo.IME_ACTION_NEXT | EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
        field.setText(row.content);
        strike(field, row.completed);
        checked.setOnCheckedChangeListener((button, on) -> {
            if (currentIndex(row, field) < 0) return;
            row.completed = on;
            strike(field, on);
        });
        field.setOnEditorActionListener((v, action, event) -> {
            if (event == null) {
                if (action != EditorInfo.IME_ACTION_NEXT && action != EditorInfo.IME_ACTION_NONE) return false;
                return onEditorReturn(row, field);
            } else {
                if (event.getKeyCode() != KeyEvent.KEYCODE_ENTER) return false;
                if (event.getAction() == KeyEvent.ACTION_DOWN && event.getRepeatCount() == 0) {
                    return onEditorReturn(row, field);
                }
            }
            return true;
        });
        ImageButton remove = new ImageButton(activity);
        remove.setImageResource(R.drawable.todo_row_remove);
        remove.setScaleType(ImageView.ScaleType.CENTER);
        remove.setBackground(null);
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
            int index = currentIndex(row, field);
            if (index < 0 || v.getVisibility() != View.VISIBLE) return;
            collect();
            focus(draft.remove(index));
        });
        line.addView(checked, dp(48), dp(48));
        line.addView(field, new LinearLayout.LayoutParams(0, -2, 1));
        line.addView(remove, dp(48), dp(48));
        return new RowView(line, checked, field, remove);
    }

    private boolean onEditorReturn(TodoDocument.Row row, EditText field) {
        int index = currentIndex(row, field);
        if (index >= 0 && field.hasFocus()) insert(index, true);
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
