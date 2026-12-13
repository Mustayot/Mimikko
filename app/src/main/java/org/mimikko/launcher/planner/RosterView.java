package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.graphics.Color;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;

import com.android.launcher3.R;

import java.time.LocalDate;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.FormatStyle;
import java.util.List;
import java.util.function.BiConsumer;
import java.util.function.Consumer;

/** Provisional ScheduleAllTasksActivity / ScheduleListAdapter on the existing private journal. */
final class RosterView {
    private static final int ACCENT = 0xfff7657c;
    private final Activity activity;
    private List<Reminder> items;
    private ZoneId zone;
    private Runnable updateCalendar;
    private final DateTimeFormatter clock = DateTimeFormatter.ofPattern("HH:mm");
    private final DateTimeFormatter date = DateTimeFormatter.ofLocalizedDate(FormatStyle.MEDIUM);
    private final BiConsumer<Roster.Template, String> create;
    private final Consumer<Reminder> edit, toggle;

    RosterView(Activity activity, BiConsumer<Roster.Template, String> create,
            Consumer<Reminder> edit, Consumer<Reminder> toggle) {
        this.activity = activity;
        this.create = create;
        this.edit = edit;
        this.toggle = toggle;
    }

    void render(LinearLayout list, List<Reminder> items) {
        this.items = items;
        zone = ZoneId.systemDefault();
        LinearLayout bar = new LinearLayout(activity);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setBackgroundColor(ACCENT);
        TextView title = text(activity.getString(R.string.roster_tasks), 20);
        title.setTextColor(Color.WHITE);
        bar.addView(title, new LinearLayout.LayoutParams(0, -2, 1));
        bar.addView(button(activity.getString(R.string.roster_calendar), this::calendar));
        list.addView(bar, -1, dp(60));
        list.addView(text(activity.getString(R.string.roster_notice), 13));
        list.addView(button(activity.getString(R.string.roster_new), this::newTask));
        rows(list, null);
        if (updateCalendar != null) updateCalendar.run();
    }

    private void rows(LinearLayout container, LocalDate selected) {
        List<Reminder> entries = Roster.entries(items, selected, zone);
        if (entries.isEmpty()) container.addView(text(activity.getString(R.string.roster_empty), 16));
        long now = System.currentTimeMillis();
        String[] units = activity.getResources().getStringArray(R.array.roster_units);
        for (Reminder item : entries) {
            View row = activity.getLayoutInflater().inflate(R.layout.roster_row, container, false);
            ZonedDateTime time = Roster.local(item, zone);
            TextView hour = row.findViewById(R.id.roster_clock);
            hour.setText(clock.format(time));
            TextView label = row.findViewById(R.id.roster_label);
            label.setText(item.text);
            TextView detail = row.findViewById(R.id.roster_detail);
            String status = date.format(selected == null ? time.toLocalDate() : selected)
                    + " · " + activity.getString(PlannerActivity.stateLabel(item));
            if (item.snoozeUntil != 0) status += "\n" + PlannerActivity.delayLabel(activity, item);
            if (item.template != null) status += " · " + WeekPicker.summary(activity, item.week);
            Switch enabled = row.findViewById(R.id.roster_switch);
            if (selected == null) {
                String delay = Roster.distance(item, now, units);
                if (!delay.isEmpty()) status += "\n" + activity.getString(R.string.roster_due, delay);
                row.findViewById(R.id.roster_content).setOnClickListener(v -> edit.accept(item));
                enabled.setChecked(item.pending());
                enabled.setContentDescription(activity.getString(R.string.roster_toggle, item.text));
                // A thumb drag commits checked state without a click. Listen only after binding.
                enabled.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                    @Override public void onCheckedChanged(CompoundButton button, boolean checked) {
                        if (checked == item.pending()) return;
                        // Restore the persisted value without re-entering, including on cancellation,
                        // stale writes or an expired task that opens the date picker instead.
                        button.setOnCheckedChangeListener(null);
                        button.setChecked(item.pending());
                        button.setOnCheckedChangeListener(this);
                        toggle.accept(item);
                    }
                });
            } else {
                // Calendar rows are read-only: no switch, distance, edit or swipe-to-delete.
                enabled.setVisibility(View.GONE);
                row.findViewById(R.id.roster_content).setFocusable(false);
            }
            detail.setText(status);
            container.addView(row);
        }
    }

    private void newTask() {
        String[] names = activity.getResources().getStringArray(R.array.roster_templates);
        LinearLayout choices = column();
        choices.addView(text(activity.getString(R.string.roster_notice), 13));
        AlertDialog dialog = dialog(R.string.roster_new, choices);
        LinearLayout line = null;
        for (Roster.Template type : Roster.Template.values()) {
            if (type.ordinal() % 3 == 0) {
                line = new LinearLayout(activity);
                choices.addView(line);
            }
            String label = names[type.ordinal()];
            Button option = button(label, () -> {
                dialog.dismiss();
                create.accept(type, type == Roster.Template.CUSTOM ? "" : label);
            });
            line.addView(option, new LinearLayout.LayoutParams(0, -2, 1));
        }
        dialog.show();
    }

    private void calendar() {
        LocalDate today = LocalDate.now(zone);
        LocalDate start = Roster.firstDay(today);
        LinearLayout body = column();
        TextView title = text(date.format(today), 18);
        LinearLayout result = column();
        body.addView(title);
        Consumer<LocalDate> select = day -> {
            title.setText(date.format(day));
            updateCalendar = () -> {
                result.removeAllViews();
                rows(result, day);
            };
            updateCalendar.run();
        };
        LinearLayout week = null;
        for (int i = 0; i < Roster.DAYS; i++) {
            if (i % 7 == 0) {
                week = new LinearLayout(activity);
                body.addView(week);
            }
            LocalDate day = start.plusDays(i);
            Button cell = button(Integer.toString(day.getDayOfMonth()), () -> select.accept(day));
            cell.setContentDescription(date.format(day));
            cell.setPadding(0, 0, 0, 0);
            if (day.equals(today)) cell.setTextColor(ACCENT);
            week.addView(cell, new LinearLayout.LayoutParams(0, -2, 1));
        }
        body.addView(button(activity.getString(R.string.roster_today), () -> select.accept(today)));
        body.addView(result);
        select.accept(today);
        AlertDialog window = dialog(R.string.roster_calendar, body);
        window.setOnDismissListener(d -> updateCalendar = null);
        window.show();
    }

    private AlertDialog dialog(int title, LinearLayout body) {
        ScrollView scroll = new ScrollView(activity);
        scroll.addView(body);
        return new AlertDialog.Builder(activity).setTitle(title).setView(scroll)
                .setNegativeButton(android.R.string.cancel, null).create();
    }

    private LinearLayout column() {
        LinearLayout layout = new LinearLayout(activity);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }

    private Button button(String label, Runnable click) {
        Button button = new Button(activity);
        button.setAllCaps(false);
        button.setText(label);
        button.setOnClickListener(v -> click.run());
        return button;
    }

    private TextView text(String label, int size) {
        TextView text = new TextView(activity);
        text.setText(label);
        text.setTextSize(size);
        text.setPadding(dp(15), dp(10), dp(15), dp(10));
        return text;
    }

    private int dp(int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }
}
