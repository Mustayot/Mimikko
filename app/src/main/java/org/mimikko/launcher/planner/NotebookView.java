package org.mimikko.launcher.planner;

import android.app.Activity;
import android.content.SharedPreferences;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.text.InputFilter;
import android.text.InputType;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.view.inputmethod.EditorInfo;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/** Ordinary, unlocked entries only. Bound only in a secured window. */
final class NotebookView {
    private final NotebookActions actions;
    private final Activity activity;
    private final Planner planner;
    private final LinearLayout page;
    private final LinearLayout rows;
    private final LinearLayout chooser;
    private final boolean standalone;
    private final Window window;
    private final SharedPreferences settings;
    private final Drawable originalBackground;
    private final NotebookPaperPicker stationery;
    private boolean released;
    private final Notebook book;
    private final FolderDialogs dialogs;
    private FolderMove move;
    private NotebookMenu menu;
    private FolderIndex displayedFolders;
    private TextView heading;

    NotebookView(NotebookActions actions, LinearLayout page) {
        this.actions = actions;
        this.activity = actions.activity;
        this.planner = actions.planner;
        this.page = page;
        standalone = activity instanceof PlannerActivity;
        window = standalone ? activity.getWindow() : null;
        dialogs = new FolderDialogs(actions);
        rows = column();
        chooser = column();
        settings = NotebookPaper.preferences(activity);
        originalBackground = page.getBackground();
        stationery = new NotebookPaperPicker(actions, settings, this::ownsStationery,
                () -> NotebookPaper.paint(settings, page));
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
        button.setOnClickListener(v -> actions.guard(action));
        group.addView(button);
        return button;
    }

    private void label(LinearLayout group, int title) {
        label(group, activity.getString(title));
    }

    private TextView label(LinearLayout group, String title) {
        TextView label = new TextView(activity);
        label.setText(title);
        label.setTextSize(18);
        group.addView(label);
        return label;
    }

    private int title(int category) {
        switch (category) {
            case Notebook.MEMOS: return R.string.book_memos;
            case Notebook.CHECKLISTS: return R.string.book_lists;
            case Notebook.DIARY: return R.string.book_diary;
            default: return R.string.book_title;
        }
    }

    boolean atRoot() {
        return book.parent() == Notebook.ROOT && !book.searching() && move == null;
    }

    void back() {
        if (menu != null && menu.back()) return;
        if (move != null && book.parent() < 0) {
            Toast.makeText(activity, R.string.book_folder_top, Toast.LENGTH_LONG).show();
            return;
        }
        if (book.back(planner.folderIndex())) show();
        else {
            released = true;
            removeFloatingMenu();
            page.setBackground(originalBackground);
            actions.closeNotebook();
        }
    }

    void show() {
        if (standalone) removeFloatingMenu();
        page.removeAllViews();
        button(page, activity.getString(R.string.book_back), this::back);
        heading = null;
        if (book.results()) label(page, R.string.book_search_title);
        else if (book.parent() > 0) heading = label(page, "");
        else label(page, title(book.parent()));
        if (move != null) {
            label(page, R.string.book_folder_target);
            button(page, activity.getString(R.string.book_folder_cancel), this::finishMove);
            if (move.destination(book.parent())) {
                button(page, activity.getString(R.string.book_folder_here), this::commitMove);
            }
        } else if (book.results()) {
            EditText field = new EditText(activity);
            field.setInputType(InputType.TYPE_CLASS_TEXT);
            field.setImeOptions(EditorInfo.IME_ACTION_SEARCH | EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
            field.setSaveEnabled(false);
            field.setHint(R.string.book_search_hint);
            field.setFilters(new InputFilter[]{new InputFilter.LengthFilter(1024)});
            field.setText(book.query());
            page.addView(field);
            Runnable submit = () -> {
                book.submit(field.getText().toString());
                refresh();
            };
            field.setOnEditorActionListener((v, action, event) -> {
                if (action != EditorInfo.IME_ACTION_SEARCH) return false;
                actions.guard(submit);
                return true;
            });
            button(page, activity.getString(R.string.book_search), submit);
            field.requestFocus();
        } else if (!book.searching()) {
            button(page, activity.getString(R.string.book_search), () -> {
                book.search();
                show();
            });
            button(page, activity.getString(R.string.book_paper), stationery::open);
            page.addView(chooser);
            choices();
        }
        page.addView(rows);
        refresh();
    }

    private boolean ownsStationery() {
        return !released && move == null && !book.searching() && page.isAttachedToWindow();
    }

    /** Only replace results on a journal event. Never reset the search field or an editor. */
    void refresh() {
        if (released) return;
        NotebookPaper.paint(settings, page);
        if (!standalone) {
            refreshRows();
            return;
        }
        boolean loaded = false;
        try {
            refreshRows();
            loaded = true;
        } finally {
            if (loaded) syncFloatingMenu();
            else removeFloatingMenu();
        }
    }

    private void refreshRows() {
        FolderIndex index = planner.folderIndex();
        if (book.reconcile(index) || (move != null && (!index.unchangedPath(move.opened, book.parent())
                || !index.unchangedPath(move.opened, move.origin)
                || (move.folder != null && !index.current(move.folder))))) {
            finishMove();
            return;
        }
        if (standalone) displayedFolders = index;
        if (heading != null) heading.setText(index.get(book.parent()).title);
        rows.removeAllViews();
        if (!book.searching() && book.parent() == Notebook.ROOT) {
            category(Notebook.MEMOS);
            category(Notebook.CHECKLISTS);
            category(Notebook.DIARY);
            return;
        }
        if (book.results() && book.query().isEmpty()) {
            label(rows, R.string.book_search_hint);
            return;
        }
        int count = 0;
        for (FolderIndex.Folder folder : planner.folders(book.parent(), book.query())) {
            if (move != null && move.folder != null && folder.id == move.folder.id) continue;
            folderRow(folder);
            count++;
        }
        if (move != null) {
            if (count == 0) label(rows, R.string.book_empty);
            return;
        }
        List<Notebook.Entry> entries = planner.notebook(book.parent(), book.query());
        if (entries.isEmpty() && count == 0) {
            label(rows, book.results() ? R.string.book_no_results : R.string.book_empty);
            return;
        }
        SimpleDateFormat date = new SimpleDateFormat(activity.getString(R.string.book_date), Locale.getDefault());
        for (Notebook.Entry entry : entries) {
            Reminder item = entry.item;
            String text = item.text;
            if (entry.updated > 0) text += "\n" + date.format(new Date(entry.updated));
            Button row = button(rows, text, () -> {
                if (!book.accept(SystemClock.elapsedRealtime())) return;
                if (menu != null) menu.dismissFromRow();
                else if (!book.searching()) choices();
                actions.edit(item.kind, item, null);
            });
            if (!book.searching()) {
                row.setOnLongClickListener(v -> {
                    actions.guard(() -> {
                        if (menu != null) menu.dismissFromRow();
                        actions.options(item, entry.typed ? () -> startMove(null, item) : null);
                    });
                    return true;
                });
            }
        }
    }

    private void folderRow(FolderIndex.Folder folder) {
        String text = activity.getString(R.string.book_folder_row, folder.title) + "\n"
                + activity.getString(R.string.book_count, planner.childCount(folder.id));
        Button row = button(rows, text, () -> {
            if (!book.accept(SystemClock.elapsedRealtime())) return;
            if (move != null && !move.opened.current(folder)) throw new Planner.StaleEdit();
            book.open(folder);
            show();
        });
        if (move == null && !book.searching()) {
            row.setOnLongClickListener(v -> {
                actions.guard(() -> dialogs.options(folder, () -> startMove(folder, null)));
                return true;
            });
        }
    }

    private void startMove(FolderIndex.Folder folder, Reminder file) {
        move = new FolderMove(planner.folderIndex(), book.parent(), folder, file);
        show();
    }

    private void commitMove() {
        if (!move.destination(book.parent())) throw new IllegalArgumentException();
        if (move.folder == null) planner.moveFile(move.opened, move.file, book.parent());
        else planner.changeFolder(move.opened, move.folder, book.parent(), move.folder.title);
        finishMove();
    }

    private void finishMove() {
        move = null;
        show();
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

    private void syncFloatingMenu() {
        View content = window == null ? null : window.findViewById(android.R.id.content);
        if (!(content instanceof FrameLayout) || !canFloat((FrameLayout) content)) {
            removeFloatingMenu();
            return;
        }
        FrameLayout frame = (FrameLayout) content;
        if (menu == null || menu.getParent() != frame) {
            menu = new NotebookMenu(activity, page, frame, book, () -> canFloat(frame),
                    () -> actions.guard(this::createFromFloatingMenu),
                    () -> settings.edit().putInt(Notebook.PREF, book.choice()).apply());
            menu.mount();
            int extra = Math.round(140 * activity.getResources().getDisplayMetrics().density);
            rows.setPadding(0, 0, 0, extra);
        }
    }

    private boolean canFloat(FrameLayout frame) {
        return window != null && window == activity.getWindow()
                && (window.getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) != 0
                && !activity.isFinishing() && !activity.isDestroyed()
                && page.isAttachedToWindow() && page.getRootView() == frame.getRootView()
                && displayedFolders != null && move == null && !book.searching();
    }

    private void removeFloatingMenu() {
        displayedFolders = null;
        if (menu != null) {
            NotebookMenu old = menu;
            menu = null;
            old.remove();
            rows.setPadding(0, 0, 0, 0);
        }
    }

    private void createFromFloatingMenu() {
        Reminder.Kind kind = book.createKind();
        int parent = book.parent();
        FolderIndex.Folder folder = null;
        if (parent > 0) {
            FolderIndex current = planner.folderIndex();
            if (displayedFolders == null || !current.contains(parent)
                    || !current.unchangedPath(displayedFolders, parent)) throw new Planner.StaleEdit();
            if (current.root(parent) != FolderIndex.rootOf(kind)) {
                Toast.makeText(activity, R.string.book_fab_folder_kind, Toast.LENGTH_LONG).show();
                return;
            }
            folder = current.get(parent);
        }
        actions.edit(kind, null, folder);
    }

    private void choices() {
        chooser.removeAllViews();
        if (!standalone) inlineChoices();
        if (book.parent() != Notebook.ROOT && book.parent() != Notebook.DIARY) {
            button(chooser, activity.getString(R.string.book_folder_new), () -> dialogs.name(book.parent(), null));
        }
    }

    private void inlineChoices() {
        String current = activity.getString(book.choice() == 0 ? R.string.plan_note : R.string.plan_todo);
        button(chooser, activity.getString(R.string.book_create, current), () -> {
            FolderIndex.Folder folder = book.parent() > 0 ? planner.folderIndex().get(book.parent()) : null;
            actions.edit(book.createKind(), null, folder);
        });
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
