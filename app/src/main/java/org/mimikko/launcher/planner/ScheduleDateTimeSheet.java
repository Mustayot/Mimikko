package org.mimikko.launcher.planner;

import android.app.AlertDialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.NumberPicker;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.YearMonth;
import java.util.Locale;
import java.util.function.Consumer;

import static android.view.ViewGroup.LayoutParams.MATCH_PARENT;
import static android.view.ViewGroup.LayoutParams.WRAP_CONTENT;
import static android.widget.NumberPicker.OnScrollListener.SCROLL_STATE_IDLE;

/** Independent M221 date and clock drafts; only the owned header action returns a choice. */
final class ScheduleDateTimeSheet {
    final AlertDialog dialog;
    private boolean submitted;

    static ScheduleDateTimeSheet time(Context owner, LocalTime selected, Consumer<LocalTime> confirm) {
        NumberPicker hour = column(owner, R.string.schedule_picker_hour, 0, 23, selected.getHour(), false);
        NumberPicker minute = column(owner, R.string.schedule_picker_minute, 0, 59, selected.getMinute(), false);
        hour.setFormatter(ScheduleDateTimeSheet::twoDigits);
        minute.setFormatter(ScheduleDateTimeSheet::twoDigits);
        LinearLayout wheels = wheels(owner);
        add(wheels, hour);
        TextView separator = new TextView(owner);
        separator.setText(":");
        separator.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        wheels.addView(separator, WRAP_CONTENT, WRAP_CONTENT);
        add(wheels, minute);
        return new ScheduleDateTimeSheet(owner, R.string.schedule_picker_time, wheels,
                () -> confirm.accept(LocalTime.of(hour.getValue(), minute.getValue())), hour, minute);
    }

    static ScheduleDateTimeSheet date(Context owner, LocalDate selected, Consumer<LocalDate> confirm) {
        int currentYear = LocalDate.now().getYear();
        // L3 uses this year through +20. A previously saved outlier stays visible
        // instead of becoming a different draft just because the chooser opened.
        NumberPicker year = column(owner, R.string.schedule_picker_year, Math.min(currentYear, selected.getYear()),
                Math.max(currentYear + 20, selected.getYear()), selected.getYear(), true);
        NumberPicker month = column(owner, R.string.schedule_picker_month, 1, 12, selected.getMonthValue(), true);
        NumberPicker day = column(owner, R.string.schedule_picker_day, 1, selected.lengthOfMonth(),
                selected.getDayOfMonth(), true);
        Runnable updateDay = () -> day.setMaxValue(YearMonth.of(year.getValue(), month.getValue()).lengthOfMonth());
        year.setOnValueChangedListener((view, previous, next) -> updateDay.run());
        month.setOnValueChangedListener((view, previous, next) -> updateDay.run());
        LinearLayout wheels = wheels(owner);
        add(wheels, year);
        add(wheels, month);
        add(wheels, day);
        return new ScheduleDateTimeSheet(owner, R.string.schedule_picker_date, wheels,
                () -> confirm.accept(LocalDate.of(year.getValue(), month.getValue(), day.getValue())), year, month, day);
    }

    private ScheduleDateTimeSheet(Context owner, int heading, LinearLayout wheels, Runnable confirm,
            NumberPicker... columns) {
        LinearLayout body = new LinearLayout(owner);
        body.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable surface = new GradientDrawable();
        surface.setColor(Color.WHITE);
        float radius = dp(owner, 15);
        surface.setCornerRadii(new float[]{radius, radius, radius, radius, 0, 0, 0, 0});
        body.setBackground(surface);
        body.setMinimumHeight(dp(owner, 300));

        LinearLayout header = new LinearLayout(owner);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPaddingRelative(dp(owner, 16), 0, dp(owner, 12), 0);
        header.setMinimumHeight(dp(owner, 56));
        TextView title = new TextView(owner);
        title.setText(heading);
        title.setTextSize(16);
        title.setTextColor(0xffb5354d);
        if (android.os.Build.VERSION.SDK_INT >= 28) title.setAccessibilityHeading(true);
        header.addView(title, new LinearLayout.LayoutParams(0, WRAP_CONTENT, 1));
        Button action = new Button(owner);
        action.setAllCaps(false);
        action.setText(android.R.string.ok);
        action.setMinHeight(dp(owner, 48));
        header.addView(action, WRAP_CONTENT, WRAP_CONTENT);
        body.addView(header, MATCH_PARENT, WRAP_CONTENT);
        body.addView(wheels, MATCH_PARENT, dp(owner, 150));

        ScrollView bounds = new ScrollView(owner);
        bounds.setFillViewport(true);
        bounds.addView(body, MATCH_PARENT, WRAP_CONTENT);
        dialog = new AlertDialog.Builder(owner).create();
        dialog.setView(bounds, 0, 0, 0, 0);
        dialog.setCanceledOnTouchOutside(true);

        boolean[] scrolling = new boolean[columns.length];
        for (int i = 0; i < columns.length; i++) {
            int column = i;
            columns[i].setOnScrollListener((view, state) -> {
                scrolling[column] = state != SCROLL_STATE_IDLE;
                action.setEnabled(!submitted && !moving(scrolling));
            });
        }
        action.setOnClickListener(view -> {
            if (submitted || !dialog.isShowing() || !view.isAttachedToWindow() || !view.isShown()
                    || !view.hasWindowFocus() || moving(scrolling)) return;
            submitted = true;
            action.setEnabled(false);
            confirm.run();
            dialog.dismiss();
        });
    }

    void position() {
        Window window = dialog.getWindow();
        if (window == null) return;
        window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        window.setGravity(Gravity.BOTTOM);
        window.setDimAmount(.6f);
        window.setLayout(MATCH_PARENT, WRAP_CONTENT);
    }

    private static LinearLayout wheels(Context context) {
        LinearLayout row = new LinearLayout(context);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPaddingRelative(dp(context, 10), 0, dp(context, 10), 0);
        // Preserve year/month/day and hour/minute order independent of the interface direction.
        row.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
        return row;
    }

    private static void add(LinearLayout row, NumberPicker column) {
        row.addView(column, new LinearLayout.LayoutParams(0, MATCH_PARENT, 1));
    }

    private static NumberPicker column(Context context, int label, int min, int max, int selection, boolean wrap) {
        NumberPicker picker = new NumberPicker(context);
        picker.setMinValue(min);
        picker.setMaxValue(max);
        picker.setWrapSelectorWheel(wrap);
        picker.setValue(selection);
        picker.setContentDescription(context.getText(label));
        picker.setDescendantFocusability(NumberPicker.FOCUS_BLOCK_DESCENDANTS);
        return picker;
    }

    private static String twoDigits(int value) {
        return String.format(Locale.getDefault(), "%02d", value);
    }

    private static boolean moving(boolean[] scrolling) {
        for (boolean column : scrolling) if (column) return true;
        return false;
    }

    private static int dp(Context context, int value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }
}
