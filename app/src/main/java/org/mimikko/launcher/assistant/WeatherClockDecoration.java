package org.mimikko.launcher.assistant;

import android.appwidget.AppWidgetManager;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Bundle;
import android.text.format.DateFormat;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.Calendar;
import java.util.HashSet;
import java.util.Locale;
import java.util.TimeZone;

/** Qualifies the original artwork against the actual widget's smallest reported space and font. */
final class WeatherClockDecoration {
    private WeatherClockDecoration() {}

    // One immutable metric receipt per form, not the View, city, options, or fit result.
    private static final class ClockReceipt {
        final Configuration configuration;
        final float density;
        final Locale locale;
        final String datePattern, weekdayPattern;
        final float[] values;

        ClockReceipt(Configuration configuration, float density, Locale locale,
                String datePattern, String weekdayPattern, float[] values) {
            this.configuration = configuration;
            this.density = density;
            this.locale = locale;
            this.datePattern = datePattern;
            this.weekdayPattern = weekdayPattern;
            this.values = values;
        }

        boolean matches(Configuration otherConfiguration, float otherDensity,
                Locale otherLocale, String otherDate, String otherWeekday) {
            return configuration.equals(otherConfiguration)
                    && Float.compare(density, otherDensity) == 0 && locale.equals(otherLocale)
                    && datePattern.equals(otherDate) && weekdayPattern.equals(otherWeekday);
        }
    }
    private static ClockReceipt wideReceipt, tallReceipt;
    private static Bitmap roundedLandscape;
    private static float roundedDensity;

    static boolean available(Context context) {
        return context.getResources().getBoolean(R.bool.weather_clock_live_art);
    }

    static boolean fits(Context context, Bundle options, boolean tall, String city) {
        if (!available(context) || options == null) return false;
        Context app = context.getApplicationContext();
        if (app != null) context = app;
        int width = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0);
        int height = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT, 0);
        if (width <= 0 || height <= 0) return false;
        // Donor rounds physical right, but its end-side image moves to physical left in RTL.
        // Keep the plain widget in RTL rather than inventing mirrored artwork/corner semantics.
        if (!tall && context.getResources().getConfiguration().getLayoutDirection()
                != View.LAYOUT_DIRECTION_LTR) return false;
        // Art is optional; missing measurements, invalid resources or an unsupported label
        // retain the safe text-only widget. Do not change a host's size or placement.
        try {
            float density = context.getResources().getDisplayMetrics().density;
            if (!(density > 0) || !Float.isFinite(density)) return false;
            if (tall ? width < 110 || height < 330 : width < 300 || height < 98) return false;
            View view = LayoutInflater.from(context).inflate(tall
                    ? R.layout.weather_clock_tall_art : R.layout.weather_clock, null);
            TextView time = view.findViewById(R.id.weather_clock_time);
            TextView date = view.findViewById(R.id.weather_clock_calendar);
            TextView weekday = view.findViewById(R.id.weather_clock_weekday);
            TextView place = view.findViewById(R.id.weather_clock_city);
            TextView status = view.findViewById(R.id.weather_clock_status);
            float[] clocks = clockMetricsFor(context, tall, density, time, date, weekday);
            float[] placeMetrics = metrics(place, city);
            float[] statusMetrics = metrics(status, status.getText());
            return fitsMeasured(tall, width, height, clocks[0] / density, clocks[2] / density,
                    clocks[4] / density, placeMetrics[0] / density, statusMetrics[0] / density,
                    clocks[1] / density, clocks[3] / density, clocks[5] / density,
                    placeMetrics[1] / density, statusMetrics[1] / density);
        } catch (RuntimeException cannotMeasure) {
            return false;
        }
    }

    private static synchronized float[] clockMetricsFor(Context context, boolean tall,
            float density, TextView time, TextView date, TextView weekday) {
        Configuration configuration = new Configuration(context.getResources().getConfiguration());
        Locale locale = Locale.getDefault();
        String datePattern = context.getString(R.string.weather_clock_date);
        String weekdayPattern = context.getString(R.string.weather_clock_weekday);
        ClockReceipt receipt = tall ? tallReceipt : wideReceipt;
        if (receipt != null && receipt.matches(configuration, density, locale, datePattern, weekdayPattern))
            return receipt.values;
        float[] values = clockMetrics(datePattern, weekdayPattern, time, date, weekday);
        ClockReceipt measured = new ClockReceipt(configuration, density, locale, datePattern, weekdayPattern, values);
        if (tall) tallReceipt = measured; else wideReceipt = measured;
        return values;
    }

    static int panelPadding(Context context) {
        return Math.round(24 * context.getResources().getDisplayMetrics().density);
    }

    /** Render exact pinned a37 into its fixed measured slot, rounded at physical right corners. */
    static synchronized Bitmap landscape(Context context) {
        if (!available(context)) return null;
        float density = context.getResources().getDisplayMetrics().density;
        if (!(density > 0) || !Float.isFinite(density) || density > 4f) return null;
        if (roundedLandscape != null && roundedDensity == density) return roundedLandscape;
        try {
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inScaled = false;
            Bitmap source = BitmapFactory.decodeResource(context.getResources(),
                    R.drawable.weather_clock_landscape_art, options);
            if (source == null || source.getWidth() != 287 || source.getHeight() != 250) return null;
            int slotWidth = Math.max(1, Math.round(96 * density));
            int slotHeight = Math.max(1, Math.round(84 * density));
            float scale = Math.min(slotWidth / 287f, slotHeight / 250f);
            int width = Math.min(slotWidth, Math.max(1, Math.round(287 * scale)));
            int height = Math.min(slotHeight, Math.max(1, Math.round(250 * scale)));
            Bitmap scaled = Bitmap.createScaledBitmap(source, width, height, true);
            int[] pixels = new int[width * height];
            scaled.getPixels(pixels, 0, width, 0, 0, width, height);
            WeatherClockCornerMask.apply(pixels, width, height, 36 * density);
            Bitmap masked = Bitmap.createBitmap(pixels, width, height, Bitmap.Config.ARGB_8888);
            masked.setDensity(Bitmap.DENSITY_NONE);
            roundedLandscape = masked;
            roundedDensity = density;
            return masked;
        } catch (RuntimeException unavailable) {
            // Leave the slot gone, with no unrounded raw image or substitute.
            return null;
        }
    }

    private static float[] clockMetrics(String calendarPattern, String weekdayPattern,
            TextView time, TextView date, TextView weekday) {
        // The live TextClock uses these resource patterns. UTC leap-year traversal
        // covers all ordinary civil combinations without DST/skipped-date ambiguity.
        Calendar value = Calendar.getInstance(TimeZone.getTimeZone("UTC"));
        value.clear();
        value.set(2024, Calendar.JANUARY, 1, 12, 0);
        float[] maxima = new float[6];
        HashSet<String> measuredWeekdays = new HashSet<>();
        for (int i = 0; i < 366; i++) {
            include(maxima, 2, metrics(date, DateFormat.format(calendarPattern, value)));
            String day = DateFormat.format(weekdayPattern, value).toString();
            if (measuredWeekdays.add(day)) include(maxima, 4, metrics(weekday, day));
            value.add(Calendar.DAY_OF_YEAR, 1);
        }
        // Full time-width check preserves contextual digit/colon shaping. Measuring
        // 1,440 TextView layouts on a broadcast would be unnecessarily expensive:
        // the hour/zero-minute and zero-hour/minute samples cover every actual glyph
        // for line height, and the widest complete time gets native layout measurement.
        CharSequence widest = "";
        float widestPixels = -1;
        for (int hour = 0; hour < 24; hour++) {
            value.set(Calendar.HOUR_OF_DAY, hour);
            for (int minute = 0; minute < 60; minute++) {
                value.set(Calendar.MINUTE, minute);
                CharSequence sample = DateFormat.format("HH:mm", value);
                float pixels = time.getPaint().measureText(sample.toString());
                if (pixels > widestPixels) {
                    widestPixels = pixels;
                    widest = sample;
                }
                if (hour == 0 || minute == 0) include(maxima, 0, metrics(time, sample));
            }
        }
        include(maxima, 0, metrics(time, widest));
        maxima[0] = Math.max(maxima[0], widestPixels);
        return maxima;
    }

    private static void include(float[] maximum, int index, float[] current) {
        maximum[index] = Math.max(maximum[index], current[0]);
        maximum[index + 1] = Math.max(maximum[index + 1], current[1]);
    }

    private static float[] metrics(TextView view, CharSequence value) {
        view.setText(value);
        int unspecified = View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED);
        view.measure(unspecified, unspecified);
        // Use both the actual Android layout measurement (including fallback-script
        // line height) and the unbounded text width, rather than an sp multiplier.
        return new float[]{Math.max(view.getMeasuredWidth(), view.getPaint().measureText(value.toString())),
                view.getMeasuredHeight()};
    }

    /** The dp geometry is the actual decorated layouts, with 2-dp rounding/slack in each region. */
    static boolean fitsMeasured(boolean tall, int width, int height, float time, float date,
            float weekday, float city, float status, float timeH, float dateH, float weekdayH,
            float cityH, float statusH) {
        for (float metric : new float[]{time, date, weekday, city, status, timeH, dateH,
                weekdayH, cityH, statusH}) {
            if (!Float.isFinite(metric) || metric < 0) return false;
        }
        if (tall) {
            // m3 artwork at 108×328. Text labels fit the fully transparent 62–121
            // and 195–265 dp bands, independently of the diagonal opaque art.
            return width >= 110 && height >= 330
                    && Math.max(Math.max(time, date), Math.max(weekday, Math.max(city, status))) <= 100
                    && timeH + dateH + weekdayH <= 57 && cityH <= 46 && 48 + statusH <= 68;
        }
        // m0 trailing art uses a separate 96+4-dp slot. Leave the original 3:2
        // text allocation and the existing 60-dp total horizontal padding intact.
        float remaining = width - 160;
        return height >= 98 && remaining > 0 && time + 2 <= remaining * 3 / 5
                && date + 16 + weekday + 2 <= remaining * 3 / 5
                && Math.max(city, status) + 2 <= remaining * 2 / 5
                && Math.max(timeH + Math.max(dateH, weekdayH), cityH + statusH) + 14 <= height;
    }
}
