package org.mimikko.launcher.discover;

import android.content.Context;
import android.os.Bundle;
import android.text.InputFilter;
import android.view.LayoutInflater;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

import java.io.IOException;
import java.util.List;
import java.util.function.Predicate;

/** Original Wallpaper search and history, without the unavailable remote index. */
public final class WallpaperSearchPane {
    private static final String SUBMITTED_QUERY = "submitted_query";
    private final Context context;
    private final Predicate<WallpaperSearchPane> active;
    private final Runnable redraw;
    private final WallpaperSearchHistory history;
    private LinearLayout page;
    private LinearLayout historyRows;
    private EditText input;
    private String query;
    private boolean historyFailed;

    public WallpaperSearchPane(Context context, Predicate<WallpaperSearchPane> active, Runnable redraw) {
        this(context, active, redraw, null);
        try {
            // M233 reads on entry even while recent terms remain hidden. Retire an
            // interrupted write now, and read again when the user opens history.
            history.read();
        } catch (IOException | SecurityException unavailable) {
            // History failures are shown only when history is opened or a term is submitted.
        }
    }

    private WallpaperSearchPane(Context context, Predicate<WallpaperSearchPane> active,
            Runnable redraw, String submittedQuery) {
        this.context = context;
        this.active = active;
        this.redraw = redraw;
        this.query = submittedQuery;
        history = new WallpaperSearchHistory(context.getNoBackupFilesDir().toPath());
    }

    /** Reopen this route without entering history or submitting the restored term again. */
    public static WallpaperSearchPane restore(Context context, Predicate<WallpaperSearchPane> active,
            Runnable redraw, Bundle saved) {
        String term = saved.getString(SUBMITTED_QUERY);
        if (term != null && (term.isEmpty() || term.length() > WallpaperSearchHistory.MAX_LENGTH
                || !term.equals(term.trim()))) term = null;
        return new WallpaperSearchPane(context, active, redraw, term);
    }

    /** Search is an empty marker; Results carries only its explicit, bounded submission. */
    public Bundle saveState() {
        Bundle state = new Bundle();
        if (query != null) state.putString(SUBMITTED_QUERY, query);
        return state;
    }

    public int title() {
        return query == null ? R.string.discover_search_wallpapers : R.string.discover_search_results;
    }

    public void render(LinearLayout parent, LinearLayout toolbar, Runnable cancel) {
        LinearLayout current = new LinearLayout(context);
        current.setOrientation(LinearLayout.VERTICAL);
        parent.addView(current);
        page = current;
        input = null;
        historyRows = null;
        if (query != null) {
            label(current, context.getString(R.string.discover_search_match, query));
            label(current, context.getString(R.string.local_wallpaper_search_unavailable));
            if (historyFailed) reportHistoryError(current);
            return;
        }

        View bar = LayoutInflater.from(context).inflate(R.layout.wallpaper_search_toolbar, toolbar, false);
        toolbar.addView(bar);
        EditText entry = bar.findViewById(R.id.wallpaper_toolbar_search_field);
        input = entry;
        entry.setSingleLine(true);
        bar.findViewById(R.id.wallpaper_toolbar_cancel).setOnClickListener(view -> {
            if (owns(current, view)) cancel.run();
        });
        entry.setSaveEnabled(false); // The editor draft is not part of the saved route.
        entry.setImeOptions(EditorInfo.IME_ACTION_SEARCH | EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
        entry.setFilters(new InputFilter[]{new InputFilter.LengthFilter(WallpaperSearchHistory.MAX_LENGTH)});
        Runnable submit = () -> submit(current, entry, entry.getText().toString());
        entry.setOnEditorActionListener((view, action, event) -> {
            if (action != EditorInfo.IME_ACTION_SEARCH || !owns(current, view)) return false;
            submit.run();
            return true;
        });
        button(current, current, context.getString(R.string.discover_search_submit), submit);
        LinearLayout rows = new LinearLayout(context);
        rows.setOrientation(LinearLayout.VERTICAL);
        rows.setVisibility(View.GONE);
        current.addView(rows);
        historyRows = rows;
        entry.setOnClickListener(view -> {
            if (owns(current, view) && rows.getVisibility() != View.VISIBLE) renderHistory(current, rows, entry);
        });
    }

    /** Only explicit navigation into M233 opens the editor. A redraw or restore must not. */
    public void focusOnEntry() {
        LinearLayout current = page;
        EditText field = input;
        if (field == null || !owns(current, field) || !field.requestFocus()) return;
        // Wait until Android can serve this newly attached editor, without claiming another window.
        field.post(() -> {
            if (input != field || !owns(current, field) || !field.isFocused()) return;
            InputMethodManager keyboard = context.getSystemService(InputMethodManager.class);
            if (keyboard != null) keyboard.showSoftInput(field, InputMethodManager.SHOW_IMPLICIT);
        });
    }

    private void renderHistory(LinearLayout current, LinearLayout rows, EditText entry) {
        rows.removeAllViews();
        try {
            List<String> terms = history.read();
            if (terms.isEmpty()) {
                rows.setVisibility(View.GONE);
                return;
            }
            rows.setVisibility(View.VISIBLE);
            label(rows, context.getString(R.string.discover_search_recent));
            for (String term : terms) {
                LinearLayout row = new LinearLayout(context);
                rows.addView(row);
                Button replay = button(current, row, term, () -> submit(current, entry, term));
                replay.setLayoutParams(new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1));
                Button remove = button(current, row, context.getString(R.string.discover_search_remove),
                        () -> changeHistory(current, rows, entry, term));
                remove.setContentDescription(context.getString(R.string.discover_search_remove_item, term));
            }
        } catch (IOException | SecurityException unavailable) {
            rows.setVisibility(View.VISIBLE);
            reportHistoryError(rows);
        }
        button(current, rows, context.getString(R.string.discover_search_clear),
                () -> changeHistory(current, rows, entry, null));
    }

    private void changeHistory(LinearLayout current, LinearLayout rows, EditText entry, String term) {
        try {
            if (term == null) {
                history.clear();
                rows.removeAllViews();
                rows.setVisibility(View.GONE);
            } else {
                history.remove(term);
                renderHistory(current, rows, entry);
            }
        } catch (IOException | SecurityException unavailable) {
            reportHistoryError(rows);
        }
    }

    private void submit(LinearLayout current, EditText entry, String raw) {
        if (!owns(current, entry)) return;
        String term = raw.trim();
        if (term.isEmpty() || term.length() > WallpaperSearchHistory.MAX_LENGTH) return;
        historyFailed = false;
        try {
            history.submit(term);
        } catch (IOException | SecurityException unavailable) {
            // Results must remain available as an honest offline state even if history failed.
            historyFailed = true;
        }
        hideInput();
        query = term;
        redraw.run();
    }

    /** Back from results resets the field; Back with history shown first collapses it. */
    public boolean back() {
        if (query != null) {
            query = null;
            historyFailed = false;
            redraw.run();
            return true;
        }
        if (historyRows != null && historyRows.getVisibility() == View.VISIBLE) {
            historyRows.removeAllViews();
            historyRows.setVisibility(View.GONE);
            return true;
        }
        return false;
    }

    public boolean editing() { return query == null; }

    public void close() {
        hideInput();
        page = null;
        input = null;
        historyRows = null;
        query = null;
        historyFailed = false;
    }

    private void hideInput() {
        if (input == null || !input.isAttachedToWindow()) return;
        InputMethodManager keyboard = context.getSystemService(InputMethodManager.class);
        if (keyboard != null) keyboard.hideSoftInputFromWindow(input.getWindowToken(), 0);
    }

    private boolean owns(LinearLayout current, View control) {
        return page == current && query == null && active.test(this)
                && control.isAttachedToWindow() && control.isShown() && control.hasWindowFocus();
    }

    private Button button(LinearLayout current, LinearLayout parent, CharSequence title, Runnable action) {
        Button button = new Button(context);
        button.setAllCaps(false);
        button.setText(title);
        button.setOnClickListener(view -> {
            if (owns(current, view)) action.run();
        });
        parent.addView(button);
        return button;
    }

    private void reportHistoryError(LinearLayout parent) {
        TextView status = label(parent, context.getString(R.string.local_wallpaper_search_history_error));
        status.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
    }

    private TextView label(LinearLayout parent, CharSequence content) {
        TextView view = new TextView(context);
        view.setText(content);
        parent.addView(view);
        return view;
    }
}
