package org.mimikko.launcher.planner;

import android.app.Activity;
import android.graphics.Color;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;

import java.time.LocalDate;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.FormatStyle;
import java.util.List;
import java.util.function.Consumer;

/** Provisional ScheduleAllTasksActivity / ScheduleListAdapter on the existing private journal. */
final class RosterView {
    static final int ACCENT = 0xfff7657c;
    private final Activity activity;
    private List<Reminder> items;
    private ZoneId zone;
    private ScheduleCalendar calendar;
    private RosterTaskPicker picker;
    private Button calendarButton;
    private RosterTaskRow openRow;
    private int rowsVersion;
    private final DateTimeFormatter clock = DateTimeFormatter.ofPattern("HH:mm");
    private final DateTimeFormatter date = DateTimeFormatter.ofLocalizedDate(FormatStyle.MEDIUM);
    private final RosterTaskPicker.Editor create;
    private final Runnable refresh;
    private final Consumer<Reminder> edit, delete, toggle, alert;

    RosterView(Activity activity, RosterTaskPicker.Editor create,
            Consumer<Reminder> edit, Consumer<Reminder> delete,
            Consumer<Reminder> toggle, Consumer<Reminder> alert, Runnable refresh) {
        this.activity = activity;
        this.create = create;
        this.edit = edit;
        this.delete = delete;
        this.toggle = toggle;
        this.alert = alert;
        this.refresh = refresh;
    }

    void render(LinearLayout list, List<Reminder> items) {
        suspendRows();
        this.items = items;
        zone = ZoneId.systemDefault();
        LinearLayout bar = new LinearLayout(activity);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setBackgroundColor(ACCENT);
        TextView title = text(activity.getString(R.string.roster_tasks), 20);
        title.setTextColor(Color.WHITE);
        bar.addView(title, new LinearLayout.LayoutParams(0, -2, 1));
        calendarButton = button(activity.getString(R.string.roster_calendar), this::calendar);
        bar.addView(calendarButton);
        list.addView(bar, -1, dp(60));
        list.addView(text(activity.getString(R.string.roster_notice), 13));
        list.addView(button(activity.getString(R.string.roster_new), this::newTask));
        rows(list, null);
        if (calendar != null) calendar.refresh();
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
                        closeOpenRow();
                        toggle.accept(item);
                    }
                });
            } else {
                // Calendar rows are read-only: no switch, distance, edit or swipe-to-delete.
                enabled.setVisibility(View.GONE);
                row.findViewById(R.id.roster_content).setFocusable(false);
            }
            detail.setText(status);
            if (selected == null) {
                addManagedRow(container, row, item);
                if (item.alertOpen) {
                    container.addView(button(activity.getString(R.string.alarm_alert_open, item.text), () -> {
                        closeOpenRow();
                        alert.accept(item);
                    }));
                }
            } else {
                container.addView(row);
            }
        }
    }

    private void addManagedRow(LinearLayout container, View row, Reminder item) {
        int version = rowsVersion;
        ViewGroup.LayoutParams layout = row.getLayoutParams();
        RosterTaskRow managed = new RosterTaskRow(activity, row, item.text,
                () -> rowsVersion == version && !activity.isFinishing() && !activity.isDestroyed(),
                this::claimRow, () -> {
                    closeOpenRow();
                    edit.accept(item);
                }, () -> {
                    closeOpenRow();
                    delete.accept(item);
                });
        container.addView(managed, layout);
    }

    private void claimRow(RosterTaskRow candidate) {
        if (openRow == candidate) return;
        closeOpenRow();
        openRow = candidate;
    }

    boolean closeOpenRow() {
        RosterTaskRow previous = openRow;
        openRow = null;
        if (previous == null || !previous.hasActions()) return false;
        previous.close();
        return true;
    }

    void suspendRows() {
        rowsVersion++;
        closeOpenRow();
    }

    private void newTask() {
        if (picker != null || calendar != null || activity.isFinishing() || activity.isDestroyed()) return;
        closeOpenRow();
        RosterTaskPicker opened = new RosterTaskPicker(activity, create, refresh);
        picker = opened;
        try {
            opened.show(() -> {
                if (picker == opened) picker = null;
            });
        } catch (RuntimeException unavailable) {
            if (picker == opened) picker = null;
            unavailable();
        }
    }

    private void calendar() {
        if (calendar != null || picker != null || activity.isFinishing() || activity.isDestroyed()) return;
        closeOpenRow();
        ScheduleCalendar opened = new ScheduleCalendar(activity, LocalDate.now(zone),
                day -> !Roster.entries(items, day, zone).isEmpty(), this::rows);
        calendar = opened;
        try {
            opened.show(() -> {
                if (calendar != opened) return;
                calendar = null;
                if (calendarButton != null && !activity.isFinishing() && !activity.isDestroyed()) {
                    calendarButton.requestFocus();
                }
            });
        } catch (RuntimeException unavailable) {
            if (calendar == opened) calendar = null;
            unavailable();
        }
    }

    private void unavailable() {
        if (!activity.isFinishing() && !activity.isDestroyed()) {
            Toast.makeText(activity, R.string.tool_unavailable, Toast.LENGTH_LONG).show();
        }
    }

    void dismiss() {
        if (picker != null) picker.close();
        if (calendar != null) calendar.close();
        picker = null;
        calendar = null;
        suspendRows();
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
