package org.mimikko.launcher.assistant;

import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.View;
import android.view.Window;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.Launcher;
import com.android.launcher3.R;

import java.util.List;

/** A local M309 city-setup path; separate from P9 cards, sample weather and AppWidgetHost. */
final class WeatherSettingsEntry implements View.OnAttachStateChangeListener {
    private static final String PREFS = "service_weather_settings.v1";
    private static final String CITY = "city";
    private final Launcher home;
    private final View page;
    private final Button entry;
    private final SharedPreferences prefs;
    private AlertDialog settings;
    private AlertDialog picker;
    private TextView selectedCity;
    private Button clearCity;
    private boolean disposed;

    WeatherSettingsEntry(Launcher home, View page) {
        this.home = home;
        this.page = page;
        prefs = home.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        entry = page.findViewById(R.id.service_weather_settings);
        if (entry != null) {
            entry.setOnClickListener(this::open);
            page.addOnAttachStateChangeListener(this);
        }
    }

    private boolean attachedHome() {
        return !disposed && page.isAttachedToWindow() && page.isShown()
                && !home.isFinishing() && !home.isDestroyed() && home.isOnCustomContent()
                && home.getWorkspace().getCurrentPage() == home.getWorkspace().getNextPage();
    }

    private static boolean windowOwnsInput(AlertDialog window) {
        if (window == null || !window.isShowing()) return false;
        Window nativeWindow = window.getWindow();
        return nativeWindow != null && nativeWindow.getDecorView().hasWindowFocus();
    }

    private void open(View from) {
        if (from != entry || !attachedHome() || !page.hasWindowFocus() || settings != null) return;
        LinearLayout body = column();
        selectedCity = text(body, "");
        text(body, home.getText(R.string.weather_settings_unavailable));
        Button select = button(body, R.string.weather_select_city);
        clearCity = button(body, R.string.weather_clear_city);
        boolean returnFocus = entry.hasFocus() && !entry.isInTouchMode();
        AlertDialog owner = new AlertDialog.Builder(home).setTitle(R.string.weather_settings_title)
                .setView(scroll(body)).setPositiveButton(android.R.string.ok, null).create();
        settings = owner;
        select.setOnClickListener(v -> openPicker(owner));
        clearCity.setOnClickListener(v -> clearSelection(owner));
        owner.setOnDismissListener(d -> {
            if (settings != owner) return;
            close();
            if (returnFocus) page.post(() -> {
                if (settings == null && attachedHome() && page.hasWindowFocus()) entry.requestFocus();
            });
        });
        refreshSummary();
        owner.show();
    }

    private WeatherCities selected() {
        try {
            return WeatherCities.read(prefs.getString(CITY, null));
        } catch (ClassCastException invalidPreference) {
            return null;
        }
    }

    private void clearSelection(AlertDialog owner) {
        if (!attachedHome() || settings != owner || picker != null || !windowOwnsInput(owner)
                || selected() == null) return;
        prefs.edit().remove(CITY).apply();
        refreshSummary();
    }

    private void refreshSummary() {
        WeatherCities city = selected();
        selectedCity.setText(city == null ? home.getText(R.string.weather_city_unset)
                : home.getString(R.string.weather_city_saved, label(city)));
        clearCity.setEnabled(city != null);
    }

    private void openPicker(AlertDialog parent) {
        if (!attachedHome() || settings != parent || picker != null || !windowOwnsInput(parent)) return;
        LinearLayout body = column();
        LinearLayout search = new LinearLayout(home);
        search.setOrientation(LinearLayout.HORIZONTAL);
        EditText query = new EditText(home);
        query.setId(R.id.weather_city_search);
        query.setSingleLine(true);
        query.setSaveEnabled(false);
        query.setHint(R.string.weather_city_search_hint);
        search.addView(query, new LinearLayout.LayoutParams(0, -2, 1f));
        Button clear = new Button(home);
        clear.setId(R.id.weather_city_clear_query);
        clear.setText(R.string.weather_city_clear_query);
        clear.setMinHeight(dp(48));
        search.addView(clear, new LinearLayout.LayoutParams(-2, -2));
        body.addView(search);
        LinearLayout results = new LinearLayout(home);
        results.setOrientation(LinearLayout.VERTICAL);
        body.addView(results);
        AlertDialog child = new AlertDialog.Builder(home).setTitle(R.string.weather_select_city)
                .setView(scroll(body)).setNegativeButton(android.R.string.cancel, null).create();
        picker = child;
        clear.setOnClickListener(v -> {
            if (picker == child && windowOwnsInput(child)) query.setText("");
        });
        child.setOnDismissListener(d -> {
            if (picker == child) picker = null;
        });
        query.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {}
            @Override public void afterTextChanged(Editable s) {
                if (picker == child) renderCities(parent, child, results, clear, s.toString());
            }
        });
        renderCities(parent, child, results, clear, "");
        if (child.getWindow() != null) {
            child.getWindow().setSoftInputMode(android.view.WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_HIDDEN);
        }
        child.show();
    }

    private void renderCities(AlertDialog parent, AlertDialog child, LinearLayout body, Button clear,
            String query) {
        body.removeAllViews();
        clear.setVisibility(query.isEmpty() ? View.GONE : View.VISIBLE);
        boolean browse = query.trim().isEmpty();
        if (browse) {
            text(body, home.getText(R.string.weather_location_unavailable));
            text(body, home.getText(R.string.weather_city_hot));
        }
        List<WeatherCities> choices = WeatherCities.search(query);
        if (choices.isEmpty()) {
            text(body, home.getText(R.string.weather_city_empty));
            return;
        }
        // Original HotCityGridAdapter uses 3 columns. Stack on small/scaled windows;
        // source search results stay ordinary rows.
        android.content.res.Configuration config = home.getResources().getConfiguration();
        int columns = browse && config.screenWidthDp >= 360 && config.fontScale <= 1.3f ? 3 : 1;
        LinearLayout row = null;
        int used = 0;
        for (WeatherCities city : choices) {
            if (row == null || used == columns) {
                row = new LinearLayout(home);
                row.setOrientation(LinearLayout.HORIZONTAL);
                body.addView(row, new LinearLayout.LayoutParams(-1, -2));
                used = 0;
            }
            Button button = new Button(home);
            button.setAllCaps(false);
            button.setText(label(city));
            button.setMinHeight(dp(48));
            button.setOnClickListener(v -> choose(parent, child, city));
            row.addView(button, new LinearLayout.LayoutParams(0, -2, 1f));
            used++;
        }
    }

    private void choose(AlertDialog parent, AlertDialog child, WeatherCities city) {
        if (!attachedHome() || settings != parent || picker != child || !parent.isShowing()
                || !windowOwnsInput(child) || city == null) return;
        if (city != selected()) prefs.edit().putString(CITY, city.key).apply();
        refreshSummary();
        child.dismiss();
    }

    private CharSequence label(WeatherCities city) {
        return "zh".equals(home.getResources().getConfiguration().getLocales().get(0).getLanguage())
                ? city.name : city.romanized;
    }

    private ScrollView scroll(LinearLayout content) {
        ScrollView view = new ScrollView(home);
        view.addView(content);
        return view;
    }

    private LinearLayout column() {
        LinearLayout layout = new LinearLayout(home);
        layout.setOrientation(LinearLayout.VERTICAL);
        int inset = dp(16);
        layout.setPadding(inset, inset, inset, inset);
        return layout;
    }

    private TextView text(LinearLayout body, CharSequence label) {
        TextView line = new TextView(home);
        line.setText(label);
        line.setPadding(0, dp(6), 0, dp(6));
        body.addView(line, new LinearLayout.LayoutParams(-1, -2));
        return line;
    }

    private Button button(LinearLayout body, int title) {
        Button control = new Button(home);
        control.setText(title);
        control.setAllCaps(false);
        control.setMinHeight(dp(48));
        body.addView(control, new LinearLayout.LayoutParams(-1, -2));
        return control;
    }

    private int dp(int dp) {
        return Math.round(dp * home.getResources().getDisplayMetrics().density);
    }

    private void close() {
        AlertDialog child = picker;
        AlertDialog parent = settings;
        picker = null;
        settings = null;
        selectedCity = null;
        clearCity = null;
        if (child != null) child.dismiss();
        if (parent != null) parent.dismiss();
    }

    @Override public void onViewAttachedToWindow(View view) {}
    @Override public void onViewDetachedFromWindow(View view) { close(); }

    void dispose() {
        if (disposed) return;
        disposed = true;
        page.removeOnAttachStateChangeListener(this);
        if (entry != null) entry.setOnClickListener(null);
        close();
    }
}
