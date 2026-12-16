package org.mimikko.launcher.assistant;

import android.app.Activity;
import android.appwidget.AppWidgetManager;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;

import com.android.launcher3.R;

import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/** The M309 picker for one installed P8 instance; Back never mutates the choice. */
public final class WeatherClockPicker extends Activity {
    private static final Executor LOADER = Executors.newSingleThreadExecutor();
    private WeatherCityBrowser browser;
    private WeatherCityIndex index = WeatherCityIndex.fallback();
    private int id;
    private String revision;
    private boolean resumed;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        id = getIntent().getIntExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, 0);
        revision = getIntent().getStringExtra(WeatherClock.REVISION);
        if (!current()) {
            finish();
            return;
        }
        browser = new WeatherCityBrowser(this, index, true, this::select);
        browser.fillWindow();
        View toolbar = getLayoutInflater().inflate(R.layout.weather_clock_toolbar, browser.view, false);
        toolbar.findViewById(R.id.weather_clock_back).setOnClickListener(v -> {
            resumed = false;
            finish();
        });
        browser.view.addView(toolbar, 0);
        setContentView(browser.view);
        Context app = getApplicationContext();
        LOADER.execute(() -> {
            WeatherCityIndex loaded = WeatherCityAsset.load(app);
            runOnUiThread(() -> {
                if (browser == null || !current()) return;
                index = loaded;
                browser.updateIndex(loaded);
            });
        });
    }

    private boolean current() {
        return !isFinishing() && !isDestroyed() && WeatherClock.current(this, id, revision);
    }

    private void select(WeatherCityIndex.City city) {
        if (!resumed || browser == null || !browser.view.isAttachedToWindow()
                || !browser.view.hasWindowFocus() || index.find(city.key) != city) return;
        if (!current()) {
            finish();
            return;
        }
        resumed = false;
        if (WeatherClock.select(this, id, revision, city)) {
            setResult(RESULT_OK, new Intent().putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, id));
        }
        finish();
    }

    @Override protected void onResume() {
        super.onResume();
        resumed = current();
        if (!resumed) finish();
    }

    @Override protected void onPause() {
        resumed = false;
        super.onPause();
    }

    @Override protected void onDestroy() {
        if (browser != null) browser.close();
        browser = null;
        super.onDestroy();
    }
}
