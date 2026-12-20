package org.mimikko.launcher.assistant;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Build;
import android.os.Parcelable;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.function.Consumer;

/** Local M309 browse/search surface; each picker instance owns its query and exact rows. */
final class WeatherCityBrowser {
    private final Context context;
    private final Consumer<WeatherCityIndex.City> select;
    final LinearLayout view;
    private final EditText query;
    private final Button clear;
    private final TextView status;
    private final TextView empty;
    private final HorizontalScrollView letters;
    private final LinearLayout letterStrip;
    private final LinearLayout popular;
    private final ListView list;
    private final ListView searchList;
    private final Rows rows = new Rows();
    private final Rows results = new Rows();
    private final LinearLayout viewport;
    private final WeatherCityRail rail;
    private boolean fullScreen;
    private WeatherCityIndex index;
    private boolean loading;
    private boolean active = true;
    private final boolean chinese;

    WeatherCityBrowser(Context context, WeatherCityIndex index, boolean loading,
            Consumer<WeatherCityIndex.City> select) {
        this.context = context;
        this.select = select;
        this.index = index;
        this.loading = loading;
        Configuration config = context.getResources().getConfiguration();
        chinese = "zh".equals(config.getLocales().get(0).getLanguage());
        int pad = dp(16);
        view = column();
        view.setPadding(pad, pad, pad, 0);
        LinearLayout search = new LinearLayout(context);
        search.setOrientation(LinearLayout.HORIZONTAL);
        query = new EditText(context);
        query.setId(R.id.weather_city_search);
        query.setSingleLine(true);
        query.setSaveEnabled(false);
        query.setHint(R.string.weather_city_search_hint);
        search.addView(query, new LinearLayout.LayoutParams(0, -2, 1f));
        clear = button(R.string.weather_city_clear_query);
        clear.setId(R.id.weather_city_clear_query);
        search.addView(clear, new LinearLayout.LayoutParams(-2, -2));
        view.addView(search);
        status = new TextView(context);
        view.addView(status);
        letterStrip = new LinearLayout(context);
        letters = new HorizontalScrollView(context);
        letters.setFillViewport(false);
        letters.addView(letterStrip);
        viewport = column();
        view.addView(viewport, new LinearLayout.LayoutParams(-1,
                dp(Math.min(410, Math.max(120, config.screenHeightDp / 2)))));
        viewport.addView(letters);
        FrameLayout surface = new FrameLayout(context);
        viewport.addView(surface, new LinearLayout.LayoutParams(-1, 0, 1f));
        empty = new TextView(context);
        empty.setText(R.string.weather_city_empty);
        empty.setPadding(0, dp(12), 0, dp(12));
        list = new ListView(context);
        list.setSaveEnabled(false);
        TextView location = new TextView(context);
        location.setText(R.string.weather_location_unavailable);
        list.addHeaderView(location, null, false);
        popular = column();
        list.addHeaderView(popular, null, false);
        list.setItemsCanFocus(true);
        list.setAdapter(rows);
        surface.addView(list);

        TextView overlay = new TextView(context);
        rail = new WeatherCityRail(context, overlay, this::scrub);
        surface.addView(overlay, new FrameLayout.LayoutParams(dp(120), dp(120), Gravity.CENTER));
        surface.addView(rail, new FrameLayout.LayoutParams(dp(36), -1, Gravity.END));
        viewport.addOnLayoutChangeListener((v, l, t, r, b, ol, ot, or, ob) -> updateNavigation());
        searchList = new ListView(context);
        searchList.setSaveEnabled(false);
        searchList.setAdapter(results);
        surface.addView(searchList);
        surface.addView(empty);
        for (ListView owner : new ListView[]{list, searchList}) {
            owner.setOnItemClickListener((parent, item, position, id) -> choose(owner, item, position));
        }
        clear.setOnClickListener(v -> {
            if (active && view.hasWindowFocus()) {
                query.requestFocus();
                query.setText("");
            }
        });
        query.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {}
            @Override public void afterTextChanged(Editable s) { if (active) renderQuery(); }
        });
        populateBrowse();
        renderQuery();
    }

    /** The full-screen widget route has no dialog to size against. */
    void fillWindow() {
        fullScreen = true;
        viewport.setLayoutParams(new LinearLayout.LayoutParams(-1, 0, 1f));
        view.setFitsSystemWindows(true);
    }

    // Kept only across configuration recreation. The two native lists save independently:
    // searching obscures the browse list, it does not replace its scroll anchor.
    static final class Visit {
        final WeatherCityIndex index;
        final boolean loading;
        final String text;
        final int start, end;
        final Parcelable browseState, resultState;

        Visit(WeatherCityBrowser owner) {
            index = owner.index;
            loading = owner.loading;
            text = owner.query.getText().toString();
            start = owner.query.getSelectionStart();
            end = owner.query.getSelectionEnd();
            browseState = owner.list.onSaveInstanceState();
            resultState = owner.searchList.onSaveInstanceState();
        }
    }

    Visit retainVisit() {
        return active && fullScreen ? new Visit(this) : null;
    }

    void restoreVisit(Visit visit) {
        if (!active || !fullScreen || visit.index != index) return;
        query.setText(visit.text); // bind the new result adapter before restoring its anchor
        if (visit.start >= 0 && visit.end >= 0) {
            query.setSelection(Math.min(visit.start, visit.text.length()),
                    Math.min(visit.end, visit.text.length()));
        }
        if (visit.browseState != null) list.onRestoreInstanceState(visit.browseState);
        if (visit.resultState != null) searchList.onRestoreInstanceState(visit.resultState);
    }

    void updateIndex(WeatherCityIndex resolved) {
        if (!active) return;
        index = resolved;
        loading = false;
        populateBrowse();
        renderQuery();
    }

    void close() {
        active = false;
        rail.cancel();
        list.setOnItemClickListener(null);
        searchList.setOnItemClickListener(null);
    }

    private void choose(ListView owner, View item, int position) {
        if (!active || !view.hasWindowFocus() || !owner.isShown()
                || owner != (browsing() ? list : searchList)
                || position < 0 || position >= owner.getCount() || item == null) return;
        Object current = owner.getItemAtPosition(position);
        if (current instanceof WeatherCityIndex.City && item.getTag() == current) {
            select.accept((WeatherCityIndex.City) current);
        }
    }

    private void populateBrowse() {
        popular.removeAllViews();
        rows.showSections = true;
        rows.source = index.all();
        rows.notifyDataSetChanged();
        TextView title = new TextView(context);
        title.setText(R.string.weather_city_hot);
        heading(title);
        popular.addView(title);
        Configuration config = context.getResources().getConfiguration();
        int columns = config.screenWidthDp >= 360 && config.fontScale <= 1.3f ? 3 : 1;
        LinearLayout row = null;
        int used = 0;
        for (WeatherCityIndex.City city : index.popular()) {
            if (row == null || used == columns) {
                row = new LinearLayout(context);
                popular.addView(row, new LinearLayout.LayoutParams(-1, -2));
                used = 0;
            }
            Button entry = button(0);
            entry.setText(label(city, chinese));
            entry.setOnClickListener(v -> {
                if (active && browsing() && v.isShown() && view.hasWindowFocus()
                        && index.find(city.key) == city) select.accept(city);
            });
            row.addView(entry, new LinearLayout.LayoutParams(0, -2, 1f));
            used++;
        }
        letterStrip.removeAllViews();
        for (char letter : index.letters()) {
            Button jump = button(0);
            jump.setText(String.valueOf(letter));
            jump.setContentDescription(context.getString(R.string.weather_city_jump_letter, letter));
            letterStrip.addView(jump, new LinearLayout.LayoutParams(dp(48), -2));
            jump.setOnClickListener(v -> {
                if (v.isShown()) jump(letter);
            });
        }
    }

    private void updateNavigation() {
        if (!active) return;
        boolean indexed = browsing() && index.isComplete();
        boolean vertical = indexed && fullScreen && rail.fits(viewport.getHeight(), dp(36));
        if (!vertical) rail.cancel();
        rail.setVisibility(vertical ? View.VISIBLE : View.GONE);
        letters.setVisibility(indexed && !vertical ? View.VISIBLE : View.GONE);
        if (!browsing()) return; // Do not reflow the underlying list while searching.
        int inset = vertical ? dp(36) : 0;
        if (list.getPaddingEnd() != inset) list.setPaddingRelative(0, 0, inset, 0);
    }

    private void scrub(int slot) {
        if (!active || !view.hasWindowFocus() || !browsing() || !index.isComplete()
                || !rail.isShown() || slot < 0 || slot >= 28) return;
        if (slot < 2) list.setSelectionFromTop(slot, 0);
        else jump((char) ('A' + slot - 2));
    }

    private void jump(char letter) {
        if (!active || !view.hasWindowFocus() || !browsing()) return;
        int section = index.section(letter);
        if (section >= 0 && section < rows.getCount()) {
            list.setSelectionFromTop(section + list.getHeaderViewsCount(), 0);
        }
    }

    private boolean browsing() { return query.getText().toString().trim().isEmpty(); }

    private void renderQuery() {
        String text = query.getText().toString();
        boolean browse = browsing();
        clear.setVisibility(text.isEmpty() ? View.GONE : View.VISIBLE);
        updateNavigation();
        // Keep the actual browse list mounted, preserving both its row and pixel offset.
        list.setVisibility(browse ? View.VISIBLE : View.INVISIBLE);
        list.setId(browse ? R.id.weather_city_results : View.NO_ID);
        searchList.setId(browse ? View.NO_ID : R.id.weather_city_results);
        searchList.setVisibility(browse ? View.GONE : View.VISIBLE);

        status.setVisibility(index.isComplete() ? View.GONE : View.VISIBLE);
        status.setText(loading ? R.string.weather_city_index_loading : R.string.weather_city_index_unavailable);
        results.source = browse ? Collections.emptyList() : index.search(text);
        results.notifyDataSetChanged();
        empty.setVisibility(!browse && results.source.isEmpty() && !loading ? View.VISIBLE : View.GONE);
        searchList.setSelection(0);
    }

    static String label(WeatherCityIndex.City city, boolean chinese) {
        if (chinese) return city.name;
        return city.pinyin.substring(0, 1).toUpperCase(Locale.ROOT) + city.pinyin.substring(1);
    }

    private LinearLayout column() {
        LinearLayout layout = new LinearLayout(context);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }

    private Button button(int text) {
        Button result = new Button(context);
        if (text != 0) result.setText(text);
        result.setAllCaps(false);
        result.setMinHeight(dp(48));
        return result;
    }

    private static void heading(TextView text) {
        if (Build.VERSION.SDK_INT >= 28) text.setAccessibilityHeading(true);
    }

    private int dp(int value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }

    private final class Rows extends BaseAdapter {
        List<WeatherCityIndex.City> source = Collections.emptyList();
        boolean showSections;
        @Override public int getCount() { return source.size(); }
        @Override public WeatherCityIndex.City getItem(int position) { return source.get(position); }
        @Override public long getItemId(int position) { return position; }

        @Override public View getView(int position, View recycled, ViewGroup parent) {
            LinearLayout row = recycled == null ? column() : (LinearLayout) recycled;
            if (recycled == null) {
                TextView section = new TextView(context);
                heading(section);
                row.addView(section);
                TextView name = new TextView(context);
                name.setMinHeight(dp(48));
                name.setGravity(android.view.Gravity.CENTER_VERTICAL);
                row.addView(name);
            }
            WeatherCityIndex.City city = getItem(position);
            char letter = Character.toUpperCase(city.pinyin.charAt(0));
            boolean first = showSections && index.section(letter) == position;
            TextView section = (TextView) row.getChildAt(0);
            section.setVisibility(first ? View.VISIBLE : View.GONE);
            section.setText(first ? String.valueOf(letter) : "");
            ((TextView) row.getChildAt(1)).setText(label(city, chinese));
            row.setTag(city);
            return row;
        }
    }
}
