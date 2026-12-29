package org.mimikko.launcher.planner;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;
import com.android.launcher3.RosterSkin;

import java.text.DateFormat;
import java.time.Instant;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.FormatStyle;
import java.util.Date;

public final class PlannerActivity extends Activity {
    private static final int[] TYPES = {R.string.plan_note, R.string.plan_todo,
            R.string.plan_event, R.string.plan_alarm};
    private static final int[] STATES = {R.string.plan_local, R.string.plan_wait,
            R.string.plan_requested, R.string.plan_blocked, R.string.plan_consumed, R.string.plan_done};
    private static final String OPEN_NOTEBOOK = "open_notebook";
    private static final String DUTY_ROSTER = "duty_roster";
    private static final String NOTES_BACKUP = "notes_backup";
    private static final String BACKUP_PENDING = "notes_backup_pending";
    private static final String ROSTER_CALENDAR = "roster_calendar";
    private LinearLayout list;
    private ScrollView plannerPage;
    private boolean roster;
    private Planner planner;
    private RosterView rosterView;
    private AlertDialog birthdayRearm;
    private AlertDialog rosterRepeatChoice;
    private NotebookActions actions;
    private NotebookView notebook;
    private AlarmScreen alarmScreen;
    private ScheduleEditor scheduleEditor;
    private NotebookBackupFlow notesBackup;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Runnable refresh = () -> guard(this::render);
    private final Runnable journalChanged = () -> {
        main.removeCallbacks(refresh);
        main.post(refresh);
    };

    public static void open(Context context) {
        context.startActivity(new Intent(context, PlannerActivity.class));
    }

    /** No document or journal payload is placed in this intent. */
    public static void openNotebook(Context context) {
        context.startActivity(new Intent(context, PlannerActivity.class).putExtra(OPEN_NOTEBOOK, true));
    }

    public static void openNotesBackup(Context context) {
        context.startActivity(new Intent(context, PlannerActivity.class).putExtra(NOTES_BACKUP, true));
    }

    public static void openRoster(Context context) {
        openRoster(context, null);
    }

    public static void openRoster(Context context, Bundle launchOptions) {
        Intent request = new Intent(context, PlannerActivity.class).putExtra(DUTY_ROSTER, true);
        if (launchOptions == null) context.startActivity(request);
        else context.startActivity(request, launchOptions);
    }

    static boolean fromDelivery(Intent intent) {
        return AlarmTarget.ACTION.equals(intent.getAction()) && intent.getBooleanExtra(AlarmTarget.DELIVERED, false);
    }

    static Intent alertIntent(Context context, Reminder item) {
        AlarmTarget target = new AlarmTarget(item.id, item.version);
        return new Intent(context, PlannerActivity.class).setAction(AlarmTarget.ACTION)
                .setData(Uri.parse(target.uri()));
    }

    private void openAlert(Reminder item) {
        startActivity(alertIntent(this, item));
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        planner = Planner.get(this);
        actions = new NotebookActions(this, planner, this::render, this::closeNotebook, this::guard,
                item -> edit(item.kind, item));
        roster = getIntent().getBooleanExtra(DUTY_ROSTER, false);
        ScrollView scroll = new ScrollView(this);
        scroll.setFitsSystemWindows(true);
        boolean alert = AlarmTarget.ACTION.equals(getIntent().getAction());
        NotebookBackupFlow.Page backupPage = !alert && getIntent().getBooleanExtra(NOTES_BACKUP, false)
                ? new NotebookBackupFlow.Page(this) : null;
        list = backupPage != null ? backupPage : new LinearLayout(this);
        list.setOrientation(LinearLayout.VERTICAL);
        int gap = Math.round(20 * getResources().getDisplayMetrics().density);
        if (!roster && !alert) list.setPadding(gap, gap * 2, gap, gap * 2);
        if (backupPage != null) {
            notesBackup = new NotebookBackupFlow(this, backupPage, planner,
                    saved != null && saved.getBoolean(BACKUP_PENDING, false));
        } else if (alert) {
            scroll.setBackgroundColor(0xff181619);
            scroll.setFillViewport(true);
            // A saved state restores the delivered screen, not a new tap on its notice.
            alarmScreen = new AlarmScreen(this, list, planner,
                    AlarmTarget.parse(getIntent().getDataString()), fromDelivery(getIntent()),
                    saved == null);
        } else if (roster) {
            setContentView(R.layout.roster_home);
            RosterSkin.bind(this, getWindow(), findViewById(R.id.roster_skin_page),
                    findViewById(R.id.roster_skin_heading), findViewById(R.id.roster_create), new TextView[0]);
            list = findViewById(R.id.roster_entries);
            rosterView = new RosterView(this, this::newTask, this::editRosterTask,
                    actions::confirmRosterDelete, this::toggle, this::openAlert, () -> guard(this::render));
            rosterView.bind(findViewById(R.id.roster_open_calendar), findViewById(R.id.roster_create));
            if (saved != null) rosterView.restoreCalendarWhenReady(saved.getLongArray(ROSTER_CALENDAR));
            return;
        }
        scroll.addView(list);
        plannerPage = scroll;
        setContentView(scroll);
    }

    @Override protected void onResume() {
        super.onResume();
        if (notesBackup != null) {
            notesBackup.resume();
            return;
        }
        if (rosterView != null) rosterView.resume();
        actions.resumeNotebookQuestions();
        planner.observe(journalChanged);
        if (alarmScreen != null) {
            // Opening or inspecting a live alert is not a scheduler reconciliation.
            alarmScreen.resume();
            return;
        }
        guard(() -> {
            planner.reconcile();
            render();
        });
    }

    @Override protected void onPause() {
        if (notesBackup != null) {
            notesBackup.pause();
            super.onPause();
            return;
        }
        actions.pauseNotebookQuestions();
        // Removal serializes with worker enqueues. No queued render can retain a paused host.
        planner.unobserve(journalChanged);
        main.removeCallbacks(refresh);
        if (alarmScreen != null) alarmScreen.pause();
        if (rosterView != null) rosterView.pause();
        cancelBirthdayRearm();
        dismissRosterRepeatChoice();
        actions.save();
        if (notebook != null) notebook.pauseProtection();
        super.onPause();
    }

    @Override public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (notesBackup != null) notesBackup.focusChanged(hasFocus);
        if (alarmScreen != null) alarmScreen.focusChanged(hasFocus);
        if (hasFocus && rosterView != null) rosterView.resumeCalendar();
    }

    @Override protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (notesBackup != null) {
            if (!notesBackup.outputResult(request, result, data)) notesBackup.result(request, result, data);
            return;
        }
        ScheduleEditor current = scheduleEditor;
        if (current != null) current.toneResult(request, result, data);
    }

    @Override protected void onSaveInstanceState(Bundle state) {
        super.onSaveInstanceState(state);
        if (notesBackup != null) state.putBoolean(BACKUP_PENDING, notesBackup.inProgress());
        if (rosterView != null) {
            long[] calendar = rosterView.saveCalendar();
            if (calendar != null) state.putLongArray(ROSTER_CALENDAR, calendar);
        }
    }

    @Override protected void onDestroy() {
        if (notesBackup != null) notesBackup.close();
        cancelBirthdayRearm();
        dismissRosterRepeatChoice();
        if (rosterView != null) rosterView.dismiss();
        if (scheduleEditor != null) scheduleEditor.dismiss();
        actions.dismiss();
        super.onDestroy();
    }

    @Override public void onBackPressed() {
        if (notesBackup != null) {
            notesBackup.close();
            finish();
            return;
        }
        if (rosterView != null && rosterView.closeOpenRow()) return;
        if (notebook == null) super.onBackPressed();
        else guard(notebook::back);
    }

    void closeNotebook() {
        notebook = null;
        if (getIntent().getBooleanExtra(OPEN_NOTEBOOK, false)) {
            finish();
        } else {
            setContentView(plannerPage);
            render();
        }
    }

    private void render() {
        main.removeCallbacks(refresh);
        if (alarmScreen != null) {
            alarmScreen.refresh();
            return;
        }
        if (notebook != null) {
            notebook.refresh();
            return;
        }
        list.removeAllViews();
        if (roster) {
            rosterView.render(list, planner.entries());
            notificationControls();
            return;
        }
        if (getIntent().getBooleanExtra(OPEN_NOTEBOOK, false)) {
            if (!isFinishing()) showNotebook();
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
        button(getString(R.string.book_title), this::showNotebook);
        notificationControls();
        for (Reminder entry : planner.entries()) {
            String date = entry.due == 0 ? "" : "\n" + DateFormat.getDateTimeInstance(
                    DateFormat.SHORT, DateFormat.SHORT).format(new Date(entry.due));
            String label = getString(TYPES[entry.kind.ordinal()]) + " · "
                    + getString(stateLabel(entry)) + date
                    + (entry.week == 0 ? "" : " · " + WeekPicker.summary(this, entry.week)) + "\n" + entry.text;
            if (entry.snoozeUntil != 0) label += "\n" + delayLabel(this, entry);
            button(label, () -> options(entry));
            if (entry.alertOpen) button(getString(R.string.alarm_alert_open, entry.text), () -> openAlert(entry));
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

    private void showNotebook() {
        if (notebook != null || isFinishing() || isDestroyed()) return;
        LinearLayout notebookPage = new LinearLayout(this);
        notebookPage.setOrientation(LinearLayout.VERTICAL);
        notebookPage.setFitsSystemWindows(true);
        notebookPage.setSaveFromParentEnabled(false);
        notebookPage.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO_EXCLUDE_DESCENDANTS);
        NotebookView view = new NotebookView(actions, notebookPage);
        setContentView(notebookPage);
        try {
            view.show();
            notebook = view;
            // Direct Notebook launch can render in onResume before decor attachment.
            // Mount the chooser only once the same page belongs to the secure window.
            if (!notebookPage.isAttachedToWindow()) {
                notebookPage.post(() -> {
                    if (notebook == view && notebookPage.isAttachedToWindow()
                            && !isFinishing() && !isDestroyed()) guard(view::refresh);
                });
            }
        } catch (RuntimeException failure) {
            if (getIntent().getBooleanExtra(OPEN_NOTEBOOK, false)) finish();
            else setContentView(plannerPage);
            throw failure;
        }
    }

    private void button(String text, Runnable action) {
        Button view = new Button(this);
        view.setAllCaps(false);
        view.setText(text);
        view.setOnClickListener(v -> guard(action));
        list.addView(view);
    }

    void options(Reminder item) {
        actions.options(item);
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
        if (roster && item.week != 0 && (item.snoozeUntil != 0 || item.pending())) {
            guard(() -> openRosterRepeatChoice(item));
        } else if (item.snoozeUntil != 0) {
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
            if (!offerBirthdayRearm(item)) edit(item.kind, item);
        } else {
            guard(() -> {
                planner.toggle(item);
                render();
            });
        }
    }

    private void openRosterRepeatChoice(Reminder item) {
        if (rosterRepeatChoice != null || isFinishing() || isDestroyed()) return;
        boolean snoozed = item.snoozeUntil != 0;
        CharSequence[] choices = snoozed
                ? new CharSequence[]{getString(R.string.roster_delay_only), getString(R.string.roster_delay_disable)}
                : getResources().getTextArray(R.array.roster_stop);
        AlertDialog prompt = new AlertDialog.Builder(this).setTitle(item.text)
                .setItems(choices, null)
                .setNegativeButton(android.R.string.cancel, null)
                .create();
        NotebookActions.secure(prompt);
        rosterRepeatChoice = prompt;
        prompt.setOnDismissListener(d -> {
            if (rosterRepeatChoice == prompt) rosterRepeatChoice = null;
        });
        try {
            prompt.show();
            prompt.getButton(AlertDialog.BUTTON_NEGATIVE).setOnClickListener(v -> {
                if (ownsRosterRepeatChoice(prompt, v)) dismissRosterRepeatChoice();
            });
            prompt.getListView().setOnItemClickListener((list, row, which, id) -> {
                if (!ownsRosterRepeatChoice(prompt, list) || !ownsRosterRepeatChoice(prompt, row)
                        || list != prompt.getListView() || row.getParent() != list
                        || (which != 0 && which != 1)) return;
                dismissRosterRepeatChoice();
                guard(() -> {
                    if (which == 1) planner.toggle(item);
                    else if (snoozed) planner.act(item.id, item.version, AlarmAction.CANCEL_DELAY);
                    else planner.skip(item);
                    render();
                });
            });
        } catch (RuntimeException unavailable) {
            if (rosterRepeatChoice == prompt) dismissRosterRepeatChoice();
            throw unavailable;
        }
    }

    private boolean ownsRosterRepeatChoice(AlertDialog prompt, View action) {
        return rosterRepeatChoice == prompt && prompt.isShowing() && !isFinishing() && !isDestroyed()
                && action != null && action.isAttachedToWindow() && action.isShown() && action.hasWindowFocus();
    }

    private void dismissRosterRepeatChoice() {
        AlertDialog prompt = rosterRepeatChoice;
        rosterRepeatChoice = null;
        if (prompt != null) prompt.dismiss();
    }

    private boolean offerBirthdayRearm(Reminder item) {
        if (!roster || isFinishing() || isDestroyed()) return false;
        if (birthdayRearm != null) return true;
        ZonedDateTime reviewed = Roster.birthdayRearmDate(item, ZonedDateTime.now());
        if (reviewed == null) return false;
        String date = reviewed.format(DateTimeFormatter.ofLocalizedDateTime(FormatStyle.MEDIUM, FormatStyle.SHORT));
        AlertDialog prompt = new AlertDialog.Builder(this)
                .setTitle(R.string.roster_birthday_rearm_title)
                .setMessage(getString(R.string.roster_birthday_rearm_review, item.text, date))
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.roster_birthday_rearm_apply, null)
                .create();
        NotebookActions.secure(prompt);
        birthdayRearm = prompt;
        prompt.setOnDismissListener(d -> {
            if (birthdayRearm == prompt) birthdayRearm = null;
        });
        try {
            prompt.show();
            prompt.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> {
                if (birthdayRearm != prompt || !prompt.isShowing() || isFinishing() || isDestroyed()
                        || !v.isAttachedToWindow() || !v.isShown() || !v.hasWindowFocus()) return;
                cancelBirthdayRearm();
                guard(() -> {
                    planner.rearmBirthday(item, reviewed);
                    render();
                });
            });
        } catch (RuntimeException unavailable) {
            cancelBirthdayRearm();
            return false;
        }
        return true;
    }

    private void cancelBirthdayRearm() {
        AlertDialog prompt = birthdayRearm;
        birthdayRearm = null;
        if (prompt != null) prompt.dismiss();
    }

    private void editRosterTask(Reminder item) {
        if (Reminder.timed(item.kind)) edit(item.kind, item);
    }

    private void newTask(Roster.Template type, String label, int request, RosterTaskPicker.Result result) {
        // Original M220 derives its template from current time, not a calendar day argument.
        edit(Reminder.Kind.EVENT, null, label,
                type.suggestion(ZonedDateTime.now()).toInstant().toEpochMilli(), type, request, result);
    }

    void edit(Reminder.Kind kind, Reminder item) {
        if (!Reminder.timed(kind)) {
            guard(() -> actions.edit(kind, item, null));
            return;
        }
        edit(kind, item, item == null ? "" : item.text,
                item == null ? System.currentTimeMillis() + 3600000 : item.due,
                item == null ? null : item.template, 0, null);
    }

    private void edit(Reminder.Kind kind, Reminder item, String initial, long suggested,
            Roster.Template type, int request, RosterTaskPicker.Result result) {
        if (scheduleEditor != null || isFinishing() || isDestroyed()) {
            if (result != null) result.finish(request, RESULT_CANCELED);
            return;
        }
        int week = item == null ? type == null ? 0 : type.week : item.week;
        ZonedDateTime time = Instant.ofEpochMilli(suggested).atZone(ZoneId.systemDefault());
        ScheduleDraft draft = new ScheduleDraft(type, initial, time, week);
        AlarmTone initialTone;
        try {
            initialTone = planner.tone(item);
        } catch (RuntimeException staleOrUnavailable) {
            if (result != null) result.finish(request, RESULT_CANCELED);
            Toast.makeText(this, R.string.plan_error, Toast.LENGTH_LONG).show();
            return;
        }
        ScheduleEditor editor = new ScheduleEditor(this, TYPES[kind.ordinal()], draft, initialTone,
                item != null, (selected, tone, incomingGrant) -> planner.saveWithTone(item, kind, type, selected.label,
                        selected.time, selected.weekdays, tone, incomingGrant));
        scheduleEditor = editor;
        editor.setOnDismissListener(closed -> {
            if (scheduleEditor != closed) return;
            scheduleEditor = null;
            if (result != null) result.finish(request, editor.saveConfirmed() ? RESULT_OK : RESULT_CANCELED);
        });
        try {
            editor.open();
        } catch (RuntimeException unavailable) {
            scheduleEditor = null;
            editor.dismiss();
            if (result != null) result.finish(request, RESULT_CANCELED);
            Toast.makeText(this, R.string.plan_error, Toast.LENGTH_LONG).show();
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
