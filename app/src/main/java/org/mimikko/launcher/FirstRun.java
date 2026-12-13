package org.mimikko.launcher;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;
import android.widget.Button;
import android.widget.DatePicker;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import android.window.OnBackInvokedDispatcher;

import com.android.launcher3.R;

import java.util.Calendar;

import static android.view.ViewGroup.LayoutParams.MATCH_PARENT;
import static android.view.ViewGroup.LayoutParams.WRAP_CONTENT;

/**
 * M56 owns the overlay, so a second HOME intent cannot create a second guide or a second timer.
 * The Launcher instance also owns the temporary "use Home" decision. It is not package readiness.
 */
public final class FirstRun {
    private final Activity home;
    private final GuideProfile profile;
    private final GuidePresenter guide;
    private final Handler callbacks = new Handler(Looper.getMainLooper());
    private Dialog dialog;
    private FrameLayout pager;
    private LinearLayout controls;
    private Button back;
    private Button next;
    private EditText name;
    private ValueAnimator transition;
    private Preparation attempt;
    private boolean started;
    private boolean revealing;

    public FirstRun(Activity home) {
        this.home = home;
        profile = new GuideProfile(home.getSharedPreferences("first_run", Context.MODE_PRIVATE));
        guide = new GuidePresenter(Calendar.getInstance(), home.getString(R.string.guide_initial_name));
    }

    public void resume() {
        if (started) return;
        if (home.isFinishing() || home.isDestroyed()) return;
        started = true;
        GuidePresenter.Entry entry = profile.entry(false); // No verified #11 package yet.
        if (entry == GuidePresenter.Entry.HOME) return;
        dialog = new Dialog(home, android.R.style.Theme_Material_NoActionBar_Fullscreen) {
            @Override public void onBackPressed() { previous(); }
        };
        dialog.setCanceledOnTouchOutside(false);
        Context theme = dialog.getContext();
        LinearLayout root = column(theme);
        root.setFitsSystemWindows(true);
        pager = new FrameLayout(theme);
        root.addView(pager, new LinearLayout.LayoutParams(MATCH_PARENT, 0, 1));
        controls = new LinearLayout(theme);
        controls.setGravity(Gravity.CENTER);
        back = button(theme, R.string.guide_back, this::previous);
        next = button(theme, R.string.guide_next, this::advance);
        controls.addView(back);
        controls.addView(next);
        root.addView(controls);
        // A missing agreement or model must never lock a user out of their default launcher.
        root.addView(button(theme, R.string.guide_offline, this::dispose));
        dialog.setContentView(root);
        Window window = dialog.getWindow();
        window.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        dialog.show();
        window.setLayout(MATCH_PARENT, MATCH_PARENT);
        if (Build.VERSION.SDK_INT >= 33) {
            window.getOnBackInvokedDispatcher().registerOnBackInvokedCallback(
                    OnBackInvokedDispatcher.PRIORITY_OVERLAY, this::previous);
        }
        if (entry == GuidePresenter.Entry.GUIDE) showPage(0);
        else prepare();
    }

    /** Consume only our own result before Launcher3 changes any pending widget/shortcut state. */
    public boolean onActivityResult(int requestCode) {
        if (!HomeChoice.handles(requestCode)) return false;
        if (dialog != null && guide.pickerPending()) {
            // A return is not consent. The next explicit Next samples the current role.
            guide.pickerReturned();
            next.setEnabled(true);
        }
        return true;
    }

    public void dispose() {
        guide.dispose();
        callbacks.removeCallbacksAndMessages(null);
        if (transition != null) transition.cancel();
        if (attempt != null) attempt.cancel();
        if (dialog != null) dialog.dismiss();
        dialog = null;
        pager = null;
        controls = null;
        next = null;
        back = null;
        name = null;
        transition = null;
    }

    private boolean busy() {
        return dialog == null || revealing || (transition != null && transition.isStarted());
    }

    private void previous() {
        if (!busy() && attempt == null && guide.back()) showPage(-1);
    }

    private void advance() {
        if (busy()) return;
        if (attempt != null) {
            if (attempt.state() == Preparation.State.READY) {
                dispose();
                return;
            }
            prepare();
            return;
        }
        boolean held = guide.page() == GuidePresenter.Page.DEFAULT && HomeChoice.held(home);
        switch (guide.next(name == null ? "" : name.getText().toString(), held,
                SystemClock.uptimeMillis())) {
            case WAIT:
                return;
            case EMPTY_NAME:
                name.setError(home.getString(R.string.guide_empty));
                return;
            case ASK_HOME:
                if (held && guide.wantsHome()) {
                    guide.pickerReturned();
                    advance();
                } else {
                    next.setEnabled(false);
                    if (!HomeChoice.open(home, guide.wantsHome())) {
                        guide.pickerReturned();
                        next.setEnabled(true);
                        Toast.makeText(home, R.string.home_unavailable, Toast.LENGTH_LONG).show();
                    }
                }
                return;
            case SHOW:
                showPage(1);
        }
    }

    private void showPage(int direction) {
        Context theme = dialog.getContext();
        LinearLayout body = column(theme);
        if (name != null) {
            name.clearFocus();
            android.view.inputmethod.InputMethodManager ime =
                    home.getSystemService(android.view.inputmethod.InputMethodManager.class);
            if (ime != null) ime.hideSoftInputFromWindow(name.getWindowToken(), 0);
        }
        name = null;
        boolean welcome = guide.page() == GuidePresenter.Page.WELCOME;
        boolean last = guide.page() == GuidePresenter.Page.LAST;
        back.setVisibility(welcome ? View.GONE : View.VISIBLE);
        controls.setVisibility(last ? View.GONE : View.VISIBLE);
        next.setVisibility(View.VISIBLE);
        next.setText(R.string.guide_next);
        switch (guide.page()) {
            case WELCOME:
                welcome(body);
                break;
            case AGREEMENT:
                agreement(body);
                break;
            case CAREER:
                form(body, R.string.guide_identity, 0, choices(theme, guide.career().ordinal(), 15,
                        new int[]{R.string.guide_student, R.string.guide_office, R.string.guide_freelance},
                        index -> guide.select(GuidePresenter.Career.values()[index])));
                break;
            case BIRTHDAY:
                form(body, R.string.guide_date, 0, datePicker(theme));
                break;
            case NAME:
                name = new EditText(theme);
                name.setSingleLine(true);
                name.setFilters(new android.text.InputFilter[]{
                        new android.text.InputFilter.LengthFilter(GuidePresenter.NAME_LIMIT)});
                name.setText(GuidePresenter.fieldValue(guide.name()));
                name.setSelection(name.length());
                name.setContentDescription(home.getString(R.string.guide_name));
                styleField(name, 25, new GuideSurface(GuideSurface.Kind.FIELD));
                name.setPaddingRelative(dp(8), 0, 0, 0);
                name.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
                form(body, R.string.guide_name, 0, name);
                break;
            case DEFAULT:
                form(body, R.string.guide_question, R.string.guide_hint,
                        choices(theme, guide.wantsHome() ? 0 : 1, 10,
                                new int[]{R.string.guide_set, R.string.guide_decline},
                                index -> guide.select(index == 0)));
                break;
            case CONFIRM:
                form(body, R.string.guide_confirm, 0, confirmation(theme));
                break;
            case LAST:
                body.addView(GuideForm.title(theme, R.string.guide_welcome), WRAP_CONTENT, WRAP_CONTENT);
                LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(WRAP_CONTENT, WRAP_CONTENT);
                params.topMargin = dp(3);
                body.addView(GuideForm.title(theme, R.string.guide_check), params);
                callbacks.postDelayed(this::finish, GuidePresenter.FINISH_MS);
                break;
        }
        display(body, direction);
    }

    private void finish() {
        if (guide.finish(SystemClock.uptimeMillis(), profile)) {
            prepare();
        }
    }

    private void prepare() {
        boolean retry = attempt != null;
        attempt = new Preparation();
        // No approved runtime/material pair. Do not simulate a download or a successful check.
        attempt.unavailable();
        showPreparation();
        if (retry && attempt.state() == Preparation.State.UNAVAILABLE) {
            Toast.makeText(home, R.string.guide_missing, Toast.LENGTH_LONG).show();
        }
    }

    private void showPreparation() {
        LinearLayout body = column(dialog.getContext());
        back.setVisibility(View.GONE);
        controls.setVisibility(View.VISIBLE);
        switch (attempt.state()) {
            case PREPARING:
            case PROGRESS:
                controls.setVisibility(View.GONE);
                ProgressBar bar = new ProgressBar(body.getContext(), null,
                        android.R.attr.progressBarStyleHorizontal);
                bar.setIndeterminate(attempt.state() == Preparation.State.PREPARING);
                bar.setMax(100);
                bar.setProgress(attempt.progress());
                body.addView(bar, MATCH_PARENT, WRAP_CONTENT);
                break;
            case READY:
                next.setText(R.string.home_enter);
                break;
            case ERROR:
            case CANCELLED:
            case UNAVAILABLE:
                line(body, R.string.guide_missing);
                next.setText(R.string.guide_retry);
                break;
        }
        display(body, 0);
    }

    private void welcome(LinearLayout body) {
        TextView title = line(body, R.string.home_name);
        title.setHeight(dp(150));
        title.setTextSize(22);
        revealing = true;
        next.setVisibility(View.INVISIBLE);
        callbacks.postDelayed(() -> {
            float target = 130f - title.getY();
            title.animate().translationY(target).setInterpolator(new DecelerateInterpolator())
                    .setDuration(1200).start();
        }, GuidePresenter.LOGO_MS);
        callbacks.postDelayed(() -> {
            revealing = false;
            next.setAlpha(0);
            next.setVisibility(View.VISIBLE);
            next.animate().alpha(1f).setDuration(700).start();
        }, GuidePresenter.LOGO_MS + 1200 + 700);
    }

    private void agreement(LinearLayout body) {
        Context context = body.getContext();
        LinearLayout.LayoutParams heading = new LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT);
        heading.setMarginStart(dp(20));
        heading.topMargin = dp(30);
        body.addView(GuideForm.heading(context, R.string.guide_agreement, 0, 10), heading);
        TextView notice = new TextView(context);
        notice.setText(R.string.guide_no_terms);
        notice.setTextColor(Color.WHITE);
        notice.setPadding(dp(12), dp(12), dp(12), dp(12));
        GradientDrawable panel = new GradientDrawable();
        panel.setColor(0x34ffffff);
        panel.setCornerRadius(dp(3));
        notice.setBackground(panel);
        LinearLayout.LayoutParams content = new LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT, 1);
        content.setMargins(dp(15), dp(10), dp(15), dp(20));
        body.addView(notice, content);
    }

    private void form(LinearLayout body, int label, int detail, View control) {
        boolean summary = guide.page() == GuidePresenter.Page.CONFIRM;
        int gap = guide.page() == GuidePresenter.Page.BIRTHDAY ? 10 : 15;
        body.addView(new GuideForm(body.getContext(), label, detail, control, gap, summary),
                MATCH_PARENT, MATCH_PARENT);
    }

    private DatePicker datePicker(Context context) {
        DatePicker picker = (DatePicker) View.inflate(context, R.layout.guide_birthday, null);
        // The platform spinner may need more than the L3 wheel's 120 dp. Never crop its controls.
        picker.setMinimumHeight(dp(120));
        Calendar date = guide.birthday();
        picker.setMinDate(new java.util.GregorianCalendar(1900, Calendar.JANUARY, 1).getTimeInMillis());
        picker.setMaxDate(new java.util.GregorianCalendar(Calendar.getInstance().get(Calendar.YEAR),
                Calendar.DECEMBER, 31).getTimeInMillis());
        picker.init(date.get(Calendar.YEAR), date.get(Calendar.MONTH), date.get(Calendar.DAY_OF_MONTH),
                (view, year, month, day) -> guide.setBirthday(year, month, day));
        return picker;
    }

    private void styleField(TextView view, int height, android.graphics.drawable.Drawable surface) {
        view.setBackgroundTintList(null);
        view.setBackground(surface);
        view.setTextSize(14);
        view.setTextColor(Color.WHITE);
        view.setMinWidth(dp(129));
        view.setMinHeight(dp(height));
        view.setPadding(0, 0, 0, 0);
    }

    private RadioGroup choices(Context context, int selected, int spacing, int[] labels,
                               java.util.function.IntConsumer choose) {
        RadioGroup group = new RadioGroup(context);
        group.setOrientation(RadioGroup.VERTICAL);
        group.setGravity(Gravity.CENTER_HORIZONTAL);
        for (int i = 0; i < labels.length; i++) {
            RadioButton item = new RadioButton(context);
            item.setId(View.generateViewId());
            item.setText(labels[i]);
            item.setButtonDrawable(null);
            item.setGravity(Gravity.CENTER);
            styleField(item, 29, GuideSurface.choice());
            RadioGroup.LayoutParams params = new RadioGroup.LayoutParams(WRAP_CONTENT, WRAP_CONTENT);
            if (i > 0) params.topMargin = dp(spacing);
            group.addView(item, params);
        }
        group.check(group.getChildAt(selected).getId());
        group.setOnCheckedChangeListener((view, id) -> {
            int index = view.indexOfChild(view.findViewById(id));
            if (index >= 0) choose.accept(index);
        });
        return group;
    }

    private LinearLayout confirmation(Context context) {
        LinearLayout panel = column(context);
        panel.setBackground(new GuideSurface(GuideSurface.Kind.SUMMARY));
        panel.setPaddingRelative(dp(10), dp(17), 0, dp(17));
        panel.setMinimumWidth(dp(220));
        Calendar date = guide.birthday();
        int career = new int[]{R.string.guide_student, R.string.guide_office,
                R.string.guide_soho}[guide.career().ordinal()];
        row(panel, R.string.guide_role_label, home.getString(career));
        row(panel, R.string.guide_date_label, home.getString(R.string.guide_chosen_date,
                date.get(Calendar.YEAR), date.get(Calendar.MONTH) + 1, date.get(Calendar.DAY_OF_MONTH)));
        row(panel, R.string.guide_name_label, guide.name());
        // awl.ZQ: the presenter has already replaced intent with the actual resolved role.
        row(panel, R.string.guide_home_label, home.getString(
                guide.wantsHome() ? R.string.guide_yes : R.string.guide_no));
        return panel;
    }

    private void row(LinearLayout panel, int label, String value) {
        LinearLayout row = new LinearLayout(panel.getContext());
        row.setGravity(Gravity.CENTER_VERTICAL);
        TextView key = new TextView(row.getContext());
        key.setText(label);
        key.setTextSize(14);
        key.setTextColor(Color.WHITE);
        key.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams keyParams = new LinearLayout.LayoutParams(0, WRAP_CONTENT, 1);
        keyParams.setMarginEnd(dp(20));
        row.addView(key, keyParams);
        TextView result = new TextView(row.getContext());
        result.setText(value);
        result.setTextSize(14);
        result.setTextColor(Color.WHITE);
        result.setGravity(Gravity.START);
        row.addView(result, new LinearLayout.LayoutParams(0, WRAP_CONTENT, 2));
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT);
        if (panel.getChildCount() != 0) params.topMargin = dp(10);
        panel.addView(row, params);
    }

    // Only a vertical content scroller. Horizontal swipes cannot change the current page.
    private void display(LinearLayout body, int direction) {
        ScrollView incoming = new ScrollView(body.getContext());
        incoming.setFillViewport(true);
        incoming.addView(body, MATCH_PARENT, WRAP_CONTENT);
        if (direction == 0) {
            pager.removeAllViews();
            pager.addView(incoming);
            return;
        }
        View outgoing = pager.getChildAt(0);
        outgoing.clearFocus();
        blockTouches(outgoing);
        outgoing.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        pager.addView(incoming);
        transform(incoming, direction);
        transition = ValueAnimator.ofFloat(0f, 1f);
        transition.setInterpolator(new LinearInterpolator());
        transition.setDuration(GuidePresenter.TRANSITION_MS);
        transition.addUpdateListener(animation -> {
            float fraction = animation.getAnimatedFraction();
            transform(outgoing, -direction * fraction);
            transform(incoming, direction * (1f - fraction));
            if (fraction >= 1f) pager.removeView(outgoing);
        });
        transition.start();
    }

    private static void blockTouches(View view) {
        view.setEnabled(false);
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) blockTouches(group.getChildAt(i));
        }
    }

    private static void transform(View view, float offset) {
        view.setVisibility(GuidePresenter.visible(offset) ? View.VISIBLE : View.INVISIBLE);
        view.setAlpha(GuidePresenter.alpha(offset));
        view.setTranslationY(GuidePresenter.lift(offset));
    }

    private static LinearLayout column(Context theme) {
        LinearLayout column = new LinearLayout(theme);
        column.setOrientation(LinearLayout.VERTICAL);
        column.setGravity(Gravity.CENTER);
        return column;
    }

    private static Button button(Context theme, int label, Runnable action) {
        Button button = new Button(theme);
        button.setText(label);
        button.setOnClickListener(view -> action.run());
        return button;
    }

    private TextView line(ViewGroup parent, int label) {
        return line(parent, home.getString(label));
    }

    private TextView line(ViewGroup parent, String value) {
        TextView text = new TextView(parent.getContext());
        text.setText(value);
        text.setTextSize(14);
        text.setGravity(Gravity.CENTER);
        text.setPadding(dp(12), dp(4), dp(12), dp(4));
        parent.addView(text);
        return text;
    }

    private int dp(int value) {
        return Math.round(value * home.getResources().getDisplayMetrics().density);
    }
}
