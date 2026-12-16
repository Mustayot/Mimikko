package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.DatePickerDialog;
import android.app.TimePickerDialog;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.text.InputFilter;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Switch;

import com.android.launcher3.R;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Locale;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/** M221 title, time and recurrence in one private form, with one explicit save. */
final class ScheduleEditor extends AlertDialog {
    interface Commit {
        void write(ScheduleDraft.Submit selected, AlarmTone tone, String incomingGrant);
    }

    private enum Result { SAVED, STALE, ZONE_CHANGED, TONE_UNAVAILABLE, UNCONFIRMED }

    private static final Executor STORAGE = Executors.newSingleThreadExecutor();
    private final Activity owner;
    private final ScheduleDraft draft;
    private final Commit commit;
    private final EditText title;
    private final Button date, time, tone;
    private final AlarmToneEditor toneEditor;
    private final RadioButton once, recurring;
    private final WeekStrip week;
    private final Switch vibration;
    private final TextView error;
    private AlertDialog picker;
    private boolean saving, terminal, saveConfirmed;

    ScheduleEditor(Activity owner, int heading, ScheduleDraft draft, AlarmTone initialTone, Commit commit) {
        super(owner);
        this.owner = owner;
        this.draft = draft;
        this.commit = commit;
        setTitle(heading);
        setCanceledOnTouchOutside(false);

        LinearLayout body = new LinearLayout(owner);
        body.setOrientation(LinearLayout.VERTICAL);
        int inset = Math.round(16 * owner.getResources().getDisplayMetrics().density);
        body.setPadding(inset, 0, inset, inset);
        TextView label = new TextView(owner);
        label.setText(R.string.schedule_form_label);
        body.addView(label);
        title = new EditText(owner);
        title.setId(View.generateViewId());
        label.setLabelFor(title.getId());
        title.setSingleLine(true);
        title.setText(draft.initialLabel);
        title.setFilters(new InputFilter[]{new InputFilter.LengthFilter(draft.titleLimit())});
        if (draft.editableTitle()) {
            body.addView(title);
        } else {
            TextView fixed = new TextView(owner);
            fixed.setId(View.generateViewId());
            label.setLabelFor(fixed.getId());
            fixed.setText(draft.initialLabel);
            body.addView(fixed);
        }

        RadioGroup modes = new RadioGroup(owner);
        once = mode(R.string.roster_once);
        recurring = mode(R.string.roster_weekly);
        modes.addView(once);
        modes.addView(recurring);
        once.setOnClickListener(v -> { draft.repeat(false); refresh(); });
        recurring.setOnClickListener(v -> { draft.repeat(true); refresh(); });
        if (draft.flexible()) body.addView(modes);

        time = field(this::timePicker);
        date = field(this::datePicker);
        body.addView(time);
        body.addView(date);
        week = new WeekStrip(owner, draft.defaultWeek);
        body.addView(week);
        toneEditor = new AlarmToneEditor(owner, initialTone, this::liveForm, this::refresh, this::fail);
        tone = field(() -> toneEditor.open(this::showPicker));
        body.addView(tone);
        vibration = new Switch(owner);
        vibration.setMinHeight(3 * inset);
        vibration.setText(toneEditor.hasMotor() ? R.string.schedule_vibration
                : R.string.schedule_vibration_unavailable);
        vibration.setOnCheckedChangeListener((button, checked) -> {
            if (checked != toneEditor.current().vibrate) {
                toneEditor.vibration(checked);
                refresh();
            }
        });
        body.addView(vibration);
        TextView signalNote = new TextView(owner);
        signalNote.setText(R.string.schedule_tone_scope);
        body.addView(signalNote);
        error = new TextView(owner);
        error.setVisibility(View.GONE);
        error.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
        body.addView(error);

        ScrollView scroll = new ScrollView(owner);
        scroll.setFillViewport(true);
        scroll.addView(body);
        setView(scroll);
        setButton(BUTTON_POSITIVE, owner.getString(R.string.schedule_form_save), (d, which) -> { });
        setButton(BUTTON_NEGATIVE, owner.getString(android.R.string.cancel), (d, which) -> { });
        refresh();
    }

    private RadioButton mode(int text) {
        RadioButton control = new RadioButton(owner);
        control.setId(View.generateViewId());
        control.setText(text);
        return control;
    }

    private Button field(Runnable clicked) {
        Button control = new Button(owner);
        control.setAllCaps(false);
        control.setOnClickListener(v -> {
            if (!saving && !terminal && picker == null && isShowing()) clicked.run();
        });
        return control;
    }

    void open() {
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        show();
        getButton(BUTTON_POSITIVE).setOnClickListener(v -> save());
        getButton(BUTTON_NEGATIVE).setOnClickListener(v -> dismiss());
    }

    private void refresh() {
        once.setChecked(!draft.weekly());
        recurring.setChecked(draft.weekly());
        date.setVisibility(draft.weekly() ? View.GONE : View.VISIBLE);
        week.setVisibility(draft.weekly() ? View.VISIBLE : View.GONE);
        date.setText(owner.getString(R.string.schedule_form_date, draft.date().toString()));
        time.setText(owner.getString(R.string.schedule_form_time,
                draft.time().format(DateTimeFormatter.ofPattern("HH:mm", Locale.getDefault()))));
        tone.setText(owner.getString(R.string.schedule_tone_row,
                owner.getString(toneEditor.label(toneEditor.current().mode))));
        AlarmTone signal = toneEditor.current();
        vibration.setVisibility(signal.mode == AlarmTone.Mode.VIBRATE ? View.GONE : View.VISIBLE);
        vibration.setChecked(signal.vibrate);
        vibration.setEnabled(!saving && !terminal && canToggleVibration());
        error.setVisibility(View.GONE);
    }

    private boolean canToggleVibration() {
        return toneEditor.current().mode != AlarmTone.Mode.UNAVAILABLE
                && (toneEditor.hasMotor() || toneEditor.current().vibrate);
    }

    private boolean liveForm() {
        return !saving && !terminal && isShowing() && !owner.isFinishing() && !owner.isDestroyed();
    }

    void toneResult(int request, int result, Intent data) {
        toneEditor.result(request, result, data);
    }

    private void timePicker() {
        TimePickerDialog dialog = new TimePickerDialog(owner, (view, hour, minute) -> {
            if (owner.isFinishing() || owner.isDestroyed() || !isShowing() || saving) return;
            draft.setTime(LocalTime.of(hour, minute));
            refresh();
        }, draft.time().getHour(), draft.time().getMinute(),
                android.text.format.DateFormat.is24HourFormat(owner));
        showPicker(dialog);
    }

    private void datePicker() {
        LocalDate day = draft.date();
        DatePickerDialog dialog = new DatePickerDialog(owner, (v, year, month, date) -> {
            if (owner.isFinishing() || owner.isDestroyed() || !isShowing() || saving) return;
            draft.setDate(LocalDate.of(year, month + 1, date));
            refresh();
        }, day.getYear(), day.getMonthValue() - 1, day.getDayOfMonth());
        showPicker(dialog);
    }

    private void showPicker(AlertDialog dialog) {
        picker = dialog;
        try {
            dialog.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
            dialog.setOnDismissListener(closed -> {
                if (picker == closed) picker = null;
            });
            dialog.show();
        } catch (RuntimeException unavailable) {
            picker = null;
            fail(R.string.tool_unavailable);
        }
    }

    @Override protected void onStop() {
        if (picker != null) picker.dismiss();
        toneEditor.retire();
        super.onStop();
    }

    private void save() {
        if (!liveForm() || picker != null || toneEditor.waiting()) return;
        ZonedDateTime now = ZonedDateTime.now();
        ScheduleDraft.Submit selected;
        try {
            selected = draft.submit(title.getText().toString(), week.committed(), now);
        } catch (ScheduleDraft.Invalid invalid) {
            switch (invalid.problem) {
                case TITLE:
                    title.setError(owner.getString(R.string.schedule_form_need_label));
                    title.requestFocus();
                    break;
                case WEEK:
                    fail(R.string.roster_need_day);
                    break;
                case PAST:
                    fail(R.string.schedule_form_past);
                    break;
                case CLOCK:
                    fail(R.string.schedule_form_clock_gap);
                    break;
            }
            return;
        }
        AlarmTone chosenTone = toneEditor.current();
        String incomingGrant = toneEditor.incomingGrant();
        saving = true;
        setCancelable(false);
        setControls(false);
        getButton(BUTTON_NEGATIVE).setEnabled(false);
        final Handler main = new Handler(Looper.getMainLooper());
        STORAGE.execute(() -> {
            Result result;
            try {
                if (!now.getZone().equals(ZoneId.systemDefault())) {
                    result = Result.ZONE_CHANGED;
                } else {
                    commit.write(selected, chosenTone, incomingGrant);
                    result = Result.SAVED;
                }
            } catch (AlarmToneGrants.Unavailable cannotRead) {
                result = Result.TONE_UNAVAILABLE;
            } catch (Planner.StaleEdit changed) {
                result = Result.STALE;
            } catch (RuntimeException unavailable) {
                result = Result.UNCONFIRMED;
            }
            Result answer = result;
            main.post(() -> completed(answer));
        });
    }

    private void setControls(boolean enabled) {
        title.setEnabled(enabled);
        once.setEnabled(enabled);
        recurring.setEnabled(enabled);
        date.setEnabled(enabled);
        time.setEnabled(enabled);
        tone.setEnabled(enabled);
        vibration.setEnabled(enabled && canToggleVibration());
        for (int i = 0; i < week.getChildCount(); i++) week.getChildAt(i).setEnabled(enabled);
        getButton(BUTTON_POSITIVE).setEnabled(enabled);
    }

    boolean saveConfirmed() { return saveConfirmed; }

    private void completed(Result result) {
        if (!isShowing() || owner.isFinishing() || owner.isDestroyed()) return;
        if (result == Result.SAVED) {
            saveConfirmed = true;
            dismiss();
            return;
        }
        saving = false;
        setCancelable(true);
        getButton(BUTTON_NEGATIVE).setEnabled(true);
        if (result == Result.ZONE_CHANGED || result == Result.TONE_UNAVAILABLE) {
            setControls(true);
            fail(result == Result.ZONE_CHANGED
                    ? R.string.schedule_form_zone_changed : R.string.schedule_tone_unavailable);
        } else {
            // A failed acknowledgement is not permission to retry a possibly saved new row.
            terminal = true;
            fail(result == Result.STALE ? R.string.schedule_form_stale : R.string.schedule_form_unconfirmed);
        }
    }

    private void fail(int message) {
        error.setText(message);
        error.setVisibility(View.VISIBLE);
    }
}
