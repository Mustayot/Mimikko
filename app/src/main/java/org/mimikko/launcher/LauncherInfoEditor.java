package org.mimikko.launcher;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.DatePicker;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;
import com.android.launcher3.PrivatePageSkin;

import org.mimikko.launcher.assistant.LocalProfileRegionPicker;

import java.time.LocalDate;
import java.time.Year;
import java.util.Calendar;
import java.util.GregorianCalendar;
import java.util.concurrent.Executor;
import java.util.function.Consumer;

/** Local entry to the M188 launcher fields. No account or login here. */
public final class LauncherInfoEditor extends AlertDialog {
    private final SharedPreferences preferences;
    private final Executor worker;
    private final LauncherInfo initial;
    private final View paper;
    private PrivatePageSkin pageSkin;
    private final View backAction;
    private final View saveAction;
    private final EditText name;
    private final EditText introduction;
    private final View nameRow;
    private final View clearName;
    private final Button career;
    private final Button birthday;
    private final Button region;
    private final Button gender;
    private GuidePresenter.Career role;
    private LauncherInfo.Birthday selectedDay;
    private AlertDialog prompt;
    private BirthdayWheel pendingDay;
    private String regionChoice;
    private int genderChoice;
    private boolean pickingGender;
    private boolean pickingRegion;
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
                saved.getString("name"), saved.getInt("career", -1), saved.getLong("day", Long.MIN_VALUE),
                saved.getString("region"), saved.getInt("gender", 0),
                saved.containsKey("introduction") ? saved.getString("introduction") : snapshot.introduction(), year);
        if (saved != null && draft == null) return null;
        LauncherInfoEditor editor = new LauncherInfoEditor(context, preferences, worker, snapshot);
        if (draft != null) {
            editor.introduction.setText(draft.introduction);
            editor.name.setText(draft.name);
            editor.name.setSelection(editor.name.length());
            editor.role = draft.career;
            editor.regionChoice = draft.regionChoice;
            editor.genderChoice = draft.genderChoice;
            editor.selectedDay = editor.selectedDay.confirm(draft.date,
                    context.getResources().getConfiguration().getLocales().get(0));
            editor.render();
        }
        editor.open();
        if (draft != null) {
            // Only view state saved with the validated introduction can be replayed.
            if (saved.containsKey("introduction")) editor.restoreIntroductionSelection(saved);
            editor.restoreChoice(saved, year);
        }
        return editor;
    }

    public Bundle saveDraft() {
        String revision = initial.revision();
        int maxRevision = LauncherInfo.MAX_DRAFT_NAME + LauncherInfo.MAX_REGION
                + LauncherInfo.MAX_INTRODUCTION + 80;
        if (saving || !isShowing() || name.length() > LauncherInfo.MAX_DRAFT_NAME
                || revision.length() > maxRevision) return null;
        Bundle draft = new Bundle();
        draft.putString("revision", revision);
        draft.putString("name", name.getText().toString());
        draft.putString("introduction", introduction.getText().toString());
        if (introduction.isFocused()) draft.putBoolean("introduction_focused", true);
        int start = introduction.getSelectionStart();
        int end = introduction.getSelectionEnd();
        if (validIntroductionSelection(start, end)) {
            draft.putInt("introduction_start", start);
            draft.putInt("introduction_end", end);
        }
        draft.putInt("career", role.ordinal());
        draft.putLong("day", selectedDay.date.toEpochDay());
        if (regionChoice != null) draft.putString("region", regionChoice);
        if (genderChoice != 0) draft.putInt("gender", genderChoice);
        // A child selection is not an edit until the user confirms it.
        if (prompt != null && prompt.isShowing() && !pickingRegion) {
            if (pickingGender && prompt.getListView() != null) {
                draft.putInt("pending_gender", prompt.getListView().getCheckedItemPosition());
            } else if (pendingDay != null) {
                draft.putLong("pending_day", pendingDay.date().toEpochDay());
            } else if (prompt.getListView() != null) {
                draft.putInt("pending_career", prompt.getListView().getCheckedItemPosition());
            }
        }
        return draft;
    }

    private void restoreIntroductionSelection(Bundle saved) {
        // Restore field focus only; keyboard visibility remains under platform control.
        if (saved.getBoolean("introduction_focused", false)) introduction.requestFocus();
        int start = saved.getInt("introduction_start", -1);
        int end = saved.getInt("introduction_end", -1);
        if (validIntroductionSelection(start, end)) introduction.setSelection(start, end);
    }

    private boolean validIntroductionSelection(int start, int end) {
        int length = introduction.length();
        return start >= 0 && start <= length && end >= 0 && end <= length;
    }

    private void restoreChoice(Bundle saved, int year) {
        boolean dayPending = saved.containsKey("pending_day");
        boolean careerPending = saved.containsKey("pending_career");
        boolean genderPending = saved.containsKey("pending_gender");
        if ((dayPending ? 1 : 0) + (careerPending ? 1 : 0) + (genderPending ? 1 : 0) != 1) return;
        if (genderPending) {
            int index = saved.getInt("pending_gender", -2);
            if (index >= -1 && index < 2) chooseGender(index);
        } else if (dayPending) {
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
        super(context, R.style.ClassicAssistantPage);
        this.preferences = preferences;
        this.worker = worker;
        this.initial = initial;
        role = initial.career;
        LocalDate date = initial.date;
        selectedDay = new LauncherInfo.Birthday(date, context.getString(R.string.guide_chosen_date,
                date.getYear(), date.getMonthValue(), date.getDayOfMonth()));
        setCanceledOnTouchOutside(false);
        View content = View.inflate(getContext(), R.layout.launcher_info, null);
        paper = content;
        setView(content);
        backAction = content.findViewById(R.id.launcher_info_back);
        saveAction = content.findViewById(R.id.launcher_info_save);
        bindPageActions();
        name = content.findViewById(R.id.launcher_info_name);
        introduction = content.findViewById(R.id.launcher_info_introduction);
        bindIntroduction(content.findViewById(R.id.launcher_info_remaining));
        nameRow = content.findViewById(R.id.launcher_info_name_row);
        clearName = content.findViewById(R.id.launcher_info_clear);
        career = content.findViewById(R.id.launcher_info_career);
        birthday = content.findViewById(R.id.launcher_info_birthday);
        region = content.findViewById(R.id.launcher_info_region);
        gender = content.findViewById(R.id.launcher_info_gender);
        name.setText(initial.name);
        name.setSelection(name.length());
        nameRow.setOnClickListener(v -> {
            if (!acceptsPageAction(v)) return;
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
        clearName.setOnClickListener(v -> {
            if (acceptsPageAction(v)) name.setText("");
        });
        career.setOnClickListener(v -> {
            if (acceptsPageAction(v)) chooseRole();
        });
        birthday.setOnClickListener(v -> {
            if (acceptsPageAction(v)) chooseDay();
        });
        bindIdentityRows();
        render();
    }

    private void bindIntroduction(TextView remaining) {
        introduction.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {}
            @Override public void afterTextChanged(Editable value) {
                remaining.setText(String.valueOf(LauncherInfo.MAX_INTRODUCTION - value.length()));
            }
        });
        introduction.setText(initial.introduction());
    }

    private void bindIdentityRows() {
        region.setOnClickListener(v -> {
            if (acceptsPageAction(v)) chooseRegion();
        });
        gender.setOnClickListener(v -> {
            if (acceptsPageAction(v)) chooseGender(displayedGender() - 1);
        });
    }

    private void bindPageActions() {
        backAction.setOnClickListener(v -> {
            if (acceptsPageAction(v)) back();
        });
        saveAction.setOnClickListener(v -> {
            if (acceptsPageAction(v)) save();
        });
    }

    private boolean acceptsPageAction(View control) {
        return isShowing() && !saving && (prompt == null || !prompt.isShowing())
                && control.isEnabled() && control.isAttachedToWindow() && control.hasWindowFocus();
    }

    @Override protected void onStop() {
        if (pageSkin != null) {
            pageSkin.close();
            pageSkin = null;
        }
        // The parent may install its own dismissal listener on the P9 route.
        if (prompt != null) prompt.dismiss();
        prompt = null;
        resetChoice();
        super.onStop();
    }

    private void open() {
        show();
        Window window = getWindow();
        if (window != null) {
            window.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
            window.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
            pageSkin = PrivatePageSkin.profile(getContext(), window, paper);
            if (pageSkin != null) pageSkin.resume();
        }
    }

    // Let Android dismiss the IME before the dialog handles an unconsumed Back.
    @Override public void onBackPressed() {
        back();
    }

    private void back() {
        if (saving || !isShowing() || (prompt != null && prompt.isShowing())) return;
        if (!initial.changed(name.getText().toString(), role, selectedDay.date, regionChoice, genderChoice,
                introduction.getText().toString())) {
            dismiss();
            return;
        }
        resetChoice();
        AlertDialog confirmation = new Builder(getContext()).setMessage(R.string.launcher_info_dirty)
                .setPositiveButton(R.string.launcher_info_save, null)
                .setNegativeButton(R.string.launcher_info_discard, null)
                .show();
        prompt = confirmation;
        // Default dialog buttons queue a dismiss even when their callback declines the action.
        confirmation.getButton(BUTTON_POSITIVE).setOnClickListener(
                action -> resolveDirtyConfirmation(confirmation, action, true));
        confirmation.getButton(BUTTON_NEGATIVE).setOnClickListener(
                action -> resolveDirtyConfirmation(confirmation, action, false));
    }

    private void resolveDirtyConfirmation(AlertDialog confirmation, View action, boolean keep) {
        if (!ownsChoice(confirmation) || !backAction.isAttachedToWindow()
                || !action.isEnabled() || !action.isAttachedToWindow() || !action.hasWindowFocus()) {
            return;
        }
        Window window = confirmation.getWindow();
        View decor = window == null ? null : window.peekDecorView();
        if (decor == null || !decor.isAttachedToWindow() || !decor.hasWindowFocus()) return;
        prompt = null;
        confirmation.dismiss();
        if (keep) save();
        else dismiss();
    }

    private String[] roles() {
        return new String[] {getContext().getString(R.string.guide_student),
                getContext().getString(R.string.guide_office),
                getContext().getString(R.string.guide_soho)};
    }

    private void render() {
        career.setText(getContext().getString(R.string.launcher_info_role, roles()[role.ordinal()]));
        birthday.setText(getContext().getString(R.string.launcher_info_day, selectedDay.label));
        renderIdentityRows();
    }

    private int displayedGender() {
        return genderChoice == 0 ? initial.gender() : genderChoice;
    }

    private String[] genderLabels() {
        return new String[]{getContext().getString(R.string.launcher_info_gender_male),
                getContext().getString(R.string.launcher_info_gender_female)};
    }

    private void renderIdentityRows() {
        String unset = getContext().getString(R.string.launcher_info_unset);
        String selected = regionChoice == null ? initial.region : regionChoice;
        region.setText(getContext().getString(R.string.launcher_info_region,
                selected == null || selected.isEmpty() ? unset : selected));
        int value = displayedGender();
        gender.setText(getContext().getString(R.string.launcher_info_gender,
                value == 0 ? unset : genderLabels()[value - 1]));
    }

    private void resetChoice() {
        pendingDay = null;
        pickingRegion = false;
        pickingGender = false;
    }

    private void chooseRegion() {
        resetChoice();
        pickingRegion = true;
        prompt = LocalProfileRegionPicker.show(getContext(), worker, this::acceptRegion);
    }

    private void acceptRegion(AlertDialog child, String name) {
        if (!pickingRegion || !ownsIdentityChoice(child) || !LauncherInfo.validRegion(name)) return;
        regionChoice = name;
        render();
    }

    private void chooseGender(int checked) {
        resetChoice();
        pickingGender = true;
        showFieldChoice(new Builder(getContext()).setTitle(R.string.launcher_info_choose_gender)
                .setSingleChoiceItems(genderLabels(), checked, null), choice -> {
                    if (!pickingGender) return;
                    int index = choice.getListView().getCheckedItemPosition();
                    // An unselected chooser must not infer a default.
                    if (index >= 0 && index < 2) genderChoice = index + 1;
                    render();
                });
    }

    private void showFieldChoice(Builder builder, Consumer<AlertDialog> accept) {
        AlertDialog choice = builder
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, null).show();
        prompt = choice;
        // Android's builder buttons dismiss even when a callback declines the choice.
        choice.getButton(BUTTON_POSITIVE).setOnClickListener(action ->
                finishFieldChoice(choice, action, accept));
        choice.getButton(BUTTON_NEGATIVE).setOnClickListener(action ->
                finishFieldChoice(choice, action, null));
    }

    private void finishFieldChoice(AlertDialog choice, View action, Consumer<AlertDialog> accept) {
        if (!ownsChoice(choice) || !backAction.isAttachedToWindow() || !action.isEnabled()
                || !action.isAttachedToWindow() || !action.hasWindowFocus()) return;
        Window window = choice.getWindow();
        View decor = window == null ? null : window.peekDecorView();
        if (decor == null || !decor.isAttachedToWindow() || !decor.hasWindowFocus()) return;
        if (accept != null && !initial.matches(LauncherInfo.read(preferences, Year.now().getValue()))) {
            return;
        }
        prompt = null;
        if (accept != null) accept.accept(choice);
        resetChoice();
        choice.dismiss();
    }

    private boolean ownsIdentityChoice(DialogInterface dialog) {
        if (!ownsChoice(dialog)) return false;
        Window window = prompt.getWindow();
        return window != null && window.getDecorView().hasWindowFocus()
                && initial.matches(LauncherInfo.read(preferences, Year.now().getValue()));
    }

    private void chooseRole() {
        chooseRole(role.ordinal());
    }

    private void chooseRole(int checked) {
        resetChoice();
        showFieldChoice(new Builder(getContext()).setTitle(R.string.guide_identity)
                .setSingleChoiceItems(roles(), checked, null), choice -> {
                    int index = choice.getListView().getCheckedItemPosition();
                    if (index >= 0 && index < GuidePresenter.Career.values().length) {
                        role = GuidePresenter.Career.values()[index];
                    }
                    render();
                });
    }

    private void chooseDay() {
        chooseDay(selectedDay.date);
    }

    private void chooseDay(LocalDate day) {
        resetChoice();
        BirthdayWheel draft = new BirthdayWheel(day, Year.now().getValue());
        pendingDay = draft;
        BirthdayPicker picker = new BirthdayPicker(getContext(), draft, () -> nativeEditor(draft));
        showFieldChoice(new Builder(getContext()).setTitle(R.string.guide_date)
                .setView(picker), choice -> {
                    picker.clearFocus();
                    selectedDay = selectedDay.confirm(draft.date(),
                            getContext().getResources().getConfiguration().getLocales().get(0));
                    render();
                });
        // The wheel has no editable child at show time. A tap can install one later.
        prompt.getWindow().clearFlags(WindowManager.LayoutParams.FLAG_ALT_FOCUSABLE_IM);
    }

    private boolean ownsChoice(DialogInterface dialog) {
        return !saving && isShowing() && prompt != null && prompt == dialog && prompt.isShowing();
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
        String chosenRegion = regionChoice;
        int chosenGender = genderChoice;
        String chosenIntroduction = introduction.getText().toString();
        if (!LauncherInfo.validIntroduction(chosenIntroduction)) {
            introduction.setError(getContext().getString(R.string.launcher_info_introduction_invalid));
            introduction.requestFocus();
            return;
        }
        setSaving(true);
        Handler main = new Handler(Looper.getMainLooper());
        worker.execute(() -> {
            LauncherInfo.Result result = initial.save(preferences, input, selected, chosen,
                    chosenRegion, chosenGender, chosenIntroduction, Year.now().getValue());
            main.post(() -> completed(result));
        });
    }

    private void setSaving(boolean value) {
        saving = value;
        name.setEnabled(!value);
        introduction.setEnabled(!value);
        nameRow.setEnabled(!value);
        clearName.setEnabled(!value);
        career.setEnabled(!value);
        birthday.setEnabled(!value);
        region.setEnabled(!value);
        gender.setEnabled(!value);
        saveAction.setEnabled(!value);
        backAction.setEnabled(!value);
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
