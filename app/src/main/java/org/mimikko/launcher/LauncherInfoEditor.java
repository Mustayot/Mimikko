package org.mimikko.launcher;

import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.DatePicker;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.Toast;
import android.window.OnBackInvokedDispatcher;

import com.android.launcher3.R;

import java.time.LocalDate;
import java.time.Year;
import java.util.Calendar;
import java.util.GregorianCalendar;
import java.util.concurrent.Executor;

/** Local entry to the three fields shared by M143 and M188. No account or login here. */
public final class LauncherInfoEditor extends AlertDialog {
    private final SharedPreferences preferences;
    private final Executor worker;
    private final LauncherInfo initial;
    private final EditText name;
    private final View nameRow;
    private final View clearName;
    private final Button career;
    private final Button birthday;
    private GuidePresenter.Career role;
    private LauncherInfo.Birthday selectedDay;
    private AlertDialog prompt;
    private BirthdayWheel pendingDay;
    private boolean saving;

    public static void attach(LinearLayout controls, AlertDialog owner, Executor worker) {
        Context context = controls.getContext();
        SharedPreferences preferences = context.getSharedPreferences(GuideProfile.FILE, Context.MODE_PRIVATE);
        if (LauncherInfo.read(preferences, Year.now().getValue()) == null) return;
        Button button = new Button(context);
        button.setText(R.string.launcher_info);
        button.setOnClickListener(v -> {
            // Re-read on every open. The owner may stay up through multiple edits.
            AlertDialog editor = open(context, worker);
            if (editor == null) {
                Toast.makeText(context, R.string.launcher_info_stale, Toast.LENGTH_LONG).show();
                return;
            }
            owner.setOnDismissListener(d -> editor.dismiss());
        });
        controls.addView(button);
    }

    /** Caller owns dismissal. Missing or invalid profiles are not created by opening the editor. */
    public static AlertDialog open(Context context, Executor worker) {
        return open(context, worker, null);
    }

    /** Reopen only an uncommitted, still-current draft supplied by the owning Activity. */
    public static LauncherInfoEditor open(Context context, Executor worker, Bundle saved) {
        SharedPreferences preferences = context.getSharedPreferences(GuideProfile.FILE, Context.MODE_PRIVATE);
        int year = Year.now().getValue();
        LauncherInfo snapshot = LauncherInfo.read(preferences, year);
        if (snapshot == null) return null;
        LauncherInfo.Draft draft = saved == null ? null : snapshot.restoreDraft(saved.getString("revision"),
                saved.getString("name"), saved.getInt("career", -1), saved.getLong("day", Long.MIN_VALUE), year);
        if (saved != null && draft == null) return null;
        LauncherInfoEditor editor = new LauncherInfoEditor(context, preferences, worker, snapshot);
        if (draft != null) {
            editor.name.setText(draft.name);
            editor.name.setSelection(editor.name.length());
            editor.role = draft.career;
            editor.selectedDay = editor.selectedDay.confirm(draft.date,
                    context.getResources().getConfiguration().getLocales().get(0));
            editor.render();
        }
        editor.open();
        if (draft != null) editor.restoreChoice(saved, year);
        return editor;
    }

    public Bundle saveDraft() {
        String revision = initial.revision();
        if (saving || !isShowing() || name.length() > LauncherInfo.MAX_DRAFT_NAME
                || revision.length() > LauncherInfo.MAX_DRAFT_NAME + 32) return null;
        Bundle draft = new Bundle();
        draft.putString("revision", revision);
        draft.putString("name", name.getText().toString());
        draft.putInt("career", role.ordinal());
        draft.putLong("day", selectedDay.date.toEpochDay());
        // A child selection is not an edit until the user confirms it.
        if (prompt != null && prompt.isShowing()) {
            if (pendingDay != null) {
                draft.putLong("pending_day", pendingDay.date().toEpochDay());
            } else if (prompt.getListView() != null) {
                draft.putInt("pending_career", prompt.getListView().getCheckedItemPosition());
            }
        }
        return draft;
    }

    private void restoreChoice(Bundle saved, int year) {
        if (saved.containsKey("pending_day") == saved.containsKey("pending_career")) return;
        if (saved.containsKey("pending_day")) {
            long day = saved.getLong("pending_day", Long.MIN_VALUE);
            if (day >= LocalDate.of(1900, 1, 1).toEpochDay()
                    && day <= LocalDate.of(year, 12, 31).toEpochDay()) {
                chooseDay(LocalDate.ofEpochDay(day));
            }
        } else {
            int index = saved.getInt("pending_career", -1);
            if (index >= 0 && index < GuidePresenter.Career.values().length) chooseRole(index);
        }
    }

    private LauncherInfoEditor(Context context, SharedPreferences preferences, Executor worker,
            LauncherInfo initial) {
        super(context);
        this.preferences = preferences;
        this.worker = worker;
        this.initial = initial;
        role = initial.career;
        LocalDate date = initial.date;
        selectedDay = new LauncherInfo.Birthday(date, context.getString(R.string.guide_chosen_date,
                date.getYear(), date.getMonthValue(), date.getDayOfMonth()));
        setCanceledOnTouchOutside(false);
        setTitle(R.string.launcher_info);
        View content = View.inflate(getContext(), R.layout.launcher_info, null);
        setView(content);
        name = content.findViewById(R.id.launcher_info_name);
        nameRow = content.findViewById(R.id.launcher_info_name_row);
        clearName = content.findViewById(R.id.launcher_info_clear);
        career = content.findViewById(R.id.launcher_info_career);
        birthday = content.findViewById(R.id.launcher_info_birthday);
        name.setText(initial.name);
        name.setSelection(name.length());
        nameRow.setOnClickListener(v -> {
            if (saving || !isShowing()) return;
            name.requestFocus();
            try {
                InputMethodManager ime = name.getContext().getSystemService(InputMethodManager.class);
                if (ime != null) ime.showSoftInput(name, 0);
            } catch (RuntimeException unavailable) {
                // The keyboard is optional. bgx.bY still returns to the cursor update.
            }
            name.setSelection(name.length());
        });
        // Observe only. EditText still handles the gesture, cursor placement and click.
        name.setOnTouchListener((v, event) -> {
            clearName.setVisibility(View.VISIBLE);
            return false;
        });
        name.setOnFocusChangeListener((v, focused) -> {
            if (!focused) clearName.setVisibility(View.GONE);
        });
        clearName.setOnClickListener(v -> name.setText(""));
        career.setOnClickListener(v -> chooseRole());
        birthday.setOnClickListener(v -> chooseDay());
        render();
        setButton(BUTTON_POSITIVE, context.getString(R.string.launcher_info_save),
                (dialog, which) -> { });
        setButton(BUTTON_NEGATIVE, context.getString(android.R.string.cancel),
                (dialog, which) -> { });
    }

    @Override protected void onStop() {
        // The parent may install its own dismissal listener on the P9 route.
        if (prompt != null) prompt.dismiss();
        prompt = null;
        pendingDay = null;
        super.onStop();
    }

    private void open() {
        show();
        // AlertDialog's default listeners dismiss even when validation or a commit fails.
        getButton(BUTTON_POSITIVE).setOnClickListener(v -> save());
        getButton(BUTTON_NEGATIVE).setOnClickListener(v -> back());
        if (Build.VERSION.SDK_INT >= 33) {
            // A keyboard shown after this dialog owns the first Back while editing.
            getWindow().getOnBackInvokedDispatcher().registerOnBackInvokedCallback(
                    OnBackInvokedDispatcher.PRIORITY_DEFAULT, this::back);
        }
    }

    @Override public void onBackPressed() {
        back();
    }

    private void back() {
        if (saving) return;
        if (!initial.changed(name.getText().toString(), role, selectedDay.date)) {
            dismiss();
            return;
        }
        pendingDay = null;
        prompt = new Builder(getContext()).setMessage(R.string.launcher_info_dirty)
                .setPositiveButton(R.string.launcher_info_save, (dialog, which) -> save())
                .setNegativeButton(R.string.launcher_info_discard, (dialog, which) -> dismiss())
                .show();
    }

    private String[] roles() {
        return new String[] {getContext().getString(R.string.guide_student),
                getContext().getString(R.string.guide_office),
                getContext().getString(R.string.guide_soho)};
    }

    private void render() {
        career.setText(getContext().getString(R.string.launcher_info_role, roles()[role.ordinal()]));
        birthday.setText(getContext().getString(R.string.launcher_info_day, selectedDay.label));
    }

    private void chooseRole() {
        chooseRole(role.ordinal());
    }

    private void chooseRole(int checked) {
        pendingDay = null;
        prompt = new Builder(getContext()).setTitle(R.string.guide_identity)
                .setSingleChoiceItems(roles(), checked, null)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (dialog, which) -> {
                    int index = ((AlertDialog) dialog).getListView().getCheckedItemPosition();
                    if (index >= 0) role = GuidePresenter.Career.values()[index];
                    render();
                }).show();
    }

    private void chooseDay() {
        chooseDay(selectedDay.date);
    }

    private void chooseDay(LocalDate day) {
        BirthdayWheel draft = new BirthdayWheel(day, Year.now().getValue());
        pendingDay = draft;
        BirthdayPicker picker = new BirthdayPicker(getContext(), draft, () -> nativeEditor(draft));
        prompt = new Builder(getContext()).setTitle(R.string.guide_date)
                .setView(picker)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (dialog, which) -> {
                    picker.clearFocus();
                    selectedDay = selectedDay.confirm(draft.date(),
                            getContext().getResources().getConfiguration().getLocales().get(0));
                    render();
                }).show();
        // The wheel has no editable child at show time. A tap can install one later.
        prompt.getWindow().clearFlags(WindowManager.LayoutParams.FLAG_ALT_FOCUSABLE_IM);
    }

    private DatePicker nativeEditor(BirthdayWheel draft) {
        DatePicker picker = (DatePicker) View.inflate(getContext(), R.layout.guide_birthday, null);
        picker.setMinDate(new GregorianCalendar(1900, Calendar.JANUARY, 1).getTimeInMillis());
        picker.setMaxDate(new GregorianCalendar(draft.max(Calendar.YEAR), Calendar.DECEMBER, 31)
                .getTimeInMillis());
        // Only adopt a callback. Reading initial platform fields can normalize a skipped day.
        LocalDate date = draft.date();
        picker.init(date.getYear(), date.getMonthValue() - 1, date.getDayOfMonth(),
                (view, y, m, d) -> draft.select(LocalDate.of(y, m + 1, d)));
        return picker;
    }

    private void save() {
        if (saving) return;
        String input = name.getText().toString().trim();
        if (input.isEmpty()) {
            name.setError(getContext().getString(R.string.guide_empty));
            name.requestFocus();
            return;
        }
        GuidePresenter.Career selected = role;
        LocalDate chosen = selectedDay.date;
        setSaving(true);
        Handler main = new Handler(Looper.getMainLooper());
        worker.execute(() -> {
            LauncherInfo.Result result = initial.save(preferences, input, selected, chosen,
                    Year.now().getValue());
            main.post(() -> completed(result));
        });
    }

    private void setSaving(boolean value) {
        saving = value;
        name.setEnabled(!value);
        nameRow.setEnabled(!value);
        clearName.setEnabled(!value);
        career.setEnabled(!value);
        birthday.setEnabled(!value);
        getButton(BUTTON_POSITIVE).setEnabled(!value);
        getButton(BUTTON_NEGATIVE).setEnabled(!value);
    }

    private void completed(LauncherInfo.Result result) {
        if (!isShowing()) return;
        switch (result) {
            case SAVED:
            case UNCHANGED:
                dismiss();
                return;
            case INVALID:
            case FAILED:
                setSaving(false);
                Toast.makeText(getContext(), R.string.launcher_info_failed, Toast.LENGTH_LONG).show();
                return;
            case UNCERTAIN:
            case STALE:
                Toast.makeText(getContext(), result == LauncherInfo.Result.STALE
                        ? R.string.launcher_info_stale : R.string.launcher_info_uncertain,
                        Toast.LENGTH_LONG).show();
                dismiss();
        }
    }
}
