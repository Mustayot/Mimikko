package org.mimikko.launcher;

import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Application;
import android.app.Dialog;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Button;
import android.widget.DatePicker;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.BuildConfig;
import com.android.launcher3.R;

import java.util.Calendar;
import java.util.GregorianCalendar;
import java.util.function.BooleanSupplier;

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
    private final GuideClickGate.Pager navigationTiming = new GuideClickGate.Pager();
    private final GuideWelcome intro = new GuideWelcome();
    private final GuideViewport viewport = new GuideViewport();
    private GuideViewport.Visit viewportVisit;
    private ScrollView pageScroll, agreementScroll;
    private final Handler callbacks = new Handler(Looper.getMainLooper());
    private Dialog dialog;
    private AlertDialog homeRecovery;
    private FrameLayout pager;
    private View next;
    private Button offline;
    private View agreementPage;
    private View hiddenDesktop;
    private EditText name;
    private Toast emptyNameToast;
    private final GuidePageTravel travel = new GuidePageTravel();
    private final View[] pageLayers = new View[GuidePresenter.Page.values().length];
    private int pageOwner = -1;
    private ValueAnimator transition;
    private static final String DRAFT = "org.mimikko.launcher.guide";
    private static final String PREPARATION_CARD = "org.mimikko.launcher.preparation.card";
    private final Preparation.Source source;
    private boolean observingLifecycle;
    private final Application.ActivityLifecycleCallbacks ownerLifecycle =
            new Application.ActivityLifecycleCallbacks() {
                @Override public void onActivityCreated(Activity a, Bundle saved) {}
                @Override public void onActivityStarted(Activity a) {}
                @Override public void onActivityResumed(Activity a) {}
                @Override public void onActivityPaused(Activity a) {
                    if (a == home) pause();
                }
                @Override public void onActivityStopped(Activity a) {}
                @Override public void onActivitySaveInstanceState(Activity a, Bundle out) {}
                @Override public void onActivityDestroyed(Activity a) {
                    if (a == home) dispose();
                }
            };
    private GuideSky sky;
    private String draftName;
    private BirthdayPicker birthdayPicker;
    private boolean returning;
    private Preparation attempt;
    private PreparationPanel preparationPanel;
    private int restoredPreparationCard;
    private boolean started;
    private boolean resumed;
    private boolean guideHandoffPending;
    private Dialog guideSaveRetryOwner;
    private View guideSaveRetryPager;
    private Dialog coldPreparationOwner;
    private boolean coldPreparationFocused;
    private boolean revealing;
    private HomeRoleReminder homeRoleReminder;

    public FirstRun(Activity home) {
        this(home, null);
    }

    public FirstRun(Activity home, Bundle saved) {
        this.home = home;
        source = ClassicPreparation.forOwner(home);
        profile = new GuideProfile(home.getSharedPreferences(GuideProfile.FILE, Context.MODE_PRIVATE));
        guide = new GuidePresenter(new GregorianCalendar(), home.getString(R.string.guide_initial_name));
        if (saved != null) restoredPreparationCard = saved.getInt(PREPARATION_CARD, 0);
        Bundle draft = saved == null ? null : saved.getBundle(DRAFT);
        if (draft != null && guide.restore(draft.getIntArray("state"), draft.getString("name"))) {
            returning = true;
            draftName = draft.getString("editing");
        }
    }

    public void saveState(Bundle out) {
        if (dialog == null) return;
        if (attempt != null) {
            if (preparationPanel != null && preparationPanel.carousel != null) {
                out.putInt(PREPARATION_CARD, preparationPanel.carousel.currentPage());
            }
            return; // Never save readiness, progress or an old guide draft from M144.
        }
        commitBirthdayInput();
        int[] state = guide.draft(homeRecovery == null);
        if (state == null) return;
        Bundle draft = new Bundle();
        draft.putIntArray("state", state);
        draft.putString("name", guide.name());
        if (name != null) draft.putString("editing", name.getText().toString());
        out.putBundle(DRAFT, draft);
    }

    public void resume() {
        if (home.isFinishing() || home.isDestroyed()) return;
        resumed = true;
        if (started) {
            retryGuideSave();
            handoffGuide();
            return;
        }
        started = true;
        open();
    }

    private void pause() {
        resumed = false;
        retireColdPreparation();
        if (attempt != null) attempt.cancel();
    }

    private void open() {
        GuidePresenter.Entry entry = profile.entry(source::verified);
        if (entry == GuidePresenter.Entry.HOME) return;
        dialog = new Dialog(home, android.R.style.Theme_Material_NoActionBar_Fullscreen) {
            // Let Android dismiss the IME before the dialog handles an unconsumed Back.
            @Override public void onBackPressed() { systemPrevious(); }

            @Override public void onWindowFocusChanged(boolean focused) {
                super.onWindowFocusChanged(focused);
                coldPreparationFocusChanged(this, focused);
                if (focused && this == dialog) retryGuideSave();
            }
        };
        dialog.setCanceledOnTouchOutside(false);
        Context theme = dialog.getContext();
        boolean original = theme.getResources().getBoolean(R.bool.shell_original_scene);
        LinearLayout root = column(theme);
        root.setFitsSystemWindows(true);
        pager = original && entry == GuidePresenter.Entry.GUIDE
                ? new GuidePager(theme) : new FrameLayout(theme);
        pager.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View view) { }

            @Override public void onViewDetachedFromWindow(View view) { pagerDetached(view); }
        });
        root.addView(dialogSurface(pager, original, entry), new LinearLayout.LayoutParams(MATCH_PARENT, 0, 1));
        // A missing agreement or model must never lock a user out of their default launcher.
        offline = new Button(theme);
        offline.setId(R.id.first_run_offline_exit);
        bindOfflineExit();
        if (original) {
            offline.setBackgroundColor(Color.TRANSPARENT);
            offline.setTextColor(Color.WHITE);
            offline.setAllCaps(false);
            focusFeedback(offline);
        }
        root.addView(offline);
        dialog.setContentView(root);
        Window window = dialog.getWindow();
        // This one window changes from g4 to g5. Allocate an alpha surface before
        // the first draw so the later wallpaper can show through the card panel.
        window.setFormat(android.graphics.PixelFormat.TRANSLUCENT);
        if (original && entry == GuidePresenter.Entry.GUIDE) {
            FirstRunWindow.bind(window, true);
        }
        window.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        dialog.show();
        home.getApplication().registerActivityLifecycleCallbacks(ownerLifecycle);
        observingLifecycle = true;
        window.setLayout(MATCH_PARENT, MATCH_PARENT);
        if (entry == GuidePresenter.Entry.GUIDE) {
            restoredPreparationCard = 0; // A new guide cannot inherit an earlier preparation visit.
            if (returning && guide.page() == GuidePresenter.Page.CONFIRM) {
                guide.select(HomeChoice.held(home));
            }
            showPage(0);
        } else beginColdPreparation();
    }

    private View dialogSurface(View navigation, boolean original, GuidePresenter.Entry entry) {
        if (!original) return navigation;
        FrameLayout content = new FrameLayout(navigation.getContext());
        FrameLayout scene = new FrameLayout(navigation.getContext());
        if (entry == GuidePresenter.Entry.GUIDE) {
            // GuideActivity theme g4 shows through the translucent edges of tq.
            scene.setBackgroundColor(Color.BLACK);
            sky = new GuideSky(scene);
        }
        scene.addView(navigation, MATCH_PARENT, MATCH_PARENT);
        content.addView(scene, MATCH_PARENT, MATCH_PARENT);
        return content;
    }

    /** The non-swipe pager exposes the same page actions as the visible guide controls. */
    private final class GuidePager extends FrameLayout {
        GuidePager(Context context) {
            super(context);
            setFocusable(true);
        }

        @Override public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(info);
            if (attempt != null) return;
            info.setClassName(android.support.v4.view.ViewPager.class.getName());
            boolean backward = guide.canGoBack();
            boolean forward = GuideImageAction.canScrollForward(guide.page())
                    && next != null && next.isShown() && next.isEnabled();
            info.setScrollable(backward || forward);
            if (backward) {
                info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD);
            }
            if (forward) {
                info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD);
            }
        }

        @Override public boolean performAccessibilityAction(int action, Bundle args) {
            // A generic scrolling gesture is never consent, a role request or setup confirmation.
            if (action == AccessibilityNodeInfo.ACTION_SCROLL_FORWARD
                    && !GuideImageAction.canScrollForward(guide.page())) return false;
            if (attempt == null && !busy() && ownsGuideControl(this)) {
                if (action == AccessibilityNodeInfo.ACTION_SCROLL_FORWARD
                        && next != null && next.isShown() && next.isEnabled()) return next.performClick();
                if (action == AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD
                        && guide.canGoBack()) {
                    previous();
                    return true;
                }
            }
            return super.performAccessibilityAction(action, args);
        }
    }

    private void beginColdPreparation() {
        // The saved receipt identifies a returning installation, not a currently usable pack.
        if (source != Preparation.MISSING && profile.hasCurrentPackageReceipt()) {
            coldPreparationOwner = dialog;
            coldPreparationFocused = pager.hasWindowFocus();
        }
        prepare();
    }

    /** M56: cover or a system picker does not retire this launcher's mounted guide. */
    public boolean ownsHomeReentry() {
        return dialog != null && dialog.isShowing() && pager != null && pager.isAttachedToWindow()
                && !home.isFinishing() && !home.isDestroyed();
    }

    /** A real prepared Home visit is separate from a guide, declined agreement or offline exit. */
    public void offerHomeRoleReminder(BooleanSupplier ownsHome) {
        if (!preparedHomeForRoleReminder()) {
            retireHomeRoleReminder();
            return;
        }
        if (homeRoleReminder == null) homeRoleReminder = new HomeRoleReminder(home);
        homeRoleReminder.offer(ownsHome, this::preparedHomeForRoleReminder);
    }

    private boolean preparedHomeForRoleReminder() {
        return started && dialog == null && profile.entry(source::verified) == GuidePresenter.Entry.HOME;
    }

    public void retireHomeRoleReminder() {
        if (homeRoleReminder != null) homeRoleReminder.retire();
    }

    /** Consume only our own result before Launcher3 changes any pending widget/shortcut state. */
    public boolean onActivityResult(int requestCode) {
        if (!HomeChoice.handles(requestCode)) return false;
        if (dialog != null && homeRecovery == null && guide.pickerPending()) {
            // A return is not consent. The next explicit Next samples the current role.
            guide.pickerReturned();
            next.setEnabled(true);
        }
        return true;
    }

    public void dispose() {
        retireHomeRoleReminder();
        navigationTiming.clear();
        clearViewport();
        resumed = false;
        guideHandoffPending = false;
        retireGuideSaveRetry();
        retireColdPreparation();
        guide.dispose();
        closeHomeRecovery();
        birthdayPicker = null;
        cancelEmptyNameToast();
        closeSky();
        if (observingLifecycle) {
            observingLifecycle = false;
            home.getApplication().unregisterActivityLifecycleCallbacks(ownerLifecycle);
        }
        callbacks.removeCallbacksAndMessages(null);
        retireTravel();
        Preparation previous = attempt;
        attempt = null;
        if (previous != null) previous.detach();
        if (hiddenDesktop != null) {
            hiddenDesktop.setVisibility(View.VISIBLE);
            hiddenDesktop = null;
        }
        if (dialog != null) dialog.dismiss();
        dialog = null;
        pager = null;
        offline = null;
        preparationPanel = null;
        next = null;
        name = null;
    }

    private void closeSky() {
        releaseAgreement();
        if (sky != null) sky.close();
        sky = null;
    }

    private boolean busy() {
        return dialog == null || revealing || (transition != null && transition.isStarted());
    }

    private void previous() {
        if (!busy() && attempt == null) goBack();
    }

    private void systemPrevious() {
        if (dialog != null && dialog.isShowing() && pager != null && pager.isAttachedToWindow()
                && !revealing && attempt == null) goBack();
    }

    private void goBack() {
        if (!guide.canGoBack()) return;
        commitBirthdayInput();
        if (guide.back()) showPage(-1);
    }

    private void commitBirthdayInput() {
        // The native spinner publishes on focus loss. Keep the last edit in the Guide's
        // draft while Birthday still owns the editor, before leaving it in either direction.
        if (guide.page() == GuidePresenter.Page.BIRTHDAY && birthdayPicker != null) {
            birthdayPicker.commitEditorInput();
        }
    }

    private void cancelEmptyNameToast() {
        if (emptyNameToast == null) return;
        emptyNameToast.cancel();
        emptyNameToast = null;
    }

    private void advance() {
        if (busy() || attempt != null) return;
        commitBirthdayInput();
        boolean held = guide.page() == GuidePresenter.Page.DEFAULT && HomeChoice.held(home);
        GuidePresenter.Action action = guide.next(name == null ? "" : name.getText().toString(),
                held, SystemClock.uptimeMillis());
        switch (action) {
            case WAIT:
                return;
            case EMPTY_NAME:
                // L3 GuideActivity.fB -> bht.ad, scoped to this guide rather than the process.
                cancelEmptyNameToast();
                Toast message = Toast.makeText(home.getApplicationContext(),
                        home.getString(R.string.guide_empty), Toast.LENGTH_SHORT);
                message.show();
                emptyNameToast = message;
                return;
            case ASK_HOME:
            case OPEN_HOME_SETTINGS:
                next.setEnabled(false);
                if (!HomeChoice.open(home, action == GuidePresenter.Action.ASK_HOME)) recoverHomeChoice();
                return;
            case SHOW:
                showPage(1);
        }
    }

    private void showPage(int direction) {
        enterViewport();
        bindOfflineExit();
        GuideClickGate.Pager.Binding binding = navigationTiming.show(guide.page());
        long now = SystemClock.uptimeMillis();
        intro.onPage(guide.page(), now);
        if (sky != null) {
            sky.page(guide.page());
            if (guide.page().ordinal() > GuidePresenter.Page.CAREER.ordinal()) releaseAgreement();
            // The separate offline exit belongs to preparation or the native fallback.
            offline.setVisibility(guide.page() == GuidePresenter.Page.AGREEMENT ? View.VISIBLE : View.GONE);
        }
        Context theme = dialog.getContext();
        LinearLayout body = column(theme);
        if (name != null) {
            name.clearFocus();
            android.view.inputmethod.InputMethodManager ime =
                    home.getSystemService(android.view.inputmethod.InputMethodManager.class);
            if (ime != null) ime.hideSoftInputFromWindow(name.getWindowToken(), 0);
        }
        name = null;
        birthdayPicker = null;
        if (sky != null && guide.page() == GuidePresenter.Page.WELCOME) {
            FrameLayout control = new FrameLayout(theme);
            control.setId(R.id.first_run_welcome_next);
            bindImageControl(control, false, R.drawable.guide_nav_next, binding);
            next = control;
        } else if (sky != null && guide.page() == GuidePresenter.Page.AGREEMENT
                && showAgreement(theme, binding, direction)) {
            return;
        } else {
            next = guide.page() == GuidePresenter.Page.LAST ? null : pageButton(theme, false, binding);
        }
        switch (guide.page()) {
            case WELCOME:
                welcome(body, now);
                break;
            case AGREEMENT:
                agreement(body);
                break;
            case CAREER:
                choiceForm(body, R.string.guide_identity, 0, guide.career().ordinal(), 15,
                        new int[]{R.string.guide_student, R.string.guide_office, R.string.guide_freelance},
                        index -> guide.select(GuidePresenter.Career.values()[index]));
                break;
            case BIRTHDAY:
                birthdayPicker = datePicker(theme);
                form(body, R.string.guide_date, 0, birthdayPicker, 0);
                break;
            case NAME:
                name = new EditText(theme);
                name.setSingleLine(true);
                name.setFilters(new android.text.InputFilter[]{
                        new android.text.InputFilter.LengthFilter(GuidePresenter.NAME_LIMIT)});
                name.setText(GuidePresenter.fieldValue(draftName == null ? guide.name() : draftName));
                draftName = null;
                // awo.setUserVisibleHint uses the trimmed length of the filtered field.
                name.setSelection(name.getText().toString().trim().length());
                if (Build.VERSION.SDK_INT >= 29) {
                    GradientDrawable cursor = new GradientDrawable();
                    cursor.setColor(Color.WHITE);
                    cursor.setSize(dp(2), -1);
                    name.setTextCursorDrawable(cursor);
                }
                name.setContentDescription(home.getString(R.string.guide_name));
                styleField(name, sky == null ? new GuideSurface(GuideSurface.Kind.FIELD)
                        : theme.getDrawable(R.drawable.guide_field_surface));
                name.setPaddingRelative(dp(8), 0, 0, 0);
                name.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
                int fieldInset = sky == null ? hitPadding(25) : 0;
                if (sky == null) padTarget(name, dp(25), fieldInset, fieldInset);
                else name.setHeight(dp(25));
                form(body, R.string.guide_name, 0, name, fieldInset);
                break;
            case DEFAULT:
                choiceForm(body, R.string.guide_question, R.string.guide_hint,
                        guide.wantsHome() ? 0 : 1, 10,
                        new int[]{R.string.guide_set, R.string.guide_decline},
                        index -> guide.select(index == 0));
                break;
            case CONFIRM:
                form(body, R.string.guide_confirm, 0, confirmation(theme), 0);
                break;
            case LAST:
                body.addView(GuideForm.title(theme, R.string.guide_welcome), WRAP_CONTENT, WRAP_CONTENT);
                LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(WRAP_CONTENT, WRAP_CONTENT);
                params.topMargin = dp(3);
                body.addView(GuideForm.title(theme, R.string.guide_check), params);
                callbacks.postDelayed(this::finish, GuidePresenter.FINISH_MS);
                break;
        }
        if (sky != null && guide.page() == GuidePresenter.Page.WELCOME) {
            RelativeLayout page = new RelativeLayout(theme);
            View logo = body.getChildAt(0);
            body.removeView(logo);
            RelativeLayout.LayoutParams center = new RelativeLayout.LayoutParams(WRAP_CONTENT, WRAP_CONTENT);
            center.addRule(RelativeLayout.CENTER_IN_PARENT);
            page.addView(logo, center);
            RelativeLayout.LayoutParams reveal = new RelativeLayout.LayoutParams(WRAP_CONTENT, WRAP_CONTENT);
            reveal.addRule(RelativeLayout.ALIGN_PARENT_BOTTOM);
            reveal.addRule(RelativeLayout.CENTER_HORIZONTAL);
            reveal.bottomMargin = dp(GuideWelcome.NEXT_BOTTOM_DP);
            page.addView(next, reveal);
            swap(page, direction);
        } else if (next == null) {
            display(body, direction);
        } else if (guide.page() == GuidePresenter.Page.WELCOME) {
            FrameLayout page = new FrameLayout(theme);
            // After the reveal, the logo starts at y=130 px (not dp). Keep Next reachable
            // even in a short landscape window via the page's vertical scroller.
            page.setMinimumHeight(GuideWelcome.TOP_PX
                    + dp(GuideWelcome.LOGO_DP + GuideWelcome.NEXT_BOTTOM_DP + 48));
            FrameLayout.LayoutParams logo = new FrameLayout.LayoutParams(
                    WRAP_CONTENT, WRAP_CONTENT, Gravity.CENTER);
            if (intro.untilLift(now) <= -GuideWelcome.LIFT_MS) {
                logo.gravity = Gravity.TOP | Gravity.CENTER_HORIZONTAL;
                logo.topMargin = GuideWelcome.TOP_PX;
            }
            page.addView(body, logo);
            FrameLayout.LayoutParams reveal = new FrameLayout.LayoutParams(
                    WRAP_CONTENT, WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
            reveal.bottomMargin = dp(GuideWelcome.NEXT_BOTTOM_DP) - hitPadding(36);
            page.addView(next, reveal);
            display(page, direction);
        } else {
            // Controls belong to the transitioning page, not a stationary toolbar.
            LinearLayout page = column(theme);
            page.addView(body, new LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT, 1));
            LinearLayout nav = new LinearLayout(theme);
            nav.setGravity(Gravity.CENTER_VERTICAL);
            addEdge(nav, pageButton(theme, true, binding), Gravity.START);
            addEdge(nav, next, Gravity.END);
            LinearLayout.LayoutParams edges = new LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT);
            edges.setMargins(dp(20), 0, dp(20), dp(30) - (next instanceof Button ? hitPadding(36) : 0));
            page.addView(nav, edges);
            display(page, direction);
        }
    }

    private static void addEdge(LinearLayout nav, View button, int edge) {
        // Constrain each to its own half so a wide translation cannot displace the other.
        FrameLayout slot = new FrameLayout(nav.getContext());
        slot.addView(button, new FrameLayout.LayoutParams(WRAP_CONTENT, WRAP_CONTENT, edge | Gravity.CENTER_VERTICAL));
        nav.addView(slot, new LinearLayout.LayoutParams(0, WRAP_CONTENT, 1));
    }

    private View pageButton(Context context, boolean back, GuideClickGate.Pager.Binding binding) {
        GuideNavArtwork.Label art = GuideNavArtwork.label(guide.page(), back);
        if (sky == null || art == null) return navigation(context, back, binding);
        FrameLayout control = new FrameLayout(context);
        bindImageControl(control, back, GuideNavButton.labelId(art), binding);
        return control;
    }

    private void bindImageControl(FrameLayout control, boolean back, int label,
                                  GuideClickGate.Pager.Binding binding) {
        if (control.getChildCount() == 0) {
            LayoutInflater.from(control.getContext()).inflate(R.layout.guide_button_images, control);
            ImageView left = control.findViewById(android.R.id.icon);
            ImageView right = control.findViewById(android.R.id.icon2);
            left.setImageResource(R.drawable.guide_nav_left);
            right.setImageResource(R.drawable.guide_nav_right);
            left.setVisibility(back ? View.VISIBLE : View.GONE);
            right.setVisibility(back ? View.GONE : View.VISIBLE);
            ((ImageView) control.findViewById(android.R.id.title)).setImageResource(label);
        }
        control.cancelPendingInputEvents();
        control.setPressed(false);
        GuideImageAction.describe(control, label, back);
        control.setOnClickListener(view -> {
            if (ownsGuideControl(view) && !busy() && attempt == null && !guide.pickerPending()
                    && binding.accept(back, SystemClock.uptimeMillis())) {
                if (back && label == R.drawable.guide_disagree) declineAgreement();
                else if (back) previous();
                else advance();
            }
        });
        control.setFocusable(true);
    }

    private void bindOfflineExit() {
        offline.cancelPendingInputEvents();
        offline.setText(R.string.guide_offline);
        offline.setOnClickListener(view -> {
            if (view == offline && ownsGuideControl(view)) dispose();
        });
    }

    private void declineAgreement() {
        if (guide.page() != GuidePresenter.Page.AGREEMENT) return;
        previous(); // The original Disagree returns to Welcome. Back alone is not a refusal.
        if (guide.page() != GuidePresenter.Page.WELCOME || offline == null) return;
        GuideViewport.Visit owner = viewportVisit;
        offline.setText(R.string.guide_home_without_agreeing);
        offline.setOnClickListener(view -> {
            if (view == offline && attempt == null && viewport.owns(owner)
                    && guide.page() == GuidePresenter.Page.WELCOME && ownsGuideControl(view)) dispose();
        });
        offline.setVisibility(View.VISIBLE);
    }

    // AgreementFragment keeps the same reader while either adjacent page is active.
    // No consent, profile or role receipt is written by either reader action.
    private boolean showAgreement(Context theme, GuideClickGate.Pager.Binding binding, int direction) {
        if (agreementPage == null) {
            try {
                if (WebView.getCurrentWebViewPackage() == null) return false;
                agreementPage = LayoutInflater.from(theme).inflate(R.layout.guide_agreement_page, pager, false);
                if (Build.VERSION.SDK_INT >= 28) {
                    LinearLayout heading = agreementPage.findViewById(R.id.guide_terms_heading);
                    ((TextView) heading.getChildAt(1)).setFallbackLineSpacing(false);
                }
                WebView reader = agreementPage.findViewById(R.id.guide_terms_browser);
                reader.setBackgroundColor(Color.TRANSPARENT);
                reader.getBackground().setAlpha(51);
                reader.getSettings().setAllowFileAccess(false);
                reader.getSettings().setAllowContentAccess(false);
                reader.getSettings().setBlockNetworkLoads(true);
                reader.setWebViewClient(new WebViewClient());
                reader.loadUrl("file:///android_asset/agreement.html");
            } catch (RuntimeException unavailable) {
                releaseAgreement();
                return false;
            }
        }
        offline.setVisibility(View.GONE);
        FrameLayout back = agreementPage.findViewById(R.id.guide_disagree);
        FrameLayout forward = agreementPage.findViewById(R.id.guide_agree);
        bindImageControl(back, true, R.drawable.guide_disagree, binding);
        bindImageControl(forward, false, R.drawable.guide_agree, binding);
        next = forward;
        setPageEnabled(agreementPage, true);
        agreementPage.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_AUTO);
        swap(agreementPage, direction);
        return true;
    }

    private void releaseAgreement() {
        if (agreementPage == null) return;
        WebView reader = agreementPage.findViewById(R.id.guide_terms_browser);
        ((ViewGroup) reader.getParent()).removeView(reader);
        reader.destroy();
        agreementPage = null;
    }

    private Button navigation(Context context, boolean back, GuideClickGate.Pager.Binding binding) {
        // If the packaged historical reader uses native views, its explicit
        // Disagree action must not turn into generic Back. Next is still navigation,
        // not a consent receipt. An ordinary build without that reader is unchanged.
        boolean refusal = back && guide.page() == GuidePresenter.Page.AGREEMENT
                && context.getResources().getBoolean(R.bool.shell_original_scene);
        Runnable action = refusal ? this::declineAgreement : back ? this::previous : this::advance;
        int text = refusal ? R.string.guide_terms_disagree_action
                : back ? R.string.guide_back : R.string.guide_next;
        GuideNavArtwork.Label art = GuideNavArtwork.label(guide.page(), back);
        boolean historical = context.getResources().getBoolean(R.bool.guide_original_welcome);
        boolean ordinaryForm = art != null && guide.page() != GuidePresenter.Page.WELCOME;
        Button button = art != null && (historical || ordinaryForm)
                ? new GuideNavButton(context, historical ? art : null, back) : new Button(context);
        button.setText(text);
        button.setOnClickListener(view -> {
            // A posted PerformClick can arrive after pause, focus loss or a role request.
            // Such input must not consume the active control's throttle window.
            if (ownsGuideControl(view) && !busy() && attempt == null && !guide.pickerPending()
                    && binding.accept(back, SystemClock.uptimeMillis())) action.run();
        });
        // GuideButtonImageView.setShowBack + hv: keep the active 20 dp icon slot and 10 dp gap
        // on one side only. Ordinary form navigation keeps the native label and draws the arrow.
        button.setBackground(null);
        focusFeedback(button);
        button.setStateListAnimator(null);
        button.setAllCaps(false);
        button.setSingleLine(false);
        button.setTextColor(new ColorStateList(
                new int[][]{new int[]{-android.R.attr.state_enabled}, new int[0]},
                new int[]{0x80ffffff, Color.WHITE}));
        button.setMinWidth(dp(96));
        button.setPaddingRelative(dp(back ? 38 : 8), dp(8), dp(back ? 8 : 38), dp(8));
        int inset = hitPadding(36);
        padTarget(button, dp(36), inset, inset);
        return button;
    }

    private int hitPadding(int visibleHeight) {
        return GuideTouchGeometry.edgePadding(dp(48), dp(visibleHeight));
    }

    // Keep the fill, focus ripple and text inside their visual bounds. The surrounding
    // real view bounds remain clickable/focusable, with no synthetic touch routing.
    private static void padTarget(TextView view, int visibleHeight, int top, int bottom) {
        int start = view.getPaddingStart();
        int end = view.getPaddingEnd();
        int textTop = view.getPaddingTop();
        int textBottom = view.getPaddingBottom();
        Drawable background = view.getBackground();
        Drawable foreground = view.getForeground();
        if (background != null) view.setBackground(new InsetDrawable(background, 0, top, 0, bottom));
        if (foreground != null) view.setForeground(new InsetDrawable(foreground, 0, top, 0, bottom));
        view.setPaddingRelative(start, textTop + top, end, textBottom + bottom);
        view.setMinHeight(visibleHeight + top + bottom);
        view.setMinimumHeight(visibleHeight + top + bottom);
    }

    private static void focusFeedback(View view) {
        android.util.TypedValue focus = new android.util.TypedValue();
        Context context = view.getContext();
        if (context.getTheme().resolveAttribute(android.R.attr.selectableItemBackground, focus, true)
                && focus.resourceId != 0) {
            view.setForeground(context.getDrawable(focus.resourceId));
        }
    }

    private void finish() {
        Dialog owner = dialog;
        View surface = pager;
        try {
            if (!guide.finish(SystemClock.uptimeMillis(), profile)) return;
        } catch (GuideProfile.WriteFailed failure) {
            guide.retryConfirmation();
            if (owner != null && owner == dialog && surface != null && surface == pager) {
                guideSaveRetryOwner = owner;
                guideSaveRetryPager = surface;
                retryGuideSave();
            }
            return;
        }
        guideHandoffPending = true;
        handoffGuide();
    }

    private void retryGuideSave() {
        if (guideSaveRetryOwner == null) return;
        if (guideSaveRetryOwner != dialog || guideSaveRetryPager != pager || !dialog.isShowing()
                || !pager.isAttachedToWindow() || home.isFinishing() || home.isDestroyed()
                || guide.page() != GuidePresenter.Page.CONFIRM) {
            retireGuideSaveRetry();
            return;
        }
        // Focus and activity resume can arrive in either order for the same Guide window.
        if (!resumed || !pager.isShown() || !pager.hasWindowFocus()) return;
        retireGuideSaveRetry();
        showPage(-1);
        Toast.makeText(home, R.string.guide_profile_save_failed, Toast.LENGTH_SHORT).show();
    }

    private void retireGuideSaveRetry() {
        guideSaveRetryOwner = null;
        guideSaveRetryPager = null;
    }

    private void handoffGuide() {
        if (!guideHandoffPending || !resumed || home.isFinishing() || home.isDestroyed()) return;
        guideHandoffPending = false;
        // The terminal timer can save in the background. M56 checks the next gate only
        // when Launcher resumes after the guide closes, not from the timer's callback alone.
        if (profile.entry(source::verified) == GuidePresenter.Entry.HOME) dispose();
        else prepare();
    }

    private void prepare() {
        navigationTiming.clear();
        clearViewport();
        closeSky();
        boolean recheck = attempt != null && attempt.state() == Preparation.State.UNAVAILABLE;
        if (attempt != null) attempt.detach();
        Runnable recordVersion = coldPreparationOwner != null ? () -> {} : profile::recordPackage;
        attempt = new Preparation(source, recordVersion, () -> showPreparation(recheck));
        // Qz/ZQ mount the actual M144 surface before connecting the source, even on cold entry.
        if (preparationPanel == null) {
            next = null;
            preparationPanel = new PreparationPanel(dialog.getContext());
            preparationPanel.checking();
            display(preparationPanel.page, 0);
        } else if (!recheck) {
            preparationPanel.checking();
        }
        // A fast missing result goes straight to Retry, not a fictional unpacking animation.
        Preparation pending = attempt;
        if (!recheck && source != Preparation.MISSING) callbacks.postDelayed(() -> {
            if (pending == attempt && pending.state() == Preparation.State.PREPARING) pending.begin();
        }, 200);
        source.prepare(pending);
    }

    private void preparationAction(Preparation owner, View action) {
        if (!ownsGuideControl(action) || busy() || owner != attempt) return;
        retireColdPreparation();
        if (owner.state() == Preparation.State.READY) {
            // Completion and Enter are separate. Recheck if the package vanished between them.
            if (profile.entry(source::verified) == GuidePresenter.Entry.HOME) dispose();
            else prepare();
        } else if (owner.retryable()) {
            prepare();
        }
    }

    private void showPreparation(boolean recheck) {
        if (preparationPanel == null || attempt == null) return;
        if (attempt.retryable()) retireColdPreparation();
        if (finishColdPreparation()) return;
        boolean stillMissing = recheck && attempt.state() == Preparation.State.UNAVAILABLE
                && preparationPanel.retry.getVisibility() == View.VISIBLE;
        preparationPanel.bind(attempt);
        if (stillMissing) Toast.makeText(home, R.string.guide_missing, Toast.LENGTH_LONG).show();
    }

    private boolean ownsColdPreparationWindow() {
        return resumed && coldPreparationOwner != null && coldPreparationOwner == dialog
                && dialog.isShowing() && !home.isFinishing() && !home.isDestroyed()
                && pager != null && pager.isAttachedToWindow() && pager.isShown();
    }

    private void coldPreparationFocusChanged(Dialog owner, boolean focused) {
        if (owner == null || owner != coldPreparationOwner) return;
        if (!focused || !ownsColdPreparationWindow()) {
            retireColdPreparation();
            return;
        }
        coldPreparationFocused = true;
        finishColdPreparation();
    }

    private boolean finishColdPreparation() {
        if (coldPreparationOwner == null || attempt == null || attempt.state() != Preparation.State.READY) {
            return false;
        }
        if (!ownsColdPreparationWindow()) {
            retireColdPreparation();
            return false;
        }
        if (!pager.hasWindowFocus()) {
            // A fast check may finish before first focus. After a loss, never replay it on regain.
            if (coldPreparationFocused) retireColdPreparation();
            return false;
        }
        retireColdPreparation();
        // Sample the exact current preparation again, including a deferred first-focus return.
        if (profile.entry(source::verified) != GuidePresenter.Entry.HOME) return false;
        dispose();
        return true;
    }

    private void retireColdPreparation() {
        coldPreparationOwner = null;
        coldPreparationFocused = false;
    }

    // M144 Qz/ZQ bind one pager. Progress, completion and retries update only the footer.
    private final class PreparationPanel {
        final View page;
        final View progress;
        final ProgressBar bar;
        final TextView notice;
        final View checking;
        final Button retry;
        final Button enter;
        final PreparationCarousel carousel;
        final boolean localGeometry = BuildConfig.LOCAL_HOME_GEOMETRY && source == Preparation.MISSING;
        private Preparation retryOwner;
        private Preparation enterOwner;

        PreparationPanel(Context context) {
            // This constructor is also reached from Guide without recreating the dialog.
            offline.setVisibility(View.VISIBLE);
            bindOfflineExit();
            boolean safeWallpaper = FirstRunWindow.bind(dialog.getWindow(), false);
            // g5 owns the wallpaper without Launcher icons behind az. Retire the
            // guide's opaque g4 backing and dim through the status inset as well.
            ((View) pager.getParent()).setBackgroundColor(Color.TRANSPARENT);
            dialog.getWindow().getDecorView().setBackgroundColor(safeWallpaper ? 0x99000000 : Color.BLACK);
            // Launcher.findViewById searches inside mLauncherView, below the content root.
            View dragLayer = home.findViewById(R.id.drag_layer);
            View desktop = dragLayer == null ? null : dragLayer.getRootView().findViewById(android.R.id.content);
            if (desktop != null && desktop.getVisibility() == View.VISIBLE) {
                hiddenDesktop = desktop;
                desktop.setVisibility(View.INVISIBLE);
            }
            page = LayoutInflater.from(context).inflate(R.layout.preparation_panel, pager, false);
            page.setBackgroundColor(Color.TRANSPARENT);
            carousel = context.getResources().getBoolean(R.bool.guide_original_features)
                    ? new PreparationCarousel(context, restoredPreparationCard) : null;
            if (carousel != null) {
                LinearLayout preview = page.findViewById(R.id.preparation_preview);
                preview.addView(carousel, 0,
                        new LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT, 1));
            }
            checking = page.findViewById(R.id.preparation_checking);
            progress = page.findViewById(R.id.preparation_progress);
            bar = page.findViewById(R.id.preparation_bar);
            notice = page.findViewById(R.id.preparation_notice);
            retry = action(R.id.preparation_retry);
            enter = action(R.id.preparation_enter);
            if (localGeometry) {
                // Keep the local exit separate from Enter. Geometry alone supplies no
                // playback receipt and must never satisfy the cold preparation gate.
                ((ViewGroup) offline.getParent()).removeView(offline);
                offline.setText(R.string.guide_enter);
                styleAction(offline);
                GuideForm.textMetrics(offline);
                ((LinearLayout) enter.getParent()).addView(offline, WRAP_CONTENT, dp(36));
            }
        }

        void checking() {
            if (localGeometry) offline.setVisibility(View.GONE);
            checking.setVisibility(View.VISIBLE);
            progress.setVisibility(View.GONE);
            notice.setVisibility(View.GONE);
            bindActions(null, null);
        }

        void bind(Preparation owner) {
            checking.setVisibility(View.GONE);
            Preparation.State state = owner.state();
            if (localGeometry && state == Preparation.State.UNAVAILABLE) {
                progress.setVisibility(View.GONE);
                notice.setVisibility(View.GONE);
                bindActions(null, null);
                offline.setVisibility(View.VISIBLE);
                return;
            }
            if (localGeometry) offline.setVisibility(View.GONE);
            boolean loading = state == Preparation.State.PREPARING || state == Preparation.State.PROGRESS;
            if (loading) {
                bar.setIndeterminate(state == Preparation.State.PREPARING);
                bar.setProgress(owner.progress());
            }
            progress.setVisibility(loading ? View.VISIBLE : View.GONE);
            if (owner.retryable()) {
                notice.setText(state == Preparation.State.UNAVAILABLE
                        ? R.string.guide_missing : R.string.guide_interrupted);
            }
            notice.setVisibility(owner.retryable() ? View.VISIBLE : View.GONE);
            bindActions(owner.retryable() ? owner : null,
                    state == Preparation.State.READY ? owner : null);
        }

        private void bindActions(Preparation retryFor, Preparation enterFor) {
            if (retryOwner != retryFor) retryOwner = bindAction(retry, retryFor);
            if (enterOwner != enterFor) enterOwner = bindAction(enter, enterFor);
        }

        private Preparation bindAction(Button button, Preparation owner) {
            // View.PerformClick resolves its listener when it runs, not when it was queued.
            // An old Retry on this stable panel must not be delivered to its replacement.
            button.cancelPendingInputEvents();
            button.setPressed(false);
            button.setOnClickListener(owner == null ? null : view -> preparationAction(owner, view));
            button.setVisibility(owner == null ? View.GONE : View.VISIBLE);
            return owner;
        }

        private Button action(int id) {
            Button button = page.findViewById(id);
            styleAction(button);
            int inset = hitPadding(36);
            padTarget(button, dp(36), inset, inset);
            return button;
        }

        private void styleAction(Button button) {
            StateListDrawable states = new StateListDrawable();
            states.addState(new int[]{android.R.attr.state_pressed}, preparationButton(0x66ffffff));
            states.addState(new int[0], preparationButton(Color.TRANSPARENT));
            button.setTextColor(Color.WHITE);
            focusFeedback(button);
            button.setBackgroundTintList(null);
            button.setBackground(states);
            button.setPadding(dp(16), 0, dp(16), 0);
        }
    }

    private GradientDrawable preparationButton(int fill) {
        GradientDrawable outline = new GradientDrawable();
        outline.setColor(fill);
        outline.setCornerRadius(dp(36));
        outline.setStroke(dp(1), Color.WHITE);
        return outline;
    }

    private void welcomeArt(View group, long now) {
        ImageView logo = group.findViewById(android.R.id.icon);
        ImageView version = group.findViewById(android.R.id.icon2);
        AnimationDrawable frames = (AnimationDrawable) logo.getDrawable();
        // awq.adm starts the one-shot qk drawable. Seek only on a retained visit.
        if (intro.untilLift(now) == GuidePresenter.LOGO_MS) {
            frames.start();
        } else logo.post(new Runnable() {
            @Override public void run() {
                if (dialog == null || !logo.isAttachedToWindow()) return;
                long time = SystemClock.uptimeMillis();
                logo.setImageDrawable(frames.getFrame(intro.frame(time)));
                long delay = intro.untilNextFrame(time);
                if (delay > 0) callbacks.postDelayed(this, delay);
            }
        });
        if (intro.untilNext(now) <= 0) {
            version.setVisibility(View.VISIBLE);
            return;
        }
        callbacks.postDelayed(() -> {
            if (dialog == null || !version.isAttachedToWindow()) return;
            version.setVisibility(View.VISIBLE);
            long elapsed = -intro.untilVersion(SystemClock.uptimeMillis());
            if (elapsed >= GuideWelcome.FADE_MS) return;
            ObjectAnimator fade = ObjectAnimator.ofFloat(version, View.ALPHA, 0f, 1f);
            fade.setDuration(GuideWelcome.FADE_MS);
            fade.setCurrentPlayTime(Math.max(0L, elapsed));
            fade.start();
        }, Math.max(0L, intro.untilVersion(now)));
    }

    private void welcome(LinearLayout body, long now) {
        if (body.getResources().getBoolean(R.bool.guide_original_welcome)) {
            View title = LayoutInflater.from(body.getContext()).inflate(R.layout.guide_welcome, body, false);
            body.addView(title);
            title.setId(R.id.first_run_welcome_title);
            welcomeArt(title, now);
        } else {
            TextView title = new TextView(body.getContext());
            title.setId(R.id.first_run_welcome_title);
            title.setText(R.string.home_name);
            title.setGravity(Gravity.CENTER);
            body.addView(title, WRAP_CONTENT, WRAP_CONTENT);
            title.setHeight(dp(GuideWelcome.LOGO_DP));
            title.setTextSize(22);
        }
        if (sky != null) liftWelcome(body.getChildAt(0), now);
        else liftWelcome(body, now);
        revealNext(now);
    }

    private void liftWelcome(View body, long now) {
        long lift = intro.untilLift(now);
        if (lift > -GuideWelcome.LIFT_MS) {
            // A retained Back can seek the lift before the new attached body has laid out.
            body.postDelayed(() -> {
                if (dialog == null || !body.isAttachedToWindow()) return;
                ValueAnimator move = ValueAnimator.ofFloat(0f, 1f);
                move.setInterpolator(new DecelerateInterpolator());
                move.setDuration(GuideWelcome.LIFT_MS);
                Runnable place = () -> {
                    if (body.isAttachedToWindow()) {
                        body.setTranslationY((GuideWelcome.TOP_PX - body.getTop())
                                * move.getAnimatedFraction());
                    }
                };
                // Preserve the same center-to-anchor fraction after a first layout or resize,
                // including a resize after the animation has already reached the anchor.
                View.OnLayoutChangeListener layout = (v, l, t, r, b, oldL, oldT, oldR, oldB) -> place.run();
                body.addOnLayoutChangeListener(layout);
                body.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                    @Override public void onViewAttachedToWindow(View view) { }

                    @Override public void onViewDetachedFromWindow(View view) {
                        view.removeOnLayoutChangeListener(layout);
                        view.removeOnAttachStateChangeListener(this);
                        move.cancel();
                    }
                });
                move.addUpdateListener(animation -> place.run());
                move.setCurrentPlayTime(Math.max(0L, -intro.untilLift(SystemClock.uptimeMillis())));
                move.start();
            }, Math.max(0L, lift));
        } else if (sky != null) {
            body.addOnLayoutChangeListener((v, l, t, r, b, ol, ot, or, ob) ->
                    v.setTranslationY(GuideWelcome.TOP_PX - t));
        }
    }

    private void revealNext(long now) {
        long reveal = intro.untilNext(now);
        revealing = reveal > 0;
        if (reveal <= -GuideWelcome.FADE_MS) return;
        View control = next;
        control.setVisibility(View.INVISIBLE);
        callbacks.postDelayed(() -> {
            revealing = false;
            control.setVisibility(View.VISIBLE);
            ObjectAnimator fade = ObjectAnimator.ofFloat(control, View.ALPHA, 0f, 1f);
            fade.setDuration(GuideWelcome.FADE_MS);
            fade.setCurrentPlayTime(Math.max(0L, -intro.untilNext(SystemClock.uptimeMillis())));
            fade.start();
        }, Math.max(0L, reveal));
    }

    private void agreement(LinearLayout body) {
        Context context = body.getContext();
        LinearLayout.LayoutParams heading = new LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT);
        heading.gravity = Gravity.START;
        heading.setMarginStart(dp(20));
        heading.topMargin = dp(30);
        body.addView(GuideForm.heading(context, R.string.guide_agreement, 0, 10), heading);
        boolean historical = context.getResources().getBoolean(R.bool.shell_original_scene);
        GradientDrawable panel = new GradientDrawable();
        panel.setColor(0x34ffffff);
        panel.setCornerRadius(dp(3));
        LinearLayout.LayoutParams content = new LinearLayout.LayoutParams(
                MATCH_PARENT, historical ? 0 : WRAP_CONTENT, 1);
        content.setMargins(dp(15), dp(10), dp(15), dp(20));
        if (historical) {
            ScrollView reader = (ScrollView) View.inflate(context, R.layout.guide_terms_reader, null);
            agreementScroll = reader;
            reader.setBackground(panel);
            reader.addView(GuideAgreement.document(context), MATCH_PARENT, WRAP_CONTENT);
            body.addView(reader, content);
        } else {
            TextView notice = new TextView(context);
            notice.setText(R.string.guide_no_terms);
            notice.setTextColor(Color.WHITE);
            notice.setPadding(dp(12), dp(12), dp(12), dp(12));
            notice.setBackground(panel);
            body.addView(notice, content);
        }
    }

    private void form(LinearLayout body, int label, int detail, View control, int hitInset) {
        boolean summary = guide.page() == GuidePresenter.Page.CONFIRM;
        int gap = guide.page() == GuidePresenter.Page.BIRTHDAY ? 10 : 15;
        body.addView(new GuideForm(body.getContext(), label, detail, control, gap, summary, hitInset),
                MATCH_PARENT, MATCH_PARENT);
    }

    private BirthdayPicker datePicker(Context context) {
        return new BirthdayPicker(context, guide, () -> birthdayEditor(context));
    }

    private DatePicker birthdayEditor(Context context) {
        DatePicker picker = (DatePicker) View.inflate(context, R.layout.guide_birthday, null);
        // The platform spinner may need more than the L3 wheel's 120 dp. Never crop its controls.
        picker.setMinimumHeight(dp(120));
        Calendar date = guide.birthday();
        picker.setMinDate(new GregorianCalendar(1900, Calendar.JANUARY, 1).getTimeInMillis());
        int lastYear = new GregorianCalendar().get(Calendar.YEAR);
        picker.setMaxDate(new GregorianCalendar(lastYear, Calendar.DECEMBER, 31).getTimeInMillis());
        picker.init(date.get(Calendar.YEAR), date.get(Calendar.MONTH), date.get(Calendar.DAY_OF_MONTH),
                (view, year, month, day) -> {
                    if (guide.page() == GuidePresenter.Page.BIRTHDAY && birthdayPicker != null
                            && birthdayPicker.ownsEditor(view)) {
                        guide.setBirthday(year, month, day);
                    }
                });
        return picker;
    }

    private void styleField(TextView view, Drawable surface) {
        view.setBackgroundTintList(null);
        view.setBackground(surface);
        GuideForm.textMetrics(view);
        view.setTextColor(Color.WHITE);
        if (view instanceof EditText) view.setWidth(dp(GuideSurfaceGeometry.CONTROL_DP));
        else view.setMinWidth(dp(GuideSurfaceGeometry.CONTROL_DP));
        view.setPadding(0, 0, 0, 0);
    }

    private void choiceForm(LinearLayout body, int label, int detail, int selected,
                            int spacing, int[] labels, java.util.function.IntConsumer choose) {
        Context context = body.getContext();
        RadioGroup group = new RadioGroup(context);
        int gap = dp(spacing);
        int visible = dp(29);
        int outside = sky == null ? GuideTouchGeometry.selectorOutsidePadding(dp(48), visible, gap, dp(15)) : 0;
        group.setOrientation(RadioGroup.VERTICAL);
        group.setGravity(Gravity.CENTER_HORIZONTAL);
        for (int i = 0; i < labels.length; i++) {
            RadioButton item = new RadioButton(context);
            item.setId(View.generateViewId());
            item.setText(labels[i]);
            item.setButtonDrawable(null);
            item.setGravity(Gravity.CENTER);
            int referenceWidth = dp(GuideSurfaceGeometry.CONTROL_DP);
            if (sky != null) {
                styleField(item, context.getDrawable(R.drawable.guide_option));
                RadioGroup.LayoutParams params = new RadioGroup.LayoutParams(referenceWidth, visible);
                if (i > 0) params.topMargin = gap;
                group.addView(item, params);
                continue;
            }
            focusFeedback(item);
            styleField(item, GuideSurface.choice());
            padTarget(item, visible, GuideTouchGeometry.selectorTop(i, gap, outside),
                    GuideTouchGeometry.selectorBottom(i, labels.length, gap, outside));
            boolean fixed = GuideSurfaceGeometry.fixedSelectorWidth(
                    context.getResources().getConfiguration().fontScale,
                    android.text.Layout.getDesiredWidth(item.getText(), item.getPaint()), referenceWidth);
            group.addView(item, new RadioGroup.LayoutParams(fixed ? referenceWidth : WRAP_CONTENT, WRAP_CONTENT));
        }
        group.check(group.getChildAt(selected).getId());
        GuideViewport.Visit owner = viewportVisit;
        int[] accepted = {selected};
        group.setOnCheckedChangeListener((view, id) -> {
            if (!viewport.owns(owner)) return;
            int index = view.indexOfChild(view.findViewById(id));
            if (index < 0 || index == accepted[0]) return;
            if (!resumed || guide.pickerPending() || !view.isEnabled()
                    || !view.isAttachedToWindow() || !view.hasWindowFocus()) {
                // A queued native click can outlive focus. Keep the visible choice in
                // sync with this visit's answer without reapplying it to the presenter.
                view.check(view.getChildAt(accepted[0]).getId());
                return;
            }
            accepted[0] = index;
            choose.accept(index);
        });
        form(body, label, detail, group, outside);
    }

    private GuideSummary confirmation(Context context) {
        GuideSummary panel = new GuideSummary(context);
        Calendar date = guide.birthday();
        int career = new int[]{R.string.guide_student, R.string.guide_office,
                R.string.guide_soho}[guide.career().ordinal()];
        panel.addRow(R.string.guide_role_label, home.getString(career));
        panel.addRow(R.string.guide_date_label, home.getString(R.string.guide_chosen_date,
                date.get(Calendar.YEAR), date.get(Calendar.MONTH) + 1, date.get(Calendar.DAY_OF_MONTH)));
        panel.addRow(R.string.guide_name_label, guide.name());
        // awl.ZQ: the presenter has already replaced intent with the actual resolved role.
        panel.addRow(R.string.guide_home_label, home.getString(
                guide.wantsHome() ? R.string.guide_yes : R.string.guide_no));
        return panel;
    }

    // Only a vertical content scroller. Horizontal swipes cannot change the current page.
    private void enterViewport() {
        if (guide.page() == GuidePresenter.Page.LAST) {
            clearViewport();
            return;
        }
        viewportVisit = viewport.enter(guide.page(),
                visibleOffset(pageScroll, viewportVisit == null ? 0 : viewportVisit.outer),
                visibleOffset(agreementScroll, viewportVisit == null ? 0 : viewportVisit.reader));
        pageScroll = agreementScroll = null;
    }

    private static int visibleOffset(ScrollView scroll, int pendingOffset) {
        // Fast navigation before a layout, or a detached outgoing root, does not make
        // that root's initial zero a new reading position.
        return scroll != null && scroll.isAttachedToWindow() && scroll.isLaidOut()
                ? scroll.getScrollY() : pendingOffset;
    }

    private void clearViewport() {
        viewport.clear();
        viewportVisit = null;
        pageScroll = agreementScroll = null;
    }

    private void restoreViewport(ScrollView scroll, int offset, GuideViewport.Visit visit) {
        if (scroll == null || offset == 0) return;
        scroll.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
            @Override public void onLayoutChange(View view, int left, int top, int right, int bottom,
                    int oldLeft, int oldTop, int oldRight, int oldBottom) {
                view.removeOnLayoutChangeListener(this);
                if (viewport.owns(visit) && view.isAttachedToWindow()
                        && (scroll == pageScroll || scroll == agreementScroll)) {
                    // ScrollView clamps an old offset to the newly measured content.
                    scroll.scrollTo(0, offset);
                }
            }
        });
    }

    private void display(View body, int direction) {
        View incoming = body;
        if (attempt != null || guide.page() != GuidePresenter.Page.AGREEMENT || sky == null) {
            ScrollView scroll = new ScrollView(body.getContext());
            scroll.setFillViewport(true);
            scroll.addView(body, MATCH_PARENT, WRAP_CONTENT);
            incoming = scroll;
            if (viewportVisit != null) pageScroll = scroll;
        }
        if (viewportVisit != null) {
            restoreViewport(pageScroll, viewportVisit.outer, viewportVisit);
            restoreViewport(agreementScroll, viewportVisit.reader, viewportVisit);
        }
        swap(incoming, direction);
    }

    private void swap(View incoming, int direction) {
        int target = guide.page().ordinal();
        if (direction == 0 || pageOwner < 0) {
            retireTravel();
            pager.removeAllViews();
            pager.addView(incoming);
            if (attempt == null) {
                travel.reset(target);
                pageOwner = target;
                pageLayers[target] = incoming;
            }
            return;
        }

        View outgoing = pageLayers[pageOwner];
        outgoing.clearFocus();
        setPageEnabled(outgoing, false);
        outgoing.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        GuidePageTravel.Trip trip = travel.retarget(target);
        cancelTransition();

        removeLayer(target);
        pageLayers[target] = incoming;
        pageOwner = target;
        pager.addView(incoming);
        for (int i = 0; i < pageLayers.length; i++) {
            if (!trip.traverses(i)) removeLayer(i);
        }
        renderTravel();
        if (!trip.moves()) {
            settleTravel(target);
            return;
        }

        ValueAnimator run = ValueAnimator.ofFloat(0f, 1f);
        transition = run;
        run.setInterpolator(new LinearInterpolator());
        run.setDuration(GuidePresenter.TRANSITION_MS);
        run.addUpdateListener(animation -> {
            float fraction = animation.getAnimatedFraction();
            if (transition != run || !travel.move(trip, fraction)) return;
            if (fraction >= 1f) settleTravel(target);
            else renderTravel();
        });
        run.start();
    }

    private void renderTravel() {
        for (int page = 0; page < pageLayers.length; page++) {
            View layer = pageLayers[page];
            if (layer != null) transform(layer, travel.offset(page));
        }
    }

    private void settleTravel(int target) {
        travel.reset(target);
        transition = null;
        renderTravel();
        for (int page = 0; page < pageLayers.length; page++) {
            if (page != target) removeLayer(page);
        }
    }

    private void removeLayer(int page) {
        View layer = pageLayers[page];
        if (layer == null) return;
        pageLayers[page] = null;
        pager.removeView(layer);
    }

    private void cancelTransition() {
        ValueAnimator outgoing = transition;
        transition = null;
        if (outgoing != null) outgoing.cancel();
    }

    private void pagerDetached(View owner) {
        if (guideSaveRetryPager == owner) retireGuideSaveRetry();
        if (pager != owner) return;
        retireColdPreparation();
        if (transition == null || pageOwner < 0) return;
        travel.stop();
        cancelTransition();
        settleTravel(pageOwner);
    }

    private void retireTravel() {
        travel.stop();
        cancelTransition();
        pageOwner = -1;
        java.util.Arrays.fill(pageLayers, null);
    }

    private static void setPageEnabled(View view, boolean enabled) {
        view.setEnabled(enabled);
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) setPageEnabled(group.getChildAt(i), enabled);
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

    private int dp(int value) {
        return Math.round(value * home.getResources().getDisplayMetrics().density);
    }

    private void closeHomeRecovery() {
        AlertDialog retired = homeRecovery;
        homeRecovery = null;
        if (retired != null) retired.dismiss();
    }

    private void recoverHomeChoice() {
        if (homeRecovery != null) return;
        // M318's Select / Return sequence stays inside this guide. Never cover Android's picker.
        int steps = guide.wantsHome() ? R.string.guide_home_recovery_steps
                : R.string.guide_home_recovery_change_steps;
        AlertDialog sheet = new AlertDialog.Builder(home)
                .setTitle(R.string.guide_home_recovery_title)
                .setMessage(steps)
                .setPositiveButton(R.string.guide_home_recovery_open, null)
                .setNegativeButton(R.string.guide_home_recovery_skip, null)
                .create();
        homeRecovery = sheet;
        sheet.setCanceledOnTouchOutside(false);
        sheet.setOnDismissListener(closed -> {
            if (homeRecovery != sheet) return;
            homeRecovery = null;
            guide.pickerAborted();
            if (next != null) next.setEnabled(true);
        });
        try {
            sheet.show();
        } catch (WindowManager.BadTokenException unavailable) {
            closeHomeRecovery();
            guide.pickerAborted();
            if (next != null) next.setEnabled(true);
            return;
        }
        sheet.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(view -> {
            if (!ownsHomeRecovery(sheet, view)) return;
            if (HomeChoice.openRecoverySettings(home)) {
                closeHomeRecovery(); // The existing for-result contract still owns Next.
            } else {
                sheet.setMessage(home.getString(steps) + "\n\n"
                        + home.getString(R.string.guide_home_recovery_unavailable));
            }
        });
        sheet.getButton(AlertDialog.BUTTON_NEGATIVE).setOnClickListener(view -> {
            if (!ownsHomeRecovery(sheet, view)) return;
            closeHomeRecovery();
            guide.pickerReturned();
            next.setEnabled(true);
            advance(); // Resample Home before showing the summary, even when skipping.
        });
    }

    private boolean ownsHomeRecovery(AlertDialog sheet, View action) {
        return sheet == homeRecovery && sheet.isShowing() && guide.pickerPending()
                && next != null && ownsGuideControl(action);
    }

    private boolean ownsGuideControl(View action) {
        return resumed && dialog != null && dialog.isShowing()
                && !home.isFinishing() && !home.isDestroyed()
                && action.isAttachedToWindow() && action.isEnabled()
                && action.isShown() && action.hasWindowFocus();
    }
}
