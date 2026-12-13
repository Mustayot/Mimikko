package org.mimikko.launcher.planner;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.text.InputFilter;
import android.text.InputType;
import android.view.inputmethod.EditorInfo;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/** Ordinary, unlocked entries only. This stays inside the private Planner activity. */
final class NotebookView {
    private final PlannerActivity activity;
    private final Planner planner;
    private final LinearLayout page;
    private final LinearLayout rows;
    private final LinearLayout chooser;
    private final SharedPreferences settings;
    private final Notebook book;

    NotebookView(PlannerActivity activity, Planner planner, LinearLayout page) {
        this.activity = activity;
        this.planner = planner;
        this.page = page;
        rows = column();
        chooser = column();
        settings = activity.getSharedPreferences("mimikko_sp_note", Context.MODE_PRIVATE);
        book = new Notebook(settings.getInt(Notebook.PREF, 0));
    }

    private LinearLayout column() {
        LinearLayout layout = new LinearLayout(activity);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }

    private Button button(LinearLayout group, String text, Runnable action) {
        Button button = new Button(activity);
        button.setAllCaps(false);
        button.setText(text);
        button.setOnClickListener(v -> activity.guard(action));
        group.addView(button);
        return button;
    }

    private void label(LinearLayout group, int title) {
        TextView label = new TextView(activity);
        label.setText(title);
        label.setTextSize(18);
        group.addView(label);
    }

    private int title(int category) {
        switch (category) {
            case Notebook.MEMOS: return R.string.book_memos;
            case Notebook.CHECKLISTS: return R.string.book_lists;
            case Notebook.DIARY: return R.string.book_diary;
            default: return R.string.book_title;
        }
    }

    void back() {
        if (book.back()) show();
        else activity.closeNotebook();
    }

    void show() {
        page.removeAllViews();
        button(page, activity.getString(R.string.book_back), this::back);
        label(page, book.searching() ? R.string.book_search_title : title(book.parent()));
        if (book.searching()) {
            EditText field = new EditText(activity);
            field.setInputType(InputType.TYPE_CLASS_TEXT);
            field.setImeOptions(EditorInfo.IME_ACTION_SEARCH | EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
            field.setSaveEnabled(false);
            field.setHint(R.string.book_search_hint);
            field.setFilters(new InputFilter[]{new InputFilter.LengthFilter(1024)});
            page.addView(field);
            Runnable submit = () -> {
                book.submit(field.getText().toString());
                refresh();
            };
            field.setOnEditorActionListener((v, action, event) -> {
                if (action != EditorInfo.IME_ACTION_SEARCH) return false;
                activity.guard(submit);
                return true;
            });
            button(page, activity.getString(R.string.book_search), submit);
            field.requestFocus();
        } else {
            button(page, activity.getString(R.string.book_search), () -> {
                book.search();
                show();
            });
            page.addView(chooser);
            choices();
        }
        page.addView(rows);
        refresh();
    }

    /** Only replace results on a journal event. Never reset the search field or an editor. */
    void refresh() {
        rows.removeAllViews();
        if (!book.searching() && book.parent() == Notebook.ROOT) {
            category(Notebook.MEMOS);
            category(Notebook.CHECKLISTS);
            category(Notebook.DIARY);
            return;
        }
        if (book.searching() && book.query().isEmpty()) {
            label(rows, R.string.book_search_hint);
            return;
        }
        List<Notebook.Entry> entries = planner.notebook(book.parent(), book.query());
        if (entries.isEmpty()) {
            label(rows, book.searching() ? R.string.book_no_results : R.string.book_empty);
            return;
        }
        SimpleDateFormat date = new SimpleDateFormat(activity.getString(R.string.book_date), Locale.getDefault());
        for (Notebook.Entry entry : entries) {
            Reminder item = entry.item;
            String text = item.text;
            if (entry.updated > 0) text += "\n" + date.format(new Date(entry.updated));
            Button row = button(rows, text, () -> {
                if (!book.accept(SystemClock.elapsedRealtime())) return;
                if (!book.searching()) choices();
                activity.edit(item.kind, item);
            });
            if (!book.searching()) {
                row.setOnLongClickListener(v -> {
                    activity.guard(() -> activity.options(item));
                    return true;
                });
            }
        }
    }

    private void category(int category) {
        String text = activity.getString(title(category)) + "\n"
                + activity.getString(R.string.book_count, planner.childCount(category));
        button(rows, text, () -> {
            if (!book.accept(SystemClock.elapsedRealtime())) return;
            book.enter(category);
            show();
        });
    }

    private void choices() {
        chooser.removeAllViews();
        String current = activity.getString(book.choice() == 0 ? R.string.plan_note : R.string.plan_todo);
        button(chooser, activity.getString(R.string.book_create, current), () -> activity.edit(book.createKind(), null));
        button(chooser, activity.getString(R.string.book_choice, current), () -> {
            book.expandOrClose();
            choices();
        });
        if (book.expanded()) {
            String other = activity.getString(book.choice() == 0 ? R.string.plan_todo : R.string.plan_note);
            button(chooser, other, () -> {
                book.selectOther();
                settings.edit().putInt(Notebook.PREF, book.choice()).apply();
                choices();
            });
        }
    }
}
