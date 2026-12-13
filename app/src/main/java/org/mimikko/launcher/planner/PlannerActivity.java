package org.mimikko.launcher.planner;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.DatePickerDialog;
import android.app.TimePickerDialog;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.provider.Settings;
import android.text.InputFilter;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;

import java.text.DateFormat;
import java.time.ZonedDateTime;
import java.util.Calendar;
import java.util.Date;

public final class PlannerActivity extends Activity {
    private static final int[] TYPES = {R.string.plan_note, R.string.plan_todo,
            R.string.plan_event, R.string.plan_alarm};
    private static final int[] STATES = {R.string.plan_local, R.string.plan_wait,
            R.string.plan_requested, R.string.plan_blocked, R.string.plan_consumed, R.string.plan_done};
    private static final String DUTY_ROSTER = "duty_roster";
    private LinearLayout list;
    private boolean roster;
    private Planner planner;

    public static void open(Context context) {
        context.startActivity(new Intent(context, PlannerActivity.class));
    }

    public static void openRoster(Context context) {
        context.startActivity(new Intent(context, PlannerActivity.class).putExtra(DUTY_ROSTER, true));
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        planner = Planner.get(this);
        roster = getIntent().getBooleanExtra(DUTY_ROSTER, false);
        ScrollView scroll = new ScrollView(this);
        scroll.setFitsSystemWindows(true);
        list = new LinearLayout(this);
        list.setOrientation(LinearLayout.VERTICAL);
        int gap = Math.round(20 * getResources().getDisplayMetrics().density);
        if (!roster) list.setPadding(gap, gap * 2, gap, gap * 2);
        scroll.addView(list);
        setContentView(scroll);
    }

    @Override protected void onResume() {
        super.onResume();
        guard(() -> {
            planner.reconcile();
            render();
        });
    }

    private void render() {
        list.removeAllViews();
        if (roster) {
            new RosterView(this, list, planner.entries(), this::newTask, this::options,
                    item -> guard(() -> {
                        if (!item.pending() && item.due <= System.currentTimeMillis()) {
                            edit(item.kind, item);
                            return;
                        }
                        planner.toggle(item);
                        render();
                    }));
            notificationControls();
            return;
        }
        button(getString(R.string.roster_title), () -> openRoster(this));
        TextView heading = new TextView(this);
        heading.setText(R.string.plan_help);
        heading.setTextSize(17);
        list.addView(heading);
        for (Reminder.Kind kind : Reminder.Kind.values()) {
            button("+ " + getString(TYPES[kind.ordinal()]), () -> edit(kind, null));
        }
        notificationControls();
        for (Reminder entry : planner.entries()) {
            String date = entry.due == 0 ? "" : "\n" + DateFormat.getDateTimeInstance(
                    DateFormat.SHORT, DateFormat.SHORT).format(new Date(entry.due));
            String label = getString(TYPES[entry.kind.ordinal()]) + " · "
                    + getString(stateLabel(entry)) + date + "\n" + entry.text;
            button(label, () -> options(entry));
        }
    }

    private void notificationControls() {
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS)
                != android.content.pm.PackageManager.PERMISSION_GRANTED) {
            button(getString(R.string.plan_ask), () ->
                    requestPermissions(new String[]{Manifest.permission.POST_NOTIFICATIONS}, 1));
        }
        button(getString(R.string.plan_permissions), () -> startActivity(
                new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE,
                        getPackageName())));
        button(getString(R.string.plan_refresh), () -> {
            planner.reconcile();
            render();
        });
    }

    static int stateLabel(Reminder entry) {
        if (Reminder.timed(entry.kind) && entry.state == Reminder.State.LOCAL) {
            return R.string.roster_disabled;
        }
        return STATES[entry.state.ordinal()];
    }

    private void button(String text, Runnable action) {
        Button view = new Button(this);
        view.setAllCaps(false);
        view.setText(text);
        view.setOnClickListener(v -> guard(action));
        list.addView(view);
    }

    private void options(Reminder item) {
        new AlertDialog.Builder(this).setMessage(item.text)
                .setPositiveButton(R.string.plan_edit, (d, i) -> edit(item.kind, item))
                .setNeutralButton(R.string.plan_done, (d, i) -> guard(() -> {
                    planner.save(item, item.kind, item.text, item.due, true);
                    render();
                }))
                .setNegativeButton(R.string.plan_delete, (d, i) -> new AlertDialog.Builder(this)
                        .setMessage(R.string.plan_confirm)
                        .setPositiveButton(R.string.plan_delete, (dialog, j) -> guard(() -> {
                            planner.delete(item);
                            render();
                        })).setNegativeButton(android.R.string.cancel, null).show()).show();
    }

    private void newTask(Roster.Template type, String label) {
        edit(Reminder.Kind.EVENT, null, label, type.suggestion(ZonedDateTime.now()).toInstant().toEpochMilli());
    }

    private void edit(Reminder.Kind kind, Reminder item) {
        edit(kind, item, item == null ? "" : item.text,
                item == null ? System.currentTimeMillis() + 3600000 : item.due);
    }

    private void edit(Reminder.Kind kind, Reminder item, String initial, long suggested) {
        EditText editor = new EditText(this);
        editor.setFilters(new InputFilter[]{new InputFilter.LengthFilter(1024)});
        editor.setHint(TYPES[kind.ordinal()]);
        editor.setText(initial);
        new AlertDialog.Builder(this).setTitle(TYPES[kind.ordinal()]).setView(editor)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (d, i) -> guard(() -> {
                    String text = editor.getText().toString().trim();
                    if (text.isEmpty()) throw new IllegalArgumentException();
                    if (!Reminder.timed(kind)) {
                        planner.save(item, kind, text, 0, false);
                        render();
                        return;
                    }
                    Calendar date = Calendar.getInstance();
                    date.setTimeInMillis(suggested);
                    new DatePickerDialog(this, (v, year, month, day) ->
                            new TimePickerDialog(this, (time, hour, minute) -> guard(() -> {
                                date.clear();
                                date.setLenient(false);
                                date.set(year, month, day, hour, minute);
                                planner.save(item, kind, text, date.getTimeInMillis(), false);
                                render();
                            }), date.get(Calendar.HOUR_OF_DAY), date.get(Calendar.MINUTE),
                                    android.text.format.DateFormat.is24HourFormat(this)).show(),
                            date.get(Calendar.YEAR), date.get(Calendar.MONTH), date.get(Calendar.DAY_OF_MONTH)).show();
                })).show();
    }

    private void guard(Runnable action) {
        try {
            action.run();
        } catch (RuntimeException failure) {
            Toast.makeText(this, R.string.plan_error, Toast.LENGTH_LONG).show();
        }
    }
}
