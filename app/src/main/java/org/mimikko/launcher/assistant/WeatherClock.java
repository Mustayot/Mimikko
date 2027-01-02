package org.mimikko.launcher.assistant;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.os.Bundle;
import android.view.View;
import android.widget.RemoteViews;

import com.android.launcher3.R;

import java.util.Arrays;
import java.util.Calendar;
import java.util.TimeZone;
import java.util.UUID;

/** App-owned P8 Weather and Weather Bottle widgets. Each installed variant and instance owns its own city. */
public class WeatherClock extends AppWidgetProvider {
    public static final int HORIZONTAL_MIN_COLUMNS = 4;
    static final String REVISION = "weather_clock_revision";
    private enum Form {
        HORIZONTAL(WeatherClock.class, "weather_clock.v1", R.layout.weather_clock,
                R.id.weather_clock_panel, 0),
        TALL(TallWeatherClock.class, "weather_clock.tall.v1", R.layout.weather_clock_tall,
                R.id.weather_clock_city, 1),
        BOTTLE_IN(BottleInWeather.class, "weather_bottle.in.v1", R.layout.weather_bottle_in,
                R.id.weather_bottle_panel, 2),
        BOTTLE_OUT(BottleOutWeather.class, "weather_bottle.out.v1", R.layout.weather_bottle_out,
                R.id.weather_bottle_panel, 1);

        final Class<? extends WeatherClock> receiver;
        final String storage;
        final int layout, pickerView, fixedSpanX;

        Form(Class<? extends WeatherClock> receiver, String storage, int layout,
                int pickerView, int fixedSpanX) {
            this.receiver = receiver;
            this.storage = storage;
            this.layout = layout;
            this.pickerView = pickerView;
            this.fixedSpanX = fixedSpanX;
        }

        ComponentName component(Context context) {
            return new ComponentName(context, receiver);
        }

        SharedPreferences store(Context context) {
            return context.getSharedPreferences(storage, Context.MODE_PRIVATE);
        }
    }

    private static Form providerForm(Context context, ComponentName provider) {
        for (Form form : Form.values()) {
            if (form.component(context).equals(provider)) return form;
        }
        return null;
    }

    /** Zero leaves the inherited Android widget sizing in charge. */
    public static int fixedProviderSpanX(Context context, ComponentName provider) {
        Form form = providerForm(context, provider);
        return form == null ? 0 : form.fixedSpanX;
    }

    public static boolean isHorizontalProvider(Context context, ComponentName provider) {
        return Form.HORIZONTAL.component(context).equals(provider);
    }

    public static boolean isLocalProvider(Context context, ComponentName provider) {
        return providerForm(context, provider) != null;
    }

    private Form receiverForm() {
        for (Form form : Form.values()) {
            if (form.receiver == getClass()) return form;
        }
        throw new IllegalStateException("Unknown Weather widget receiver");
    }

    private static Form installedForm(Context context, int id) {
        if (id <= 0) return null;
        AppWidgetManager manager = AppWidgetManager.getInstance(context);
        Form found = null;
        for (Form form : Form.values()) {
            for (int current : manager.getAppWidgetIds(form.component(context))) {
                if (id != current) continue;
                if (found != null && found != form) return null;
                found = form;
                break;
            }
        }
        return found;
    }

    static boolean current(Context context, int id, String revision) {
        return current(context, id, revision, installedForm(context, id));
    }

    private static boolean current(Context context, int id, String revision, Form form) {
        return revision != null && form != null
                && revision.equals(form.store(context).getString("revision:" + id, null));
    }

    private static String bind(Context context, int id, Form form) {
        SharedPreferences prefs = form.store(context);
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
        Form form = installedForm(context, id);
        if (form == null) throw new IllegalStateException();
        return picker(context, id, bind(context, id, form));
    }

    @Override public void onUpdate(Context context, AppWidgetManager manager, int[] ids) {
        Form form = receiverForm();
        for (int id : ids) {
            if (installedForm(context, id) == form) render(context, id, bind(context, id, form), form);
        }
    }

    @Override public void onAppWidgetOptionsChanged(Context context, AppWidgetManager manager,
            int id, Bundle options) {
        Form form = receiverForm();
        if ((form != Form.HORIZONTAL && form != Form.TALL) || installedForm(context, id) != form) return;
        String revision = form.store(context).getString("revision:" + id, null);
        if (current(context, id, revision, form)) render(context, id, revision, form, options, true);
    }

    /** Only the foreground picker can supply a current, exact city from its own index. */
    static boolean select(Context context, int id, String revision, WeatherCityIndex.City city) {
        Form form = installedForm(context, id);
        if (!current(context, id, revision, form)) return false;
        String next = UUID.randomUUID().toString();
        form.store(context).edit().putString("revision:" + id, next)
                .putString("city:" + id, city.name)
                .putString("label:" + id, WeatherCityBrowser.label(city, false)).apply();
        render(context, id, next, form);
        return true;
    }

    private static void render(Context context, int id, String revision, Form form) {
        render(context, id, revision, form, AppWidgetManager.getInstance(context).getAppWidgetOptions(id), false);
    }

    private static void render(Context context, int id, String revision, Form form, Bundle options,
            boolean preservePicker) {
        boolean chinese = "zh".equals(context.getResources().getConfiguration()
                .getLocales().get(0).getLanguage());
        String city = form.store(context).getString((chinese ? "city:" : "label:") + id, null);
        String label = city == null ? context.getString(R.string.weather_select_city) : city;
        boolean decorated = (form == Form.HORIZONTAL || form == Form.TALL)
                && WeatherClockDecoration.fits(context, options, form == Form.TALL, label);
        RemoteViews layout = new RemoteViews(context.getPackageName(),
                form == Form.TALL && decorated ? R.layout.weather_clock_tall_art : form.layout);
        if (form == Form.HORIZONTAL) {
            appearance(layout, nightAt(System.currentTimeMillis(), TimeZone.getDefault()));
            Bitmap landscape = decorated ? WeatherClockDecoration.landscape(context) : null;
            if (landscape != null)
                layout.setImageViewBitmap(R.id.weather_clock_decoration, landscape);
            int pad = WeatherClockDecoration.panelPadding(context);
            layout.setViewPadding(R.id.weather_clock_panel, pad, 0, landscape != null ? 0 : pad, 0);
            layout.setViewVisibility(R.id.weather_clock_decoration, landscape != null ? View.VISIBLE : View.GONE);
        }
        layout.setTextViewText(R.id.weather_clock_city, label);
        Intent route = picker(context, id, revision);
        PendingIntent picker = preservePicker ? PendingIntent.getActivity(context, id, route,
                PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_NO_CREATE) : null;
        if (picker == null) picker = PendingIntent.getActivity(context, id, route,
                PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_CANCEL_CURRENT);
        layout.setOnClickPendingIntent(form.pickerView, picker);
        AppWidgetManager.getInstance(context).updateAppWidget(id, layout);
    }

    static void refreshHostedDecoration(Context context, int[] hosted) {
        if (!WeatherClockDecoration.available(context)) return;
        AppWidgetManager manager = AppWidgetManager.getInstance(context);
        for (int id : hosted) {
            Form form = installedForm(context, id);
            if (form != Form.HORIZONTAL && form != Form.TALL) continue;
            String revision = form.store(context).getString("revision:" + id, null);
            if (current(context, id, revision, form))
                render(context, id, revision, form, manager.getAppWidgetOptions(id), true);
        }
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
        int[] installed = manager.getAppWidgetIds(Form.HORIZONTAL.component(context));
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
        SharedPreferences.Editor edit = receiverForm().store(context).edit();
        for (int id : ids) {
            edit.remove("revision:" + id).remove("city:" + id).remove("label:" + id);
        }
        edit.apply();
    }

    @Override public void onDisabled(Context context) {
        receiverForm().store(context).edit().clear().apply();
    }
}
