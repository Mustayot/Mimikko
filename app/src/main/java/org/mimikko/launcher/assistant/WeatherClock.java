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

import java.util.Arrays;
import java.util.Calendar;
import java.util.TimeZone;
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

    private static String bind(Context context, int id) {
        SharedPreferences prefs = store(context);
        String revision = prefs.getString("revision:" + id, null);
        if (revision == null) {
            revision = UUID.randomUUID().toString();
            prefs.edit().putString("revision:" + id, revision)
                    .remove("city:" + id).remove("label:" + id).apply();
        }
        return revision;
    }

    private static Intent picker(Context context, int id, String revision) {
        return new Intent(context, WeatherClockPicker.class)
                .putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, id).putExtra(REVISION, revision);
    }

    /** Called only after Mimikko has obtained Android's binding, possibly before onUpdate. */
    public static Intent configuration(Context context, int id) {
        if (!installed(context, id)) throw new IllegalStateException();
        return picker(context, id, bind(context, id));
    }

    @Override public void onUpdate(Context context, AppWidgetManager manager, int[] ids) {
        for (int id : ids) {
            if (installed(context, id)) render(context, id, bind(context, id));
        }
    }

    /** Only the foreground picker can supply a current, exact city from its own index. */
    static boolean select(Context context, int id, String revision, WeatherCityIndex.City city) {
        if (!current(context, id, revision)) return false;
        String next = UUID.randomUUID().toString();
        store(context).edit().putString("revision:" + id, next)
                .putString("city:" + id, city.name)
                .putString("label:" + id, WeatherCityBrowser.label(city, false)).apply();
        render(context, id, next);
        return true;
    }

    private static void render(Context context, int id, String revision) {
        boolean chinese = "zh".equals(context.getResources().getConfiguration()
                .getLocales().get(0).getLanguage());
        String city = store(context).getString((chinese ? "city:" : "label:") + id, null);
        RemoteViews layout = new RemoteViews(context.getPackageName(), R.layout.weather_clock);
        appearance(layout, nightAt(System.currentTimeMillis(), TimeZone.getDefault()));
        layout.setTextViewText(R.id.weather_clock_city,
                city == null ? context.getString(R.string.weather_select_city) : city);
        PendingIntent picker = PendingIntent.getActivity(context, id, picker(context, id, revision),
                PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_CANCEL_CURRENT);
        layout.setOnClickPendingIntent(R.id.weather_clock_panel, picker);
        AppWidgetManager.getInstance(context).updateAppWidget(id, layout);
    }

    // L3 LauncherWeatherTimePlugin.avF uses the device civil hour, not the selected city.
    static boolean nightAt(long instant, TimeZone zone) {
        Calendar local = Calendar.getInstance(zone);
        local.setTimeInMillis(instant);
        int hour = local.get(Calendar.HOUR_OF_DAY);
        return hour < 8 || hour >= 20;
    }

    private static void appearance(RemoteViews layout, boolean night) {
        layout.setInt(R.id.weather_clock_panel, "setBackgroundResource", night
                ? R.drawable.weather_clock_panel_night : R.drawable.weather_clock_panel);
        int color = night ? 0xffffe72e : 0xff333333;
        for (int label : new int[]{R.id.weather_clock_time, R.id.weather_clock_calendar,
                R.id.weather_clock_weekday, R.id.weather_clock_city, R.id.weather_clock_status}) {
            layout.setTextColor(label, color);
        }
    }

    static void refreshHostedAppearance(Context context, int[] hostIds, boolean night) {
        if (hostIds.length == 0) return;
        AppWidgetManager manager = AppWidgetManager.getInstance(context);
        int[] installed = manager.getAppWidgetIds(new ComponentName(context, WeatherClock.class));
        int[] active = new int[installed.length];
        int count = 0;
        for (int id : installed) {
            for (int hosted : hostIds) {
                if (id > 0 && id == hosted) {
                    active[count++] = id;
                    break;
                }
            }
        }
        if (count == 0) return;
        // Never rebuild the picker PendingIntent or touch the configuration/revision store.
        RemoteViews delta = new RemoteViews(context.getPackageName(), R.layout.weather_clock);
        appearance(delta, night);
        manager.partiallyUpdateAppWidget(Arrays.copyOf(active, count), delta);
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
