package org.mimikko.launcher.assistant;

import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.Window;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.Launcher;
import com.android.launcher3.R;

import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/** A local M309 city-setup path; separate from P9 cards, sample weather and AppWidgetHost. */
final class WeatherSettingsEntry implements View.OnAttachStateChangeListener {
    private static final String PREFS = "service_weather_settings.v1";
    private static final String CITY = "city";
    private static final Executor INDEX_LOADER = Executors.newSingleThreadExecutor();
    private final Launcher home;
    private final View page;
    private final Button entry;
    private final SharedPreferences prefs;
    private AlertDialog settings;
    private AlertDialog picker;
    private WeatherCityBrowser browser;
    private WeatherCityIndex index = WeatherCityIndex.fallback();
    private boolean indexRequested;
    private boolean indexReady;
    private long settingsEpoch;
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
        settingsEpoch++;
        select.setOnClickListener(v -> openPicker(owner));
        clearCity.setOnClickListener(v -> clearSelection(owner));
        owner.setOnDismissListener(d -> {
            if (settings != owner) return;
            close();
            long retired = settingsEpoch;
            if (returnFocus) page.post(() -> {
                if (retired == settingsEpoch && settings == null && attachedHome()
                        && page.hasWindowFocus() && page.getRootView().findFocus() == null) {
                    entry.requestFocus();
                }
            });
        });
        refreshSummary();
        owner.show();
        loadIndex();
    }

    private void loadIndex() {
        if (indexRequested) return;
        indexRequested = true;
        Context app = home.getApplicationContext();
        Handler main = new Handler(Looper.getMainLooper());
        INDEX_LOADER.execute(() -> {
            WeatherCityIndex resolved = WeatherCityAsset.loadWeather(app);
            main.post(() -> applyIndex(resolved));
        });
    }

    private void applyIndex(WeatherCityIndex resolved) {
        if (disposed) return;
        index = resolved;
        indexReady = true;
        if (!attachedHome() || settings == null || !settings.isShowing()) return;
        refreshSummary();
        if (browser != null && picker != null && picker.isShowing()) browser.updateIndex(resolved);
    }

    private String savedKey() {
        try {
            return prefs.getString(CITY, null);
        } catch (ClassCastException invalidPreference) {
            return null;
        }
    }

    private WeatherCityIndex.City selected() {
        return index.find(savedKey());
    }

    private void clearSelection(AlertDialog owner) {
        if (!attachedHome() || settings != owner || picker != null || !windowOwnsInput(owner)
                || (selected() == null && (!indexReady || !index.isUnavailableKey(savedKey())))) return;
        prefs.edit().remove(CITY).apply();
        refreshSummary();
    }

    private void refreshSummary() {
        WeatherCityIndex.City city = selected();
        boolean unavailable = city == null && index.isUnavailableKey(savedKey());
        if (city != null) {
            boolean chinese = "zh".equals(
                    home.getResources().getConfiguration().getLocales().get(0).getLanguage());
            selectedCity.setText(home.getString(R.string.weather_city_saved,
                    WeatherCityBrowser.label(city, chinese)));
        } else if (unavailable) {
            selectedCity.setText(home.getText(indexReady ? R.string.weather_city_saved_unavailable
                    : R.string.weather_city_index_loading));
        } else {
            selectedCity.setText(home.getText(R.string.weather_city_unset));
        }
        clearCity.setEnabled(city != null || (unavailable && indexReady));
    }

    private void openPicker(AlertDialog parent) {
        if (!attachedHome() || settings != parent || picker != null || !windowOwnsInput(parent)) return;
        AlertDialog child = new AlertDialog.Builder(home).setTitle(R.string.weather_select_city)
                .setNegativeButton(android.R.string.cancel, null).create();
        WeatherCityBrowser content = new WeatherCityBrowser(home, index, !indexReady,
                city -> choose(parent, child, city));
        child.setView(content.view);
        picker = child;
        browser = content;
        child.setOnDismissListener(d -> {
            if (picker == child) {
                content.close();
                browser = null;
                picker = null;
            }
        });
        if (child.getWindow() != null) {
            child.getWindow().setSoftInputMode(android.view.WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_HIDDEN);
        }
        child.show();
    }

    private void choose(AlertDialog parent, AlertDialog child, WeatherCityIndex.City city) {
        if (!attachedHome() || settings != parent || picker != child || !parent.isShowing()
                || !windowOwnsInput(child) || city == null || index.find(city.key) != city) return;
        if (city != selected()) prefs.edit().putString(CITY, city.key).apply();
        refreshSummary();
        child.dismiss();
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
        settingsEpoch++;
        if (browser != null) browser.close();
        browser = null;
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
