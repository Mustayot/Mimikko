package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.DatePickerDialog;
import android.app.TimePickerDialog;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.InputFilter;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;

import com.android.launcher3.R;
import com.android.launcher3.RosterSkin;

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
    private final View rosterPage;
    private final Button pageBack, pageSave;
    private AlertDialog picker;
    private Object pickerTicket;
    private boolean saving, terminal, saveConfirmed;
    private boolean useInitialDocument;

    ScheduleEditor(Activity owner, int heading, ScheduleDraft draft, AlarmTone initialTone,
            boolean reopening, Commit commit) {
        super(owner, draft.template == null ? 0 : android.R.style.Theme_Material_Light_NoActionBar);
        this.owner = owner;
        this.draft = draft;
        this.commit = commit;
        setCanceledOnTouchOutside(false);
        Context context = formContext();
        LinearLayout body = new LinearLayout(context);
        body.setOrientation(LinearLayout.VERTICAL);
        int inset = dp(16);
        body.setPadding(inset, 0, inset, inset);
        TextView label = new TextView(context);
        label.setText(R.string.schedule_form_label);
        previewTime = new TextView(context);
        previewTitle = new TextView(context);
        clearTitle = new Button(context);
        if (draft.template != null) addPreview(body);
        title = new EditText(context);
        title.setId(View.generateViewId());
        label.setLabelFor(title.getId());
        title.setSingleLine(true);
        // M220 seeds the schedule entity, but M221 populates the Custom field only on reopen.
        useInitialDocument = !reopening && draft.flexible();
        title.setText(useInitialDocument ? "" : draft.initialLabel);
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
                    public void afterTextChanged(Editable text) {
                        // Once replaced, deleting the last character must not revive the preset.
                        if (title.length() != 0) useInitialDocument = false;
                        renderTitle();
                    }
                });
            }
        }
        renderTitle();

        RadioGroup modes = new RadioGroup(context);
        once = mode(R.string.roster_once);
        recurring = mode(R.string.roster_weekly);
        modes.addView(once);
        modes.addView(recurring);
        once.setOnClickListener(v -> { draft.repeat(false); refresh(); });
        recurring.setOnClickListener(v -> { draft.repeat(true); refresh(); });

        time = field(this::timePicker);
        date = field(this::datePicker);
        week = new WeekStrip(context, draft.defaultWeek);
        toneEditor = new AlarmToneEditor(owner, initialTone, draft.template, !reopening, this::liveForm, this::refresh, this::fail);
        tone = field(() -> toneEditor.open(this::showPicker));
        vibration = new Switch(context);
        vibration.setMinHeight(3 * inset);
        vibration.setText(toneEditor.hasMotor() ? R.string.schedule_vibration
                : R.string.schedule_vibration_unavailable);
        vibration.setOnCheckedChangeListener((button, checked) -> {
            if (checked != toneEditor.current().vibrate) {
                toneEditor.vibration(checked);
                refresh();
            }
        });
        TextView signalNote = new TextView(context);
        signalNote.setText(R.string.schedule_tone_scope);
        error = new TextView(context);
        error.setVisibility(View.GONE);
        error.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
        ScrollView scroll = new ScrollView(context);
        scroll.setFillViewport(true);
        scroll.addView(body);
        if (draft.template != null) {
            // be.xml: title (if editable), signal, vibration, time, then date or recurrence.
            body.addView(tone);
            body.addView(vibration);
            body.addView(signalNote);
            body.addView(time);
            if (draft.flexible()) body.addView(modes);
            body.addView(date);
            body.addView(week);

            LinearLayout page = new LinearLayout(context);
            page.setOrientation(LinearLayout.VERTICAL);
            page.setFitsSystemWindows(true);
            LinearLayout actions = new LinearLayout(context);
            pageBack = pageAction(R.string.schedule_editor_back, Gravity.START);
            pageSave = pageAction(R.string.schedule_form_save, Gravity.END);
            actions.addView(pageBack, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
            actions.addView(pageSave, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
            page.addView(actions);
            error.setPadding(inset, dp(4), inset, dp(8));
            page.addView(error);
            page.addView(scroll, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));
            rosterPage = page;
        } else {
            rosterPage = null;
            pageBack = pageSave = null;
            body.addView(time);
            body.addView(date);
            body.addView(week);
            body.addView(tone);
            body.addView(vibration);
            body.addView(signalNote);
            body.addView(error);
            setTitle(heading);
            setView(scroll);
            setButton(BUTTON_POSITIVE, owner.getString(R.string.schedule_form_save), (d, which) -> { });
            setButton(BUTTON_NEGATIVE, owner.getString(android.R.string.cancel), (d, which) -> { });
        }
        refresh();
    }

    private Context formContext() {
        return draft.template == null ? owner : getContext();
    }

    private int dp(int value) {
        return Math.round(value * owner.getResources().getDisplayMetrics().density);
    }

    private Button pageAction(int label, int side) {
        Button action = new Button(getContext());
        action.setAllCaps(false);
        action.setMinHeight(dp(48));
        action.setGravity(side | Gravity.CENTER_VERTICAL);
        action.setPadding(dp(16), 0, dp(16), 0);
        action.setText(label);
        return action;
    }

    private void addPreview(LinearLayout body) {
        int index = draft.template.ordinal();
        int art = RosterTemplates.readMarks(owner)[index];
        if (art != 0) {
            ImageView image = new ImageView(getContext());
            image.setImageResource(art);
            image.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
            LinearLayout.LayoutParams mark = new LinearLayout.LayoutParams(dp(110), dp(110));
            mark.gravity = Gravity.CENTER_HORIZONTAL;
            mark.setMargins(0, dp(16), 0, dp(16));
            body.addView(image, mark);
        }
        TextView template = new TextView(getContext());
        template.setText(owner.getResources().getStringArray(R.array.roster_templates)[index]);
        template.setTextSize(15);
        template.setGravity(Gravity.CENTER);
        template.setPadding(0, dp(8), 0, 0);
        previewTitle.setTextSize(13);
        previewTitle.setGravity(Gravity.CENTER);
        previewTime.setTextSize(40);
        previewTime.setGravity(Gravity.CENTER);
        previewTime.setPadding(0, 0, 0, dp(20));
        body.addView(template);
        body.addView(previewTitle);
        body.addView(previewTime);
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
        previewTitle.setText(document());
        clearTitle.setEnabled(!text.isEmpty() && !saving && !terminal);
    }

    private String document() {
        return useInitialDocument ? draft.initialLabel : title.getText().toString();
    }

    private void clearReminderTitle() {
        if (draft.flexible() && liveForm() && picker == null && !toneEditor.waiting()
                && title.hasWindowFocus() && title.getText().length() > 0) title.setText("");
    }

    private RadioButton mode(int text) {
        RadioButton control = new RadioButton(formContext());
        control.setId(View.generateViewId());
        control.setText(text);
        return control;
    }

    private Button field(Runnable clicked) {
        Button control = new Button(formContext());
        control.setAllCaps(false);
        control.setOnClickListener(v -> {
            if (!saving && !terminal && picker == null && isShowing()) clicked.run();
        });
        return control;
    }

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        if (rosterPage != null) {
            // The unused AlertController has no text input. Its IME flag must not
            // carry over to the full native page that actually contains EditText.
            getWindow().clearFlags(WindowManager.LayoutParams.FLAG_ALT_FOCUSABLE_IM);
            setContentView(rosterPage);
        }
    }

    void open() {
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        if (rosterPage != null) {
            getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE
                    | WindowManager.LayoutParams.SOFT_INPUT_STATE_HIDDEN);
        }
        show();
        if (rosterPage != null) {
            RosterSkin.bind(owner, getWindow(), rosterPage, (View) pageBack.getParent(), null, new TextView[0], once, recurring, vibration);
            getWindow().setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
            pageSave.setOnClickListener(v -> {
                if (ownsPageAction(v)) save();
            });
            pageBack.setOnClickListener(v -> {
                if (ownsPageAction(v)) dismiss();
            });
        } else {
            getButton(BUTTON_POSITIVE).setOnClickListener(v -> save());
            getButton(BUTTON_NEGATIVE).setOnClickListener(v -> dismiss());
        }
    }

    private boolean ownsPageAction(View action) {
        return !saving && isShowing() && picker == null && !toneEditor.waiting()
                && !owner.isFinishing() && !owner.isDestroyed()
                && action.isAttachedToWindow() && action.isShown() && action.hasWindowFocus();
    }

    @Override public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus && toneEditor != null && liveForm() && picker == null && !toneEditor.waiting()
                && toneEditor.refreshDefault()) {
            refresh();
            fail(R.string.schedule_tone_default_changed);
        }
    }

    @Override public void onBackPressed() {
        if (rosterPage == null) super.onBackPressed();
        else if (ownsPageAction(pageBack)) dismiss();
    }

    private Button saveControl() {
        return pageSave == null ? getButton(BUTTON_POSITIVE) : pageSave;
    }

    private Button backControl() {
        return pageBack == null ? getButton(BUTTON_NEGATIVE) : pageBack;
    }

    private void refresh() {
        toneEditor.refreshDefault();
        once.setChecked(!draft.weekly());
        recurring.setChecked(draft.weekly());
        date.setVisibility(draft.weekly() ? View.GONE : View.VISIBLE);
        week.setVisibility(draft.weekly() ? View.VISIBLE : View.GONE);
        date.setText(owner.getString(R.string.schedule_form_date, draft.date().toString()));
        String clock = draft.time().format(DateTimeFormatter.ofPattern("HH:mm", Locale.getDefault()));
        time.setText(owner.getString(R.string.schedule_form_time, clock));
        if (draft.template != null) previewTime.setText(clock);
        tone.setText(owner.getString(R.string.schedule_tone_row,
                owner.getString(toneEditor.currentLabel())));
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
        if (!toneEditor.reviewForSave()) {
            refresh();
            fail(R.string.schedule_tone_default_changed);
            return;
        }
        ZonedDateTime now = ZonedDateTime.now();
        ScheduleDraft.Submit selected;
        try {
            selected = draft.submit(document(), week.committed(), now);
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
        backControl().setEnabled(false);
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
        saveControl().setEnabled(enabled);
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
        backControl().setEnabled(true);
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
