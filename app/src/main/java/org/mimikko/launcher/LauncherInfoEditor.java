package org.mimikko.launcher;

import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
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
    private final Button career;
    private final Button birthday;
    private GuidePresenter.Career role;
    private LauncherInfo.Birthday selectedDay;
    private AlertDialog prompt;
    private boolean saving;

    public static void attach(LinearLayout controls, AlertDialog owner, Executor worker) {
        Context context = controls.getContext();
        SharedPreferences preferences = context.getSharedPreferences(GuideProfile.FILE, Context.MODE_PRIVATE);
        if (LauncherInfo.read(preferences, Year.now().getValue()) == null) return;
        Button button = new Button(context);
        button.setText(R.string.launcher_info);
        button.setOnClickListener(v -> {
            // Re-read on every open. The owner may stay up through multiple edits.
            LauncherInfo snapshot = LauncherInfo.read(preferences, Year.now().getValue());
            if (snapshot == null) {
                Toast.makeText(context, R.string.launcher_info_stale, Toast.LENGTH_LONG).show();
                return;
            }
            LauncherInfoEditor editor = new LauncherInfoEditor(context, preferences, worker, snapshot);
            owner.setOnDismissListener(d -> editor.dismiss());
            editor.open();
        });
        controls.addView(button);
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
        career = content.findViewById(R.id.launcher_info_career);
        birthday = content.findViewById(R.id.launcher_info_birthday);
        name.setText(initial.name);
        name.setSelection(name.length());
        career.setOnClickListener(v -> chooseRole());
        birthday.setOnClickListener(v -> chooseDay());
        render();
        setButton(BUTTON_POSITIVE, context.getString(R.string.launcher_info_save),
                (dialog, which) -> { });
        setButton(BUTTON_NEGATIVE, context.getString(android.R.string.cancel),
                (dialog, which) -> { });
        setOnDismissListener(d -> {
            if (prompt != null) prompt.dismiss();
        });
    }

    private void open() {
        show();
        // AlertDialog's default listeners dismiss even when validation or a commit fails.
        getButton(BUTTON_POSITIVE).setOnClickListener(v -> save());
        getButton(BUTTON_NEGATIVE).setOnClickListener(v -> back());
        if (Build.VERSION.SDK_INT >= 33) {
            getWindow().getOnBackInvokedDispatcher().registerOnBackInvokedCallback(
                    OnBackInvokedDispatcher.PRIORITY_OVERLAY, this::back);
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
        prompt = new Builder(getContext()).setTitle(R.string.guide_identity)
                .setSingleChoiceItems(roles(), role.ordinal(), null)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (dialog, which) -> {
                    int index = ((AlertDialog) dialog).getListView().getCheckedItemPosition();
                    if (index >= 0) role = GuidePresenter.Career.values()[index];
                    render();
                }).show();
    }

    private void chooseDay() {
        DatePicker picker = (DatePicker) View.inflate(getContext(), R.layout.guide_birthday, null);
        picker.setMinDate(new GregorianCalendar(1900, Calendar.JANUARY, 1).getTimeInMillis());
        picker.setMaxDate(new GregorianCalendar(Year.now().getValue(), Calendar.DECEMBER, 31)
                .getTimeInMillis());
        // An untouched editor must not normalize a non-existent local day to a different date.
        LocalDate date = selectedDay.date;
        LocalDate[] pending = {null};
        picker.init(date.getYear(), date.getMonthValue() - 1, date.getDayOfMonth(),
                (view, y, m, d) -> pending[0] = LocalDate.of(y, m + 1, d));
        prompt = new Builder(getContext()).setTitle(R.string.guide_date)
                .setView(picker)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (dialog, which) -> {
                    picker.clearFocus();
                    selectedDay = selectedDay.confirm(pending[0],
                            getContext().getResources().getConfiguration().getLocales().get(0));
                    render();
                }).show();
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
