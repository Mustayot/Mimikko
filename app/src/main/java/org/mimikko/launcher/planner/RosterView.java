package org.mimikko.launcher.planner;

import android.app.Activity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.ImageView;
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
    private final int[] marks;
    private List<Reminder> items;
    private ZoneId zone;
    private ScheduleCalendar calendar;
    private long[] pendingCalendar;
    private RosterTaskPicker picker;
    private View calendarButton, addButton;
    private boolean active, resumed;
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
        marks = RosterTemplates.readMarks(activity);
        this.create = create;
        this.edit = edit;
        this.delete = delete;
        this.toggle = toggle;
        this.alert = alert;
        this.refresh = refresh;
    }

    // M217 bd: keep both commands outside the scrolling entries, across journal refreshes.
    void bind(View calendarAction, View createAction) {
        calendarButton = calendarAction;
        addButton = createAction;
        calendarAction.setOnClickListener(v -> {
            if (v == calendarButton && canOpen(v)) {
                pendingCalendar = null;
                calendar(null);
            }
        });
        createAction.setOnClickListener(v -> {
            if (v == addButton && canOpen(v)) newTask();
        });
    }

    private boolean canOpen(View action) {
        return active && action.isAttachedToWindow() && action.isShown() && action.hasWindowFocus()
                && !activity.isFinishing() && !activity.isDestroyed() && picker == null && calendar == null;
    }

    void render(LinearLayout list, List<Reminder> items) {
        suspendRows();
        this.items = items;
        zone = ZoneId.systemDefault();
        list.addView(text(activity.getString(R.string.roster_notice), 13));
        rows(list, null);
        if (calendar != null) calendar.refresh();
        active = true;
        resumeCalendar();
    }

    private void rows(LinearLayout container, LocalDate selected) {
        List<Reminder> entries = Roster.entries(items, selected, zone);
        if (entries.isEmpty()) container.addView(text(activity.getString(R.string.roster_empty), 16));
        long now = System.currentTimeMillis();
        String[] units = activity.getResources().getStringArray(R.array.roster_units);
        String[] labels = activity.getResources().getStringArray(R.array.roster_templates);
        for (Reminder item : entries) {
            View row = activity.getLayoutInflater().inflate(R.layout.roster_row, container, false);
            ZonedDateTime time = Roster.local(item, zone);
            TextView hour = row.findViewById(R.id.roster_clock);
            hour.setText(clock.format(time));
            TextView label = row.findViewById(R.id.roster_label);
            TextView repeat = row.findViewById(R.id.roster_repeat);
            TextView document = row.findViewById(R.id.roster_doc);
            ImageView mark = row.findViewById(R.id.roster_mark);
            // In g9 the clock, type label and recurrence are separate. Keep the
            // written reminder too, so two Custom tasks with the same time are
            // distinguishable. Legacy/untyped entries have no inferred type.
            if (item.template == null) {
                label.setText(item.text);
            } else {
                int type = item.template.ordinal();
                label.setText(labels[type]);
                repeat.setText(WeekPicker.summary(activity, item.week));
                repeat.setVisibility(View.VISIBLE);
                if (!item.text.trim().isEmpty() && !item.text.equals(labels[type])) {
                    document.setText(item.text);
                    document.setVisibility(View.VISIBLE);
                }
                if (marks[type] != 0) {
                    mark.setImageResource(marks[type]);
                    mark.setVisibility(View.VISIBLE);
                }
            }
            TextView detail = row.findViewById(R.id.roster_detail);
            String status = date.format(selected == null ? time.toLocalDate() : selected)
                    + " · " + activity.getString(PlannerActivity.stateLabel(item));
            if (item.snoozeUntil != 0) status += "\n" + PlannerActivity.delayLabel(activity, item);
            // Empty/whitespace Custom documents keep the type as their accessible identity.
            // This is a presentation fallback; never write it back as authored text.
            String actionLabel = item.template == Roster.Template.CUSTOM && item.text.trim().isEmpty()
                    ? labels[item.template.ordinal()] : item.text;
            Switch enabled = row.findViewById(R.id.roster_switch);
            if (selected == null) {
                String delay = Roster.distance(item, now, units);
                if (!delay.isEmpty()) status += "\n" + activity.getString(R.string.roster_due, delay);
                enabled.setChecked(item.pending());
                enabled.setContentDescription(activity.getString(R.string.roster_toggle, actionLabel));
                int binding = rowsVersion;
                // A thumb drag commits checked state without a click. Listen only after binding.
                enabled.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                    @Override public void onCheckedChanged(CompoundButton button, boolean checked) {
                        if (checked == item.pending()) return;
                        // Restore the persisted value without re-entering, including on cancellation,
                        // stale writes or an expired task that opens the date picker instead.
                        button.setOnCheckedChangeListener(null);
                        button.setChecked(item.pending());
                        button.setOnCheckedChangeListener(this);
                        if (binding != rowsVersion || !active || !button.isAttachedToWindow()
                                || !button.isShown() || !button.hasWindowFocus()
                                || activity.isFinishing() || activity.isDestroyed()) return;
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
                addManagedRow(container, row, item, actionLabel);
                if (item.alertOpen) {
                    container.addView(button(activity.getString(R.string.alarm_alert_open, actionLabel), () -> {
                        closeOpenRow();
                        alert.accept(item);
                    }));
                }
            } else {
                container.addView(row);
            }
        }
    }

    private void addManagedRow(LinearLayout container, View row, Reminder item, String actionLabel) {
        int version = rowsVersion;
        ViewGroup.LayoutParams layout = row.getLayoutParams();
        RosterTaskRow managed = new RosterTaskRow(activity, row, actionLabel,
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

    void resume() {
        resumed = true;
    }

    void pause() {
        resumed = false;
        suspendRows();
    }

    private void suspendRows() {
        active = false;
        rowsVersion++;
        closeOpenRow();
    }

    private void newTask() {
        pendingCalendar = null;
        closeOpenRow();
        RosterTaskPicker opened = new RosterTaskPicker(activity, create, refresh);
        picker = opened;
        try {
            opened.show(() -> {
                if (picker != opened) return;
                picker = null;
                if (active && !activity.isFinishing() && !activity.isDestroyed()) addButton.requestFocus();
            });
        } catch (RuntimeException unavailable) {
            if (picker == opened) picker = null;
            unavailable();
        }
    }

    long[] saveCalendar() {
        if (activity.isFinishing() || activity.isDestroyed()) return null;
        if (calendar != null) return calendar.save();
        // A second recreation may happen before the first restored window has focus.
        return pendingCalendar == null ? null : pendingCalendar.clone();
    }

    void restoreCalendarWhenReady(long[] saved) {
        pendingCalendar = saved == null ? null : saved.clone();
    }

    void resumeCalendar() {
        if (!resumed || pendingCalendar == null || calendarButton == null || !canOpen(calendarButton)) return;
        long[] saved = pendingCalendar;
        pendingCalendar = null;
        calendar(saved);
    }

    private void calendar(long[] saved) {
        SchedulePages pages = new SchedulePages(LocalDate.now(zone));
        if (saved != null && !pages.restore(saved)) return;
        closeOpenRow();
        ScheduleCalendar opened = new ScheduleCalendar(activity, pages,
                day -> !Roster.entries(items, day, zone).isEmpty(), this::rows);
        calendar = opened;
        try {
            opened.show(saved == null, () -> {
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
        pendingCalendar = null;
        if (picker != null) picker.close();
        if (calendar != null) calendar.close();
        picker = null;
        calendar = null;
        pause();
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
