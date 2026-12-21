package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.DatePickerDialog;
import android.app.TimePickerDialog;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.InputFilter;
import android.text.TextWatcher;
import android.content.Context;
import android.view.inputmethod.InputMethodManager;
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
    private final TextView previewTime, previewTitle;
    private final Button clearTitle;
    private final Button date, time, tone;
    private final AlarmToneEditor toneEditor;
    private final RadioButton once, recurring;
    private final WeekStrip week;
    private final Switch vibration;
    private final TextView error;
    private AlertDialog picker;
    private Object pickerTicket;
    private boolean saving, terminal, saveConfirmed;

    ScheduleEditor(Activity owner, int heading, ScheduleDraft draft, AlarmTone initialTone,
            boolean reopening, Commit commit) {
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
        previewTime = new TextView(owner);
        previewTitle = new TextView(owner);
        clearTitle = new Button(owner);
        if (draft.template != null) {
            TextView type = new TextView(owner);
            type.setText(owner.getResources().getStringArray(R.array.roster_templates)[draft.template.ordinal()]);
            previewTime.setTextSize(30);
            previewTitle.setTextSize(16);
            body.addView(type);
            body.addView(previewTime);
            body.addView(previewTitle);
        }
        title = new EditText(owner);
        title.setId(View.generateViewId());
        label.setLabelFor(title.getId());
        title.setSingleLine(true);
        title.setText(draft.initialLabel);
        title.setFilters(new InputFilter[]{new InputFilter.LengthFilter(draft.titleLimit())});
        placeReopenedTitleCaret(reopening);
        if (draft.editableTitle()) {
            body.addView(label);
            body.addView(title);
            if (draft.flexible()) {
                // M221 title row returns the caret to the end; the separate clear action never saves.
                label.setOnClickListener(v -> focusReminderTitle());
                clearTitle.setText(R.string.schedule_form_clear_title);
                clearTitle.setOnClickListener(v -> clearReminderTitle());
                body.addView(clearTitle);
                title.addTextChangedListener(new TextWatcher() {
                    public void beforeTextChanged(CharSequence s, int start, int count, int after) { }
                    public void onTextChanged(CharSequence s, int start, int before, int count) { }
                    public void afterTextChanged(Editable text) { renderTitle(); }
                });
            }
        }
        renderTitle();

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

    private void placeReopenedTitleCaret(boolean reopening) {
        // M221 awQ positions the saved editable text without requesting focus or opening the IME.
        if (reopening && draft.flexible()) title.setSelection(title.length());
    }

    private void focusReminderTitle() {
        if (!liveForm() || picker != null || toneEditor.waiting() || !title.hasWindowFocus()) return;
        if (!title.requestFocus()) return;
        title.setSelection(title.length());
        InputMethodManager ime = (InputMethodManager) owner.getSystemService(Context.INPUT_METHOD_SERVICE);
        if (ime != null) ime.showSoftInput(title, InputMethodManager.SHOW_IMPLICIT);
    }

    private void renderTitle() {
        if (draft.template == null) return;
        String text = title.getText().toString();
        previewTitle.setText(text);
        clearTitle.setEnabled(!text.isEmpty() && !saving && !terminal);
    }

    private void clearReminderTitle() {
        if (draft.flexible() && liveForm() && picker == null && !toneEditor.waiting()
                && title.hasWindowFocus() && title.getText().length() > 0) title.setText("");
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
        String clock = draft.time().format(DateTimeFormatter.ofPattern("HH:mm", Locale.getDefault()));
        time.setText(owner.getString(R.string.schedule_form_time, clock));
        if (draft.template != null) previewTime.setText(clock);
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
        Object ticket = new Object();
        if (draft.template != null) {
            ScheduleDateTimeSheet sheet = ScheduleDateTimeSheet.time(owner, draft.time(), selected -> {
                if (!ownsPicker(ticket)) return;
                draft.setTime(selected);
                refresh();
            });
            showOwnedPicker(sheet.dialog, ticket);
            if (sheet.dialog.isShowing()) sheet.position();
            return;
        }
        TimePickerDialog dialog = new TimePickerDialog(owner, (view, hour, minute) -> {
            if (!ownsPicker(ticket)) return;
            draft.setTime(LocalTime.of(hour, minute));
            refresh();
        }, draft.time().getHour(), draft.time().getMinute(),
                android.text.format.DateFormat.is24HourFormat(owner));
        showOwnedPicker(dialog, ticket);
    }

    private void datePicker() {
        LocalDate day = draft.date();
        Object ticket = new Object();
        if (draft.template != null) {
            ScheduleDateTimeSheet sheet = ScheduleDateTimeSheet.date(owner, day, selected -> {
                if (!ownsPicker(ticket)) return;
                draft.setDate(selected);
                refresh();
            });
            showOwnedPicker(sheet.dialog, ticket);
            if (sheet.dialog.isShowing()) sheet.position();
            return;
        }
        DatePickerDialog dialog = new DatePickerDialog(owner, (v, year, month, date) -> {
            if (!ownsPicker(ticket)) return;
            draft.setDate(LocalDate.of(year, month + 1, date));
            refresh();
        }, day.getYear(), day.getMonthValue() - 1, day.getDayOfMonth());
        showOwnedPicker(dialog, ticket);
    }

    private boolean ownsPicker(Object ticket) {
        return pickerTicket == ticket && picker != null && picker.isShowing() && liveForm();
    }

    private void showPicker(AlertDialog dialog) {
        showOwnedPicker(dialog, new Object());
    }

    private void showOwnedPicker(AlertDialog dialog, Object ticket) {
        picker = dialog;
        pickerTicket = ticket;
        try {
            dialog.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
            dialog.setOnDismissListener(closed -> {
                if (picker == closed) { picker = null; pickerTicket = null; }
            });
            dialog.show();
        } catch (RuntimeException unavailable) {
            picker = null;
            pickerTicket = null;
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
        clearTitle.setEnabled(enabled && title.getText().length() > 0);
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
