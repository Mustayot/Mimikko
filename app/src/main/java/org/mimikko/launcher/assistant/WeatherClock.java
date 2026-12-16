package org.mimikko.launcher.assistant;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.widget.RemoteViews;

import com.android.launcher3.R;

import java.util.UUID;

/** App-owned P8 clock. Each installed instance, not the service page, owns a city. */
public final class WeatherClock extends AppWidgetProvider {
    static final String REVISION = "weather_clock_revision";
    private static final String PREFERENCES = "weather_clock.v1";

    private static SharedPreferences store(Context context) {
        return context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE);
    }

    private static boolean installed(Context context, int id) {
        if (id <= 0) return false;
        int[] ids = AppWidgetManager.getInstance(context)
                .getAppWidgetIds(new ComponentName(context, WeatherClock.class));
        for (int current : ids) if (current == id) return true;
        return false;
    }

    static boolean current(Context context, int id, String revision) {
        return revision != null && installed(context, id)
                && revision.equals(store(context).getString("revision:" + id, null));
    }

    @Override public void onUpdate(Context context, AppWidgetManager manager, int[] ids) {
        for (int id : ids) {
            if (!installed(context, id)) continue;
            SharedPreferences prefs = store(context);
            String revision = prefs.getString("revision:" + id, null);
            if (revision == null) {
                revision = UUID.randomUUID().toString();
                prefs.edit().putString("revision:" + id, revision)
                        .remove("city:" + id).remove("label:" + id).apply();
            }
            render(context, id, revision);
        }
    }

    /** Only the foreground picker can supply a current, exact city from its own index. */
    static void select(Context context, int id, String revision, WeatherCityIndex.City city) {
        if (!current(context, id, revision)) return;
        String next = UUID.randomUUID().toString();
        store(context).edit().putString("revision:" + id, next)
                .putString("city:" + id, city.name)
                .putString("label:" + id, WeatherCityBrowser.label(city, false)).apply();
        render(context, id, next);
    }

    private static void render(Context context, int id, String revision) {
        boolean chinese = "zh".equals(context.getResources().getConfiguration()
                .getLocales().get(0).getLanguage());
        String city = store(context).getString((chinese ? "city:" : "label:") + id, null);
        RemoteViews layout = new RemoteViews(context.getPackageName(), R.layout.weather_clock);
        layout.setTextViewText(R.id.weather_clock_city,
                city == null ? context.getString(R.string.weather_select_city) : city);
        Intent edit = new Intent(context, WeatherClockPicker.class)
                .putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, id).putExtra(REVISION, revision);
        PendingIntent picker = PendingIntent.getActivity(context, id, edit,
                PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_CANCEL_CURRENT);
        layout.setOnClickPendingIntent(R.id.weather_clock_panel, picker);
        AppWidgetManager.getInstance(context).updateAppWidget(id, layout);
    }

    @Override public void onDeleted(Context context, int[] ids) {
        SharedPreferences.Editor edit = store(context).edit();
        for (int id : ids) {
            edit.remove("revision:" + id).remove("city:" + id).remove("label:" + id);
        }
        edit.apply();
    }

    @Override public void onDisabled(Context context) {
        store(context).edit().clear().apply();
    }
}
