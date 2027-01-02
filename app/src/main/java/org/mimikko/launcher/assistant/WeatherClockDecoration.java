package org.mimikko.launcher.assistant;

import android.appwidget.AppWidgetManager;
import android.content.Context;
import android.os.Bundle;
import android.text.format.DateFormat;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.Calendar;

/** Qualifies the original artwork against the actual widget's smallest reported space and font. */
final class WeatherClockDecoration {
    private WeatherClockDecoration() {}

    static boolean available(Context context) {
        return context.getResources().getBoolean(R.bool.weather_clock_live_art);
    }

    static boolean fits(Context context, Bundle options, boolean tall, String city) {
        if (!available(context) || options == null) return false;
        int width = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0);
        int height = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT, 0);
        if (width <= 0 || height <= 0) return false;
        // Art is optional; missing measurements, invalid resources or an unsupported label
        // retain the safe text-only widget. Do not change a host's size or placement.
        try {
            float density = context.getResources().getDisplayMetrics().density;
            if (!(density > 0) || !Float.isFinite(density)) return false;
            if (tall ? width < 110 || height < 330 : width < 300 || height < 70) return false;
            View view = LayoutInflater.from(context).inflate(tall
                    ? R.layout.weather_clock_tall_art : R.layout.weather_clock, null);
            TextView time = view.findViewById(R.id.weather_clock_time);
            TextView date = view.findViewById(R.id.weather_clock_calendar);
            TextView weekday = view.findViewById(R.id.weather_clock_weekday);
            TextView place = view.findViewById(R.id.weather_clock_city);
            TextView status = view.findViewById(R.id.weather_clock_status);
            float[] clocks = clockMetrics(context, time, date, weekday);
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

    private static float[] clockMetrics(Context context, TextView time, TextView date, TextView weekday) {
        // The live TextClock uses these same resource patterns; a leap year covers every
        // ordinary month/day combination and every weekday, including localized names.
        Calendar value = Calendar.getInstance();
        value.clear();
        value.set(2024, Calendar.JANUARY, 1, 12, 0);
        String calendarPattern = context.getString(R.string.weather_clock_date);
        String weekdayPattern = context.getString(R.string.weather_clock_weekday);
        float[] maxima = new float[6];
        for (int i = 0; i < 366; i++) {
            include(maxima, 2, metrics(date, DateFormat.format(calendarPattern, value)));
            include(maxima, 4, metrics(weekday, DateFormat.format(weekdayPattern, value)));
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
        return remaining > 0 && time + 2 <= remaining * 3 / 5
                && date + 16 + weekday + 2 <= remaining * 3 / 5
                && Math.max(city, status) + 2 <= remaining * 2 / 5
                && Math.max(timeH + Math.max(dateH, weekdayH), cityH + statusH) + 14 <= height;
    }
}
