package org.mimikko.launcher.planner;

import android.app.Activity;
import android.content.SharedPreferences;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.text.InputFilter;
import android.text.InputType;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;

import org.mimikko.launcher.planner.NotebookRows.Kind;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.function.BooleanSupplier;

/** Ordinary, unlocked entries only. Bound only in a secured window. */
final class NotebookView {
    private final NotebookActions actions;
    private final Activity activity;
    private final Planner planner;
    private final LinearLayout page;
    private final LinearLayout rows;
    private final NotebookRows list;
    private final NotebookIntroduction introduction;
    private final ScrollView scroll;
    private final FrameLayout drawer;
    private final BooleanSupplier ownsDrawer;
    private final Window window;
    private final SharedPreferences settings;
    private final Drawable originalBackground;
    private final NotebookPaperPicker stationery;
    private boolean released;
    private final Notebook book;
    private final NotebookViewport viewport = new NotebookViewport();
    private final NotebookLockIndex.Visit visit = new NotebookLockIndex.Visit();
    private NotebookPinDialog pinPrompt;
    private final FolderDialogs dialogs;
    private FolderMove move;
    private NotebookMenu menu;
    private FolderIndex displayedFolders;
    private TextView heading;
    private EditText searchInput;
    private TextView searchHeading;
    private View emptyRow;

    NotebookView(NotebookActions actions, LinearLayout page) {
        this(actions, page, actions.activity.getWindow(), null, null);
    }

    NotebookView(NotebookActions actions, LinearLayout page, Window window,
            FrameLayout drawer, BooleanSupplier ownsDrawer) {
        this.actions = actions;
        this.activity = actions.activity;
        this.planner = actions.planner;
        this.page = page;
        this.window = window;
        this.drawer = drawer;
        this.ownsDrawer = ownsDrawer;
        dialogs = new FolderDialogs(actions);
        rows = column();
        scroll = new ScrollView(activity);
        scroll.setSaveEnabled(false);
        scroll.setVerticalFadingEdgeEnabled(false);
        scroll.setOverScrollMode(View.OVER_SCROLL_NEVER);
        scroll.addView(rows);
        settings = NotebookPaper.preferences(activity);
        list = new NotebookRows(activity, rows);
        introduction = new NotebookIntroduction(actions, settings);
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
        button.setOnClickListener(v -> actions.guard(() -> {
            if (activeControl(v)) action.run();
        }));
        group.addView(button);
        return button;
    }

    private boolean activeControl(View control) {
        return ownsPage() && control.isAttachedToWindow() && control.isShown()
                && control.hasWindowFocus() && control.isEnabled()
                && control.getRootView() == page.getRootView();
    }

    private int dp(int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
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
        return pinPrompt == null && book.parent() == Notebook.ROOT && !book.searching() && move == null
                && (menu == null || !menu.handlesBack());
    }

    void back() {
        if (pinPrompt != null) {
            pinPrompt.close();
            return;
        }
        if (menu != null && menu.back()) return;
        if (move != null && book.parent() < 0) {
            Toast.makeText(activity, R.string.book_folder_top, Toast.LENGTH_LONG).show();
            return;
        }
        if (book.back(planner.folderIndex())) show();
        else {
            released = true;
            viewport.close();
            visit.close();
            removeFloatingMenu();
            page.setBackground(originalBackground);
            actions.closeNotebook();
        }
    }

    private NotebookViewport.Place place(boolean moving) {
        return new NotebookViewport.Place(book.parent(), book.searchResultFolder(), book.submittedQuery(), moving);
    }

    void show() {
        // The donor's list adapter changes inside one search visit. Do not replace
        // its native input connection, selection or unsubmitted draft on a folder tap.
        boolean sameSearch = book.searching() && searchInput != null && searchHeading != null
                && scroll.getParent() == page && searchInput.isAttachedToWindow();
        if (!sameSearch) retireSearchInput();
        planner.retainNotebookFolder(book.parent(), visit);
        NotebookViewport.Place place = place(move != null);
        int returnY = viewport.enter(place, scroll.getScrollY());
        long presentation = viewport.presentation();
        if (sameSearch) {
            updateHeading(searchHeading);
            scroll.scrollTo(0, 0);
            refresh();
            restoreViewport(place, presentation, returnY);
            return;
        }
        removeFloatingMenu();
        page.removeAllViews();
        LinearLayout bar = new LinearLayout(activity);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        button(bar, activity.getString(R.string.book_back), this::back);
        TextView title = new TextView(activity);
        title.setTextColor(0xff333333);
        title.setTextSize(18);
        title.setSingleLine(true);
        title.setEllipsize(TextUtils.TruncateAt.END);
        title.setPaddingRelative(dp(8), 0, dp(13), 0);
        updateHeading(title);
        bar.addView(title, new LinearLayout.LayoutParams(0, -2, 1));
        if (move == null) bindSearchMode(bar);
        page.addView(bar, -1, -2);
        if (book.searching()) {
            searchHeading = title;
            EditText field = new EditText(activity);
            searchInput = field;
            field.setInputType(InputType.TYPE_CLASS_TEXT);
            field.setImeOptions(EditorInfo.IME_ACTION_SEARCH | EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
            field.setSaveEnabled(false);
            field.setHint(R.string.book_search);
            field.setSingleLine(true);
            field.setTextSize(13);
            field.setTextColor(0xff333333);
            field.setHintTextColor(0x99000000);
            field.setBackgroundResource(R.drawable.notebook_search);
            field.setPaddingRelative(dp(8), dp(6), dp(8), dp(6));
            field.setMinimumHeight(dp(48));
            field.setFilters(new InputFilter[]{new InputFilter.LengthFilter(1024)});
            field.setText(book.submittedQuery());
            field.setSelection(field.length());
            LinearLayout search = new LinearLayout(activity);
            search.setGravity(Gravity.CENTER_VERTICAL);
            search.setPaddingRelative(dp(13), dp(12), dp(13), dp(12));
            search.addView(field, new LinearLayout.LayoutParams(0, -2, 1));
            page.addView(search, -1, -2);
            Runnable submit = () -> {
                if (searchInput != field || !book.searching() || !activeControl(field)) return;
                String query = field.getText().toString();
                if (query.trim().isEmpty()) {
                    // L3 doSearch("") changes the adapter's empty illustration only.
                    // Keep populated rows, the applied query and the browsed folder.
                    if (emptyRow != null && current(emptyRow)) {
                        rows.removeAllViews();
                        emptyRow = list.empty(Kind.PROMPT, R.string.book_search_hint);
                    }
                    return;
                }
                // Searching replaces the rows, not the current toolbar heading.
                book.submit(query);
                viewport.submitted(place(false));
                scroll.scrollTo(0, 0);
                refresh();
            };
            field.setOnEditorActionListener((v, action, event) -> {
                if (action != EditorInfo.IME_ACTION_SEARCH) return false;
                actions.guard(submit);
                return true;
            });
            button(search, activity.getString(R.string.book_search), submit);
        } else if (!book.searching() && move == null) {
            HorizontalScrollView strip = new HorizontalScrollView(activity);
            LinearLayout tools = new LinearLayout(activity);
            strip.addView(tools);
            int parent = book.parent();
            if (parent != Notebook.ROOT && parent != Notebook.DIARY
                    && planner.canOpenNotebookFolder(parent, null)) {
                button(tools, activity.getString(R.string.book_folder_new), () -> dialogs.name(parent, null,
                        () -> ownsPage() && viewport.current(presentation) && book.parent() == parent
                                && !book.searching() && move == null));
            }
            button(tools, activity.getString(R.string.book_paper), stationery::open);
            page.addView(strip, -1, -2);
        }
        page.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
        scroll.scrollTo(0, 0);
        if (move != null) moveBar(move, book.parent());
        refresh();
        restoreViewport(place, presentation, returnY);
    }

    private void updateHeading(TextView title) {
        heading = null;
        if (book.results()) title.setText(R.string.book_search_title);
        else if (book.parent() > 0) heading = title;
        else title.setText(title(book.parent()));
    }

    private void bindSearchMode(LinearLayout bar) {
        if (book.searching()) {
            button(bar, activity.getString(R.string.book_files), () -> {
                book.showFiles();
                show();
            });
        } else button(bar, activity.getString(R.string.book_search), this::startSearch);
    }

    private void startSearch() {
        book.search();
        show();
        EditText input = searchInput;
        if (input == null || !activeControl(input) || !input.requestFocus()) return;
        long opening = viewport.presentation();
        input.post(() -> {
            if (viewport.current(opening)) showSearchKeyboard(input);
        });
    }

    private void showSearchKeyboard(EditText input) {
        if (searchInput != input || !input.hasFocus() || !activeControl(input)) return;
        try {
            InputMethodManager ime = input.getContext().getSystemService(InputMethodManager.class);
            if (ime != null) ime.showSoftInput(input, InputMethodManager.SHOW_IMPLICIT);
        } catch (RuntimeException unavailable) {
            // Search remains usable with a hardware keyboard or a later native tap.
        }
    }

    private void retireSearchInput() {
        EditText old = searchInput;
        searchInput = null;
        searchHeading = null;
        if (old == null || !activeControl(old)) return;
        try {
            InputMethodManager ime = old.getContext().getSystemService(InputMethodManager.class);
            if (ime != null && old.getWindowToken() != null) {
                ime.hideSoftInputFromWindow(old.getWindowToken(), 0);
            }
        } catch (RuntimeException unavailable) {
            // Clearing focus and switching modes must not depend on an IME.
        }
        old.clearFocus();
    }

    private void restoreViewport(NotebookViewport.Place expected, long presentation, int offset) {
        if (offset == 0) return;
        scroll.post(() -> {
            if (ownsPage() && viewport.current(presentation)
                    && expected.equals(place(move != null))) scroll.scrollTo(0, offset);
        });
    }

    private void openEditor(Reminder.Kind kind, Reminder item, FolderIndex.Folder folder) {
        NotebookViewport.Place at = place(false);
        int offset = scroll.getScrollY();
        long presentation = viewport.presentation();
        boolean protectedEditor = item != null ? !planner.noteChallenge(item, null).required.isEmpty()
                : folder != null && !planner.canOpenNotebookFolder(folder.id, null);
        actions.edit(kind, item, folder, protectedEditor ? visit : null, () -> {
            planner.retainNotebookFolder(book.parent(), visit);
            if (!ownsPage() || move != null || !viewport.current(presentation)
                    || !at.equals(place(false))) return;
            refresh();
            restoreViewport(at, presentation, offset);
        });
    }

    // Capture the operation, destination and bar together. Back can revisit the
    // very same folder during one move: an older button must never confirm it.
    private void moveBar(FolderMove operation, int destination) {
        View bar = activity.getLayoutInflater().inflate(R.layout.notebook_move, page, false);
        View cancel = bar.findViewById(R.id.book_move_cancel);
        View here = bar.findViewById(R.id.book_move_here);
        here.setEnabled(operation.destination(destination));
        if (!here.isEnabled()) here.setAlpha(0.5f);
        cancel.setOnClickListener(v -> actions.guard(() -> {
            if (ownsMove(bar, v, operation, destination)) finishMove();
        }));
        here.setOnClickListener(v -> actions.guard(() -> {
            if (ownsMove(bar, v, operation, destination)) commitMove();
        }));
        page.addView(bar);
    }

    private boolean ownsMove(View bar, View action, FolderMove operation, int destination) {
        return bar.getParent() == page && move == operation && book.parent() == destination
                && !book.searching() && activeControl(action);
    }

    private boolean ownsStationery() {
        return !released && move == null && !book.searching() && page.isAttachedToWindow();
    }

    /** Only replace results on a journal event. Never reset the search field or an editor. */
    void refresh() {
        if (released) return;
        FolderIndex current = planner.folderIndex();
        if (book.parent() > 0 && current.contains(book.parent())
                && !planner.canOpenNotebookFolder(book.parent(), visit)) {
            do { book.back(current); }
            while (book.parent() > 0 && !planner.canOpenNotebookFolder(book.parent(), visit));
            show();
            return;
        }
        NotebookPaper.paint(settings, page);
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
        emptyRow = null;
        FolderIndex index = planner.folderIndex();
        if (book.reconcile(index) || (move != null && (!index.unchangedPath(move.opened, book.parent())
                || !index.unchangedPath(move.opened, move.origin)
                || (move.folder != null && !index.current(move.folder))))) {
            finishMove();
            return;
        }
        displayedFolders = index;
        if (heading != null) {
            if (index.contains(book.parent())) heading.setText(index.get(book.parent()).title);
            else {
                // A removed search origin may have reconciled to the category root.
                heading.setText(book.results() ? R.string.book_search_title : title(book.parent()));
                heading = null;
            }
        }
        rows.removeAllViews();
        SimpleDateFormat date = new SimpleDateFormat(activity.getString(R.string.book_date), Locale.getDefault());
        if (!book.searching() && book.parent() == Notebook.ROOT) {
            category(Notebook.MEMOS, Kind.MEMO);
            category(Notebook.CHECKLISTS, Kind.CHECKLIST);
            category(Notebook.DIARY, Kind.DIARY);
            String preset = introduction.title();
            if (preset != null) {
                View row = list.add(Kind.FILE, preset, date.format(new Date(NotebookIntroduction.UPDATED)));
                bind(row, introduction::read, () -> introduction.options(() -> current(row), this::refresh));
            }
            return;
        }
        if (book.results() && book.query().isEmpty()) {
            emptyRow = list.empty(Kind.PROMPT, R.string.book_search_hint);
            return;
        }
        int count = 0;
        for (FolderIndex.Folder folder : planner.folders(book.parent(), book.query(), visit)) {
            if (move != null && (!move.opened.current(folder) || !planner.canOpenNotebookFolder(folder.id, null)
                    || (move.folder != null && folder.id == move.folder.id))) continue;
            folderRow(folder);
            count++;
        }
        for (Notebook.Entry entry : planner.notebook(book.parent(), book.query(), visit)) {
            Reminder item = entry.item;
            // The original move list retains files as context; only the selected file is hidden.
            if (move != null && move.file != null && move.file.id == item.id) continue;
            String updated = entry.updated > 0 ? date.format(new Date(entry.updated)) : "";
            // A typed record's list title can still be the first line or checklist task.
            String label = entry.locked ? activity.getString(R.string.book_locked) : item.text;
            View row = list.add(Kind.FILE, label, entry.locked ? "" : updated);
            count++;
            if (move == null) {
                bind(row, () -> access(row, item, null, () -> openEditor(item.kind, item, null)),
                        () -> dialogs.fileOptions(item, entry.typed, () -> current(row),
                                () -> startMove(null, item), () -> changeLock(row, item, null),
                                entry.locked, planner.canOpenNotebookFolder(book.parent(), null)));
            }
        }
        if (count == 0) {
            emptyRow = book.results() ? list.empty(Kind.MISS, R.string.book_no_results)
                    : list.empty(Kind.EMPTY, R.string.book_empty);
        }
    }

    private void folderRow(FolderIndex.Folder folder) {
        boolean locked = planner.noteFolderLocked(folder);
        View row = list.add(Kind.FOLDER, folder.title, locked ? activity.getString(R.string.book_locked) : count(folder.id));
        bind(row, () -> access(row, null, folder, () -> {
            if (move != null && !move.opened.current(folder)) throw new Planner.StaleEdit();
            book.open(folder);
            show();
        }), () -> dialogs.options(folder, () -> current(row), () -> startMove(folder, null),
                () -> changeLock(row, null, folder), locked, planner.canOpenNotebookFolder(book.parent(), null)));
    }

    private void access(View row, Reminder item, FolderIndex.Folder folder, Runnable accepted) {
        Planner.NoteChallenge request = planner.noteChallenge(item, folder);
        if (visit.admits(request.required)) {
            accepted.run();
            return;
        }
        prompt(row, request, false, ignored -> {
            planner.admitNotebook(request, visit);
            accepted.run();
        });
    }

    private void changeLock(View row, Reminder item, FolderIndex.Folder folder) {
        Planner.NoteChallenge request = planner.noteChallenge(item, folder);
        if (request.locked) {
            prompt(row, request, false, ignored -> planner.unprotectNotebook(request));
        } else if (planner.hasNotebookPin()) {
            planner.protectNotebook(request, visit, null);
        } else {
            prompt(row, request, true, setup -> planner.protectNotebook(request, visit, setup));
        }
    }

    private void prompt(View row, Planner.NoteChallenge request, boolean setup,
            java.util.function.Consumer<char[]> accepted) {
        if (!current(row) || pinPrompt != null) return;
        pinPrompt = new NotebookPinDialog(activity, setup, () -> current(row), pin -> planner.verifyNotebookPin(request, pin),
                pin -> actions.guard(() -> {
                    if (current(row)) accepted.accept(pin);
                }), () -> pinPrompt = null);
    }

    void pauseProtection() {
        if (pinPrompt != null) pinPrompt.close();
        actions.retireProtected(visit);
        visit.reset();
        if (book.parent() > 0 && !planner.canOpenNotebookFolder(book.parent(), null)) rows.removeAllViews();
    }

    private String count(int id) {
        return activity.getString(R.string.book_count, planner.childCount(id));
    }

    private void category(int category, Kind kind) {
        View row = list.add(kind, activity.getString(title(category)), count(category));
        bind(row, () -> {
            book.enter(category);
            show();
        }, null);
    }

    // A journal refresh replaces every child. A detached row must not act on the new list,
    // even when the same window, title, parent or local record ID is still visible.
    private boolean current(View row) {
        return row.getParent() == rows && rows.getParent() == scroll && scroll.getParent() == page
                && row.isAttachedToWindow() && row.getRootView() == page.getRootView() && ownsPage();
    }

    private boolean ownsPage() {
        return !released && page.isAttachedToWindow() && window != null && !activity.isFinishing()
                && !activity.isDestroyed() && window.peekDecorView() == page.getRootView()
                && (window.getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) != 0
                && (drawer == null ? window == activity.getWindow() : ownsDrawer.getAsBoolean());
    }

    private void bind(View row, Runnable open, Runnable options) {
        row.setOnClickListener(v -> actions.guard(() -> {
            if (!current(row) || !book.accept(SystemClock.elapsedRealtime())) return;
            if (menu != null) menu.dismissFromRow();
            open.run();
        }));
        if (options == null || move != null || book.searching()) return;
        row.setOnLongClickListener(v -> {
            actions.guard(() -> {
                if (!current(row)) return;
                if (menu != null) menu.dismissFromRow();
                options.run();
            });
            return true;
        });
    }

    private void startMove(FolderIndex.Folder folder, Reminder file) {
        move = new FolderMove(planner.folderIndex(), book.parent(), folder, file);
        show();
    }

    private void commitMove() {
        if (!move.destination(book.parent())) throw new IllegalArgumentException();
        try {
            if (move.folder == null) planner.moveFile(move.opened, move.file, book.parent());
            else planner.changeFolder(move.opened, move.folder, book.parent(), move.folder.title);
        } catch (Planner.StaleEdit stale) {
            finishMove();
            throw stale;
        }
        finishMove();
    }

    private void finishMove() {
        move = null;
        show();
    }

    private void syncFloatingMenu() {
        // P5's overlay belongs to its sliding frame, never to the launcher's content window.
        View content = drawer;
        if (content == null && window != null) content = window.findViewById(android.R.id.content);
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
        if (released || window == null || activity.isFinishing() || activity.isDestroyed()
                || (window.getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) == 0
                || !page.isAttachedToWindow() || page.getRootView() != frame.getRootView()
                || displayedFolders == null || move != null || book.searching()) return false;
        if (drawer == null) return activity instanceof PlannerActivity && window == activity.getWindow();
        return drawer == frame && window.peekDecorView() == frame.getRootView()
                && ownsDrawer.getAsBoolean();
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
        if (!ownsPage() || !page.hasWindowFocus() || displayedFolders == null
                || move != null || book.searching()) return;
        Reminder.Kind kind = book.createKind();
        int parent = book.parent();
        int destination = FolderIndex.rootOf(kind);
        FolderIndex.Folder folder = null;
        if (parent > 0) {
            FolderIndex current = planner.folderIndex();
            if (!current.contains(parent) || !current.unchangedPath(displayedFolders, parent)
                    || !planner.canOpenNotebookFolder(parent, visit)) throw new Planner.StaleEdit();
            // A different editor starts at its own category root, not in this folder.
            destination = current.forEditor(parent, kind);
            if (destination == parent) folder = current.get(parent);
        } else if (parent != Notebook.ROOT && parent != Notebook.MEMOS
                && parent != Notebook.CHECKLISTS && parent != Notebook.DIARY) {
            return;
        }
        if (folder == null && !planner.canOpenNotebookFolder(destination, null)) {
            throw new Planner.StaleEdit();
        }
        openEditor(kind, null, folder);
    }
}
