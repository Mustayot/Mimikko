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
import android.os.Handler;
import android.os.Looper;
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
    private RosterView rosterView;
    private TodoEditor todoEditor;
    private NoteEditor noteEditor;
    private NotebookView notebook;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Runnable refresh = () -> guard(this::render);
    private final Runnable journalChanged = () -> {
        main.removeCallbacks(refresh);
        main.post(refresh);
    };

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
        planner.observe(journalChanged);
        guard(() -> {
            planner.reconcile();
            render();
        });
    }

    @Override protected void onPause() {
        // Removal serializes with worker enqueues. No queued render can retain a paused host.
        planner.unobserve(journalChanged);
        main.removeCallbacks(refresh);
        if (todoEditor != null) todoEditor.onPause();
        if (noteEditor != null) noteEditor.onPause();
        super.onPause();
    }

    @Override public void onBackPressed() {
        if (notebook == null) super.onBackPressed();
        else guard(notebook::back);
    }

    void closeNotebook() {
        notebook = null;
        render();
    }

    private void render() {
        main.removeCallbacks(refresh);
        if (notebook != null) {
            notebook.refresh();
            return;
        }
        list.removeAllViews();
        if (roster) {
            if (rosterView == null) {
                rosterView = new RosterView(this, this::newTask, this::options, this::toggle);
            }
            rosterView.render(list, planner.entries());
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
        button(getString(R.string.book_title), () -> {
            notebook = new NotebookView(this, planner, list);
            notebook.show();
        });
        notificationControls();
        for (Reminder entry : planner.entries()) {
            String date = entry.due == 0 ? "" : "\n" + DateFormat.getDateTimeInstance(
                    DateFormat.SHORT, DateFormat.SHORT).format(new Date(entry.due));
            String label = getString(TYPES[entry.kind.ordinal()]) + " · "
                    + getString(stateLabel(entry)) + date
                    + (entry.week == 0 ? "" : " · " + WeekPicker.summary(this, entry.week)) + "\n" + entry.text;
            if (entry.snoozeUntil != 0) label += "\n" + delayLabel(this, entry);
            button(label, () -> options(entry));
            if (entry.snoozeUntil != 0) {
                button(getString(R.string.alarm_cancel), () -> cancelDelay(entry));
            }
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

    void options(Reminder item) {
        options(item, null);
    }

    void options(Reminder item, Runnable move) {
        AlertDialog.Builder actions = new AlertDialog.Builder(this);
        if (move == null) actions.setMessage(item.text);
        else actions.setTitle(item.text).setItems(new String[]{getString(R.string.book_folder_move)},
                (dialog, which) -> guard(move));
        AlertDialog menu = actions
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
                        })).setNegativeButton(android.R.string.cancel, null).show()).create();
        privateDialog(menu);
    }

    void privateDialog(AlertDialog dialog) {
        if (dialog.getWindow() != null) dialog.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        dialog.show();
    }

    static String delayLabel(Context context, Reminder item) {
        String time = android.text.format.DateFormat.getTimeFormat(context).format(new Date(item.snoozeUntil));
        return context.getString(R.string.alarm_delay_time, time);
    }

    private void cancelDelay(Reminder item) {
        new AlertDialog.Builder(this).setTitle(item.text).setMessage(R.string.alarm_cancel_prompt)
                .setPositiveButton(R.string.alarm_cancel, (d, which) -> guard(() -> {
                    planner.act(item.id, item.version, AlarmAction.CANCEL_DELAY);
                    render();
                })).setNegativeButton(android.R.string.cancel, null).show();
    }

    private void toggle(Reminder item) {
        if (item.snoozeUntil != 0) {
            cancelDelay(item);
        } else if (item.pending() && item.week != 0) {
            // ScheduleListAdapter: skipping once keeps the switch on. Cancel changes nothing.
            new AlertDialog.Builder(this).setTitle(item.text)
                    .setItems(R.array.roster_stop, (d, which) -> guard(() -> {
                        if (which == 0) planner.skip(item);
                        else planner.toggle(item);
                        render();
                    })).setNegativeButton(android.R.string.cancel, null).show();
        } else if (!item.pending() && item.week == 0 && item.due <= System.currentTimeMillis()) {
            edit(item.kind, item);
        } else {
            guard(() -> {
                planner.toggle(item);
                render();
            });
        }
    }

    private void newTask(Roster.Template type, String label) {
        edit(Reminder.Kind.EVENT, null, label,
                type.suggestion(ZonedDateTime.now()).toInstant().toEpochMilli(), type);
    }

    void edit(Reminder.Kind kind, Reminder item) {
        edit(kind, item, null);
    }

    void edit(Reminder.Kind kind, Reminder item, FolderIndex.Folder folder) {
        if (kind == Reminder.Kind.NOTE) {
            guard(() -> {
                NoteEditor editor = new NoteEditor(this, planner, item, folder);
                noteEditor = editor;
                editor.show(() -> {
                    if (noteEditor == editor) noteEditor = null;
                });
            });
            return;
        }
        if (kind == Reminder.Kind.TODO) {
            guard(() -> {
                todoEditor = new TodoEditor(this, planner, item, folder);
                todoEditor.show(() -> todoEditor = null);
            });
            return;
        }
        edit(kind, item, item == null ? "" : item.text,
                item == null ? System.currentTimeMillis() + 3600000 : item.due,
                item == null ? null : item.template);
    }

    private void edit(Reminder.Kind kind, Reminder item, String initial, long suggested,
            Roster.Template type) {
        EditText editor = new EditText(this);
        editor.setFilters(new InputFilter[]{new InputFilter.LengthFilter(1024)});
        editor.setHint(TYPES[kind.ordinal()]);
        editor.setText(initial);
        new AlertDialog.Builder(this).setTitle(TYPES[kind.ordinal()]).setView(editor)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (d, i) -> guard(() -> {
                    String text = editor.getText().toString().trim();
                    if (text.isEmpty()) throw new IllegalArgumentException();
                    if (type == null) {
                        dateAndTime(kind, item, text, suggested, null, 0);
                    } else {
                        WeekPicker.choose(this, type, item == null ? type.week : item.week,
                                week -> dateAndTime(kind, item, text, suggested, type, week));
                    }
                })).show();
    }

    private void dateAndTime(Reminder.Kind kind, Reminder item, String text, long suggested,
            Roster.Template type, int week) {
        Calendar date = Calendar.getInstance();
        date.setTimeInMillis(suggested);
        int initialHour = date.get(Calendar.HOUR_OF_DAY);
        int initialMinute = date.get(Calendar.MINUTE);
        Runnable pickTime = () -> new TimePickerDialog(this, (time, hour, minute) -> guard(() -> {
            date.set(Calendar.HOUR_OF_DAY, hour);
            date.set(Calendar.MINUTE, minute);
            date.set(Calendar.SECOND, 0);
            date.set(Calendar.MILLISECOND, 0);
            if (type == null) planner.save(item, kind, text, date.getTimeInMillis(), false);
            else planner.saveTask(item, type, text, date.getTimeInMillis(), week);
            render();
        }), initialHour, initialMinute, android.text.format.DateFormat.is24HourFormat(this)).show();
        if (week != 0) {
            date.setTimeInMillis(System.currentTimeMillis());
            pickTime.run();
        } else {
            new DatePickerDialog(this, (v, year, month, day) -> {
                date.clear();
                date.setLenient(false);
                date.set(year, month, day);
                pickTime.run();
            }, date.get(Calendar.YEAR), date.get(Calendar.MONTH), date.get(Calendar.DAY_OF_MONTH)).show();
        }
    }

    void guard(Runnable action) {
        try {
            action.run();
        } catch (Planner.StaleEdit stale) {
            // The pending editor or disable dialog belongs to an older generation. Never
            // replay its choice against a newer occurrence; let the user decide again.
            refresh.run();
            Toast.makeText(this, R.string.plan_error, Toast.LENGTH_LONG).show();
        } catch (RuntimeException failure) {
            Toast.makeText(this, R.string.plan_error, Toast.LENGTH_LONG).show();
        }
    }
}
