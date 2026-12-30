package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.FrameLayout;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.List;
import java.util.function.BooleanSupplier;

import com.android.launcher3.AbstractFloatingView;
import com.android.launcher3.BuildConfig;
import com.android.launcher3.CellLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.R;
import com.android.launcher3.Workspace;

/** One underlay for one bound desktop. The service page contains controls, not a second renderer. */
public final class HomeCompanion extends FrameLayout implements ViewTreeObserver.OnPreDrawListener, ClassicWardrobeEntry {
    private static final String OMIT = "debug_omit_figure";

    private final Launcher launcher;
    private final Workspace workspace;
    private final SharedPreferences settings;
    final ClassicReturnInput returnInput;
    private final CompanionPanel panel;
    private final CompanionVoiceControls voiceControls;
    private final CompanionDisplayControls displayControls;
    private BirdSelection.Look bound;
    private HomeFigure figure;
    private ClassicAttachment classic;
    private ClassicAttachment candidate;
    private ClassicAttachment startup;
    private View geometryPreview;
    private boolean geometryUnavailable;
    private final ClassicWardrobeStatus wardrobeStatus = new ClassicWardrobeStatus(SystemClock::elapsedRealtime);
    private ClassicReadiness.Request preparation;
    private Runnable preparationDeadline;
    private ClassicWardrobeStatus.Attempt manualPreparation;
    private ClassicReadiness.Request wardrobeRequest;
    private Object wardrobeOwner;
    private AlertDialog wardrobeDialog;
    private AlertDialog wardrobeStatusDialog;
    private Row statusRow;
    private Owner wardrobeOrigin;
    private ClassicVoiceChooser.Draft wardrobeVoiceDraft;
    private PassiveWardrobe passiveWardrobe;
    private Owner wardrobeApplyOrigin;
    private Owner wardrobeProfileReturn;
    private VoiceHandoff voiceHandoff;
    private int wardrobeOriginPage;
    private long foregroundOriginEpoch;
    private long wardrobeDialogRevision;
    private boolean resumed;
    private boolean active;
    private final TouchRegistration touchRegistration;
    private WorkspaceInput workspaceInput;
    private WorkspaceInput geometryInput;
    private boolean disposed;

    public HomeCompanion(Context context, TouchRegistration touchRegistration,
            View settingsControls, View fixtureControls) {
        super(context);
        setId(R.id.classic_home_companion);
        setSaveEnabled(false);
        this.touchRegistration = touchRegistration;
        launcher = Launcher.getLauncher(context);
        workspace = launcher.getWorkspace();
        settings = CompanionVoiceControls.preferences(launcher);
        returnInput = launcher.classicHomeReturnInput();
        panel = new CompanionPanel(this, fixtureControls);
        fixtureControls.findViewById(R.id.bird_missing_clip).setVisibility(BuildConfig.COMPANION_FIXTURE ? VISIBLE : GONE);
        CheckBox voice = fixtureControls.findViewById(R.id.bird_mute);
        CheckBox touchVoice = fixtureControls.findViewById(R.id.bird_touch_voice);
        CheckBox show = settingsControls.findViewById(R.id.companion_show_character);
        CheckBox touch = settingsControls.findViewById(R.id.companion_touch_character);
        CheckBox shakeVoice = addActivityVoiceRow(touch, R.layout.classic_shake_voice);
        CheckBox batteryVoice = addActivityVoiceRow(shakeVoice == null ? touch : shakeVoice,
                R.layout.classic_battery_voice);
        voiceControls = new CompanionVoiceControls(settings, voice, touchVoice, shakeVoice, batteryVoice,
                this::showActivityVoice, () -> !disposed && isAttachedToWindow(), this::refreshFigureVoice);
        displayControls = new CompanionDisplayControls(settings, show, touch,
                () -> !disposed && isAttachedToWindow(), this::displayPolicyChanged);
        CheckBox omit = fixtureControls.findViewById(R.id.bird_omit);
        omit.setVisibility(BuildConfig.COMPANION_FIXTURE ? VISIBLE : GONE);
        omit.setChecked(BuildConfig.COMPANION_FIXTURE && settings.getBoolean(OMIT, false));
        omit.setOnCheckedChangeListener((button, checked) -> {
            if (!BuildConfig.COMPANION_FIXTURE) return;
            settings.edit().putBoolean(OMIT, checked).apply();
            if (checked) {
                cancelStartup();
                cancelPreparation();
                wardrobeStatus.reset();
                cancelWardrobe();
                detachClassic();
            }
            bindFigure(!checked);
            if (!checked) prepareClassic();
        });
        fixtureControls.findViewById(R.id.bird_return).setOnClickListener(v -> showPage(launcher.companionScreenId()));
        bindFigure(!omit.isChecked());
        panel.start();
    }

    private CheckBox addActivityVoiceRow(CheckBox beside, int layout) {
        if (!(beside.getParent() instanceof ViewGroup)) return null;
        ViewGroup parent = (ViewGroup) beside.getParent();
        CheckBox row = (CheckBox) launcher.getLayoutInflater()
                .inflate(layout, parent, false);
        parent.addView(row, parent.indexOfChild(beside) + 1);
        return row;
    }

    private boolean showActivityVoice() {
        return classic != null && classic.snapshot == ClassicReadiness.current()
                && !classic.playback.session.closed() && classic.playback.usesL3Activities();
    }

    boolean isMuted() { return CompanionVoiceControls.muted(settings); }

    private void refreshFigureVoice() {
        if (classic != null) classic.playback.voicePolicyChanged();
        if (figure == null) return;
        figure.setMuted(isMuted());
        figure.setTouchVoiceEnabled(CompanionVoiceControls.touchEnabled(settings));
    }

    private void displayPolicyChanged(boolean show, boolean touch, boolean displayChanged, boolean touchChanged) {
        if (displayChanged && !show) {
            cancelStartup();
            cancelPreparation();
            wardrobeStatus.reset();
            cancelWardrobe();
            stop();
        }
        if (touchChanged) {
            if (figure != null) figure.setTouchEnabled(touch);
            revokeGeometryInput();
            // Neither a pending tap nor a tracking-only stroke can cross a policy change.
            if (classic != null) {
                revokeInput(classic);
                classic.playback.cancelWorkspaceTouch();
            }
        }
        if (displayChanged) {
            if (show) prepareClassic();
            invalidate();
        }
    }

    private boolean showCharacter() { return CompanionDisplayControls.showsCharacter(settings); }

    private boolean touchCharacter() { return CompanionDisplayControls.allowsTouch(settings); }

    boolean hasFigure() { return figure != null; }

    void bindState(BirdSelection.Look look, CompanionState.Progress progress, String detail) {
        if (figure == null || disposed) return;
        if (bound != look) {
            boolean announceColor = bound != null && canReact() && bound.teal != look.teal;
            figure.applyLook(look);
            bound = look;
            if (announceColor) {
                announceForAccessibility(getContext().getString(look.teal
                        ? R.string.fixture_alternate : R.string.bird_plum));
            }
        }
        figure.setProgress(progress);
        figure.setContentDescription(detail);
        invalidate();
    }

    boolean canTap() { return canReact() && panel.idle(); }

    void reacted(ReactionController.Motion motion) { panel.reacted(motion); }

    private void bindFigure(boolean available) {
        available = available && BuildConfig.COMPANION_FIXTURE;
        if (disposed || available == (figure != null)) return;
        if (!available) {
            if (classic == null) stop();
            figure.dispose();
            removeView(figure);
            figure = null;
            bound = null;
        } else {
            figure = new HomeFigure(getContext(), this);
            refreshFigureVoice();
            figure.setTouchEnabled(touchCharacter());
            figure.setVisibility(INVISIBLE);
            addView(figure, LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT);
        }
        panel.render();
    }

    void setTeal(boolean checked) {
        if (canReact()) panel.setTeal(checked);
    }

    void showPage(long id) {
        int index = workspace.getPageIndexForScreenId(id);
        if (!disposed && index >= 0) workspace.snapToPage(index);
    }

    void editPage() {
        CellLayout page = workspace.getScreenWithId(launcher.companionScreenId());
        if ((canReact() || (classic != null && canUseClassicTouch(classic.view()))) && page != null) page.performLongClick();
    }

    private final class ClassicAttachment {
        ClassicReadiness.Snapshot snapshot;
        ClassicReadiness.Trial trial;
        boolean voiceReplacement;
        boolean outfitProfileSelection;
        boolean colorProfileSelection;
        int roleRosterScroll = -1;
        ClassicHomePlayback playback;
        boolean resumed;
        Runnable startupTimeout;
        long startupBy;
        // A slide belongs to one already accepted Home, never a startup or wardrobe trial.
        boolean away;
        long returnAt;
        boolean animateReturn;
        Object slide;
        int frameWidth, frameHeight;
        BooleanSupplier frameWindow;
        boolean holdingSwipeFrame;
        private boolean awaitingSwipePauseLoss;

        void clearSwipeFrame() {
            holdingSwipeFrame = false;
            awaitingSwipePauseLoss = false;
            frameWindow = null;
            frameWidth = frameHeight = 0;
        }

        boolean consumeSwipePauseLoss() {
            if (!awaitingSwipePauseLoss) return false;
            awaitingSwipePauseLoss = false;
            return true;
        }

        private void cancelSlide() {
            if (slide == null) return;
            slide = null;
            view().animate().cancel();
        }

        private void slideTo(int y, boolean animated) {
            cancelSlide();
            View layer = view();
            if (!animated) {
                layer.setTranslationY(y);
                if (away) layer.setVisibility(INVISIBLE);
                return;
            }
            Object ticket = new Object();
            slide = ticket;
            layer.animate().translationY(y).setDuration(300L).withEndAction(() -> {
                if (slide != ticket || classic != this) return;
                slide = null;
                if (away) layer.setVisibility(INVISIBLE);
                invalidate();
            }).start();
        }

        void resetTravel() {
            if (!away && slide == null) return;
            cancelSlide();
            away = false;
            returnAt = 0;
            view().setTranslationY(0);
        }

        int travelHeight() {
            return Math.max(view().getHeight(), view().getRootView().getHeight());
        }

        void leaveWorkspace() {
            returnAt = 0;
            if (away) return;
            away = true;
            clearSwipeFrame();
            // Move only the last texture. Retire touch, audio and GL work immediately.
            active = false;
            pause(false);
            slideTo(travelHeight(), workspace.isSwitchingState());
        }

        void waitForWorkspace() {
            long now = SystemClock.uptimeMillis();
            if (returnAt == 0) {
                returnAt = now + 500;
                animateReturn = workspace.isSwitchingState();
                postInvalidateDelayed(500);
            }
            if (now < returnAt || !canPresentCharacter()) return;
            returnAt = 0;
            cancelSlide();
            away = false;
            view().setTranslationY(travelHeight());
            active = true;
            resume();
            slideTo(0, animateReturn);
        }

        ClassicAttachment(ClassicReadiness.Snapshot snapshot, ClassicReadiness.Trial trial) {
            this.snapshot = snapshot;
            this.trial = trial;
        }

        View view() { return playback.view; }

        void resume() {
            if (resumed) return;
            clearSwipeFrame();
            resumed = true;
            view().setVisibility(VISIBLE);
            playback.session.resume();
        }

        void pause(boolean hide) {
            pause(hide, false);
        }

        void pause(boolean hide, boolean swipe) {
            revokeInput(this);
            if (hide) {
                clearSwipeFrame();
                resetTravel();
                view().setVisibility(INVISIBLE);
            }
            if (!resumed) return;
            resumed = false;
            // Input is already retired. Only the renderer notification inside this
            // deliberate session pause can acknowledge the passive handoff.
            awaitingSwipePauseLoss = swipe && holdingSwipeFrame;
            try {
                playback.session.pause();
            } finally {
                awaitingSwipePauseLoss = false;
            }
        }

        void release() {
            clearSwipeFrame();
            resetTravel();
            revokeInput(this);
            playback.session.release();
            removeView(view());
        }
    }

    private boolean originalHomeOwner() {
        return !disposed && isAttachedToWindow() && resumed
                && !(BuildConfig.COMPANION_FIXTURE && settings.getBoolean(OMIT, false));
    }

    private boolean canPrepareClassic() {
        return originalHomeOwner() && showCharacter();
    }

    private void prepareClassic() { prepareClassic(null); }

    private void prepareClassic(AlertDialog explicitOwner) {
        if (classic != null || startup != null || preparation != null
                || !ClassicReadiness.hasOriginalSource()) return;
        if (explicitOwner != null && (wardrobeStatusDialog != explicitOwner
                || !ownsWardrobeDialog(explicitOwner))) return;
        ClassicWardrobeStatus.Attempt attempt = wardrobeStatus.start(canPrepareClassic(), explicitOwner,
                ClassicReadiness.current().ready);
        if (attempt == null) return;
        if (explicitOwner != null) manualPreparation = attempt;
        preparation = ClassicReadiness.prepare(getContext(), snapshot -> {
            // Dismissal can precede OnDismiss delivery. A queued success is not allowed
            // to attach to that already-closed dialog or to any later dialog instance.
            if (!acceptsPreparation(attempt)) {
                cancelPreparation(attempt, false);
                return;
            }
            ClassicWardrobeStatus.Result result;
            if (snapshot.isPreparedOriginal()) result = ClassicWardrobeStatus.Result.PREPARED;
            else if ("error".equals(snapshot.reason)) result = ClassicWardrobeStatus.Result.ERROR;
            else result = ClassicWardrobeStatus.Result.MISSING;
            if (!wardrobeStatus.finish(attempt, result)) {
                preparationTimedOut(attempt);
                return;
            }
            clearPreparation(attempt, false);
            if (canPrepareClassic() && classic == null && startup == null && snapshot.isPreparedOriginal()
                    && snapshot == ClassicReadiness.current()) {
                try {
                    // Preparation proves the files, not the first window. Keep the fallback owner
                    // until a held original scene has drawn and swapped its exact covered buffer.
                    startup = attachClassic(snapshot.prepared, snapshot, null);
                    invalidate();
                } catch (RuntimeException | LinkageError unavailable) {
                    ClassicReadiness.failed(snapshot);
                    wardrobeStatus.markError();
                }
            }
            refreshWardrobeStatus();
        });
        preparationDeadline = () -> preparationTimedOut(attempt);
        if (!postDelayed(preparationDeadline, ClassicWardrobeStatus.PREPARATION_TIMEOUT_MS)) {
            cancelPreparation(attempt, false);
            wardrobeStatus.markError();
        }
        refreshWardrobeStatus();
    }

    private boolean acceptsPreparation(ClassicWardrobeStatus.Attempt attempt) {
        AlertDialog dialog = wardrobeStatusDialog;
        return wardrobeStatus.accepts(attempt, dialog,
                ownsWardrobeDialog(dialog));
    }

    private void preparationTimedOut(ClassicWardrobeStatus.Attempt attempt) {
        if (!acceptsPreparation(attempt)) {
            cancelPreparation(attempt, false);
        } else if (wardrobeStatus.timeout(attempt)) {
            // Cancel only Home's ticket. First Run or other callers sharing the worker keep theirs.
            clearPreparation(attempt, true);
            refreshWardrobeStatus();
        }
    }

    private ClassicReadiness.Snapshot admittedOriginalAttachment() {
        // Only accepted first-window attachments occupy classic; startup and candidate are trials.
        ClassicAttachment accepted = classic;
        return accepted != null && !accepted.playback.session.closed()
                && accepted.snapshot == ClassicReadiness.current() && accepted.snapshot.wardrobe() != null
                ? accepted.snapshot : null;
    }

    /** True only for the attached, enabled original Home catalog. */
    public boolean hasClassicWardrobe() {
        return canPrepareClassic() && admittedOriginalAttachment() != null;
    }

    ClassicReadiness.Snapshot presentedForegroundRole() {
        // "Show on desktop" pauses Home's view, not a dedicated visit. Offer only the
        // previously admitted current binding, not an unproved preparation or a fixture.
        return originalHomeOwner() ? admittedOriginalAttachment() : null;
    }

    long foregroundOriginEpoch() { return foregroundOriginEpoch; }

    boolean canPrepareHiddenForegroundRole() {
        return resumed && retainsHiddenForegroundOrigin(foregroundOriginEpoch);
    }

    boolean retainsHiddenForegroundOrigin(long epoch) {
        // M128 takes focus and pauses Home, but cannot inherit a retired attachment.
        return epoch == foregroundOriginEpoch && !disposed && isAttachedToWindow()
                && !(BuildConfig.COMPANION_FIXTURE && settings.getBoolean(OMIT, false))
                && classic == null && !showCharacter() && ClassicReadiness.hasOriginalSource();
    }

    /** Service/assistant entry point. Keep the caller's unavailable state when no catalog qualifies. */
    public boolean openClassicWardrobe() {
        if (!hasClassicWardrobe() || wardrobeRequest != null) return false;
        if (wardrobeDialog != null) return true;
        passiveWardrobe = null;
        return showClassicWardrobeChoices(null);
    }

    @Override public Profile currentProfile() {
        ClassicWardrobe.Binding selected = profileBinding();
        return selected == null ? null : new Profile(selected.currentLabel(Row.ASSISTANT),
                selected.voiceProfile().level);
    }

    @Override public String currentLabel(Row row) {
        ClassicWardrobe.Binding selected = profileBinding();
        return selected == null || row == null ? null : selected.currentLabel(row);
    }

    private ClassicWardrobe.Binding profileBinding() {
        // M122 displays saved role data independently of whether M123 displays it on the desktop.
        // Only the admitted Home snapshot can supply that data; a startup or candidate cannot.
        ClassicAttachment accepted = classic;
        if (disposed || !resumed || !isAttachedToWindow()
                || (BuildConfig.COMPANION_FIXTURE && settings.getBoolean(OMIT, false))
                || accepted == null || accepted.playback.session.closed()
                || accepted.snapshot != ClassicReadiness.current()) return null;
        return accepted.snapshot.wardrobe();
    }

    @Override public boolean hasVoiceChoices(Row row) {
        return hasClassicWardrobe() && classic.snapshot.wardrobe().voices(row).size() > 1;
    }

    private boolean showClassicWardrobeChoices(Row row) {
        if (!hasClassicWardrobe() || wardrobeRequest != null) return false;
        ClassicReadiness.Snapshot base = classic.snapshot;
        ClassicWardrobe.Binding binding = base.wardrobe();
        ClassicWardrobe.Choice selected = binding.catalog.option(binding.appearance());
        if (selected == null) return false;
        if (row == Row.LANGUAGE || row == Row.LEVEL || row == Row.SALUTATION) {
            return openVoices(base, binding, row);
        }
        if (row == Row.ASSISTANT) {
            openAssistants(base, binding);
            return true;
        }
        if (row == Row.OUTFIT) {
            openOutfits(base, binding);
            return true;
        }
        List<ClassicWardrobe.Choice> colors = binding.catalog.colors(selected.look);
        if (row == Row.COLOR) return openColors(base, binding, colors);
        String outfit = getContext().getString(R.string.classic_wardrobe_outfit_row, selected.outfit);
        String[] rows = colors.size() > 1
                ? new String[] {outfit, getContext().getString(R.string.classic_wardrobe_color_row, selected.color)}
                : new String[] {outfit};
        showWardrobeDialog(new AlertDialog.Builder(getContext())
                .setTitle(R.string.classic_wardrobe_title)
                .setItems(rows, (shown, index) -> {
                    if (!ownsWardrobeDialog(shown) || !hasClassicWardrobe() || base != classic.snapshot) return;
                    if (index == 0) openOutfits(base, binding);
                    else if (index == 1) openColors(base, binding, colors);
                })
                .setNegativeButton(android.R.string.cancel, null).create());
        return true;
    }

    @Override public boolean offersAppearanceActions(Row row) {
        if (row != Row.COLOR) return true;
        ClassicWardrobe.Binding selected = profileBinding();
        // Preserve the existing preparation entry while no catalog owns the profile.
        // Once known, the donor displays a lone color without offering a reload.
        return selected == null || selected.catalog.colors(selected.appearance()).size() > 1;
    }

    @Override public boolean openAppearance(Row row, Owner origin) {
        if (row == null || origin == null || !origin.current() || !offersAppearanceActions(row)
                || disposed || !resumed
                || !isAttachedToWindow() || !origin.source().hasWindowFocus()
                || wardrobeRequest != null || wardrobeDialog != null) return false;
        if ((row == Row.LANGUAGE || row == Row.LEVEL || row == Row.SALUTATION)
                && !hasVoiceChoices(row)) return false;
        // My Assistant is the foreground Dialog, not the Home Activity window.
        wardrobeOrigin = origin;
        wardrobeOriginPage = workspace.getCurrentPage();
        if (showClassicWardrobeChoices(row)) return true;
        passiveWardrobe = null;
        statusRow = row;
        AlertDialog dialog = new AlertDialog.Builder(getContext())
                .setTitle(row == Row.ASSISTANT ? R.string.classic_role_current : R.string.classic_wardrobe_title)
                .setMessage(R.string.classic_wardrobe_unconfigured)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.classic_wardrobe_retry, null).create();
        wardrobeStatusDialog = dialog;
        showWardrobeDialog(dialog);
        View message = dialog.findViewById(android.R.id.message);
        if (message != null) message.setAccessibilityLiveRegion(ACCESSIBILITY_LIVE_REGION_POLITE);
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(button -> wardrobeStatusAction(dialog, row, button));
        refreshWardrobeStatus();
        return true;
    }

    private boolean ownsWardrobeStatusAction(AlertDialog dialog, View source) {
        // A posted click can arrive after another window covers the still-showing status.
        // Its own button must have focus; Home and My Assistant are deliberately behind it.
        return wardrobeStatusDialog == dialog && ownsWardrobeDialog(dialog)
                && source != null && source == dialog.getButton(AlertDialog.BUTTON_POSITIVE)
                && source.isAttachedToWindow() && source.hasWindowFocus();
    }

    private void wardrobeStatusAction(AlertDialog dialog, Row row, View source) {
        if (!ownsWardrobeStatusAction(dialog, source)) return;
        switch (currentWardrobeStatus()) {
            case READY:
                showClassicWardrobeChoices(row);
                break;
            case HOME_REQUIRED:
                returnToClassicHome(dialog, source);
                break;
            case ERROR:
            case MISSING:
            case UNCHECKED:
                prepareClassic(dialog);
                break;
            default:
                break;
        }
    }

    @Override public void closeAppearance(Owner origin) {
        if (origin == null) return;
        if (passiveWardrobe != null && passiveWardrobe.origin == origin) passiveWardrobe = null;
        if (wardrobeOrigin == origin) {
            wardrobeOrigin = null;
            AlertDialog previous = wardrobeDialog;
            wardrobeDialog = null;
            wardrobeVoiceDraft = null;
            wardrobeStatusDialog = null;
            if (manualPreparation != null) cancelPreparation(manualPreparation, false);
            if (previous != null) previous.dismiss();
        }
        if (wardrobeApplyOrigin == origin) cancelWardrobe();
    }

    private boolean ownsWardrobeDialog(DialogInterface dialog) {
        return !disposed && resumed && isAttachedToWindow()
                && dialog != null && dialog == wardrobeDialog && wardrobeDialog.isShowing()
                && (wardrobeOrigin == null || wardrobeOrigin.current());
    }

    private boolean awaitingRoleHome(ClassicAttachment owner) {
        return owner != null && startup == owner && owner.snapshot == ClassicReadiness.current()
                && owner.snapshot.isPreparedOriginal() && !owner.playback.session.closed();
    }

    private void returnToClassicHome(AlertDialog dialog, View source) {
        ClassicAttachment owner = startup;
        Owner origin = wardrobeOrigin;
        if (!ownsWardrobeStatusAction(dialog, source)
                || !canPrepareClassic() || !awaitingRoleHome(owner) || origin == null
                || workspace.getCurrentPage() != wardrobeOriginPage) return;
        // Only this explicit continuation can leave the covering My Assistant dialog.
        // Suppress focus restoration into that retiring origin, not into a newer dialog.
        wardrobeOrigin = null;
        if (!origin.leaveForApply()) {
            if (wardrobeDialog == dialog && wardrobeOrigin == null && origin.current()) wardrobeOrigin = origin;
            return;
        }
        if (dialog != wardrobeStatusDialog || dialog != wardrobeDialog || !dialog.isShowing()) return;
        dialog.dismiss();
        if ((wardrobeDialog != null && wardrobeDialog != dialog)
                || !canPrepareClassic() || !awaitingRoleHome(owner)) return;
        // Mount and readiness are still decided by the existing held first-frame path.
        showPage(launcher.companionScreenId());
        invalidate();
    }

    private ClassicWardrobeStatus.Status currentWardrobeStatus() {
        return wardrobeStatus.status(canPrepareClassic(), ClassicReadiness.hasOriginalSource(),
                hasClassicWardrobe(), wardrobeRequest != null, awaitingRoleHome(startup));
    }

    private void refreshWardrobeStatus() {
        AlertDialog dialog = wardrobeStatusDialog;
        if (!ownsWardrobeDialog(dialog)) return;
        int message;
        int action = 0;
        boolean choosing = statusRow == Row.ASSISTANT;
        switch (currentWardrobeStatus()) {
            case DISABLED:
                message = choosing ? R.string.classic_role_disabled : R.string.classic_wardrobe_disabled;
                break;
            case PREPARING:
                message = R.string.classic_wardrobe_preparing;
                break;
            case ERROR:
                message = R.string.classic_wardrobe_error;
                action = R.string.classic_wardrobe_retry;
                break;
            case APPLYING:
                message = R.string.classic_wardrobe_applying;
                break;
            case READY:
                message = choosing ? R.string.classic_role_ready : R.string.classic_wardrobe_ready;
                action = choosing ? R.string.classic_role_open : R.string.classic_wardrobe_open;
                break;
            case HOME_REQUIRED:
                message = R.string.classic_wardrobe_home_required;
                action = R.string.classic_wardrobe_return_home;
                break;
            case MISSING:
                message = R.string.classic_wardrobe_missing;
                action = R.string.classic_wardrobe_retry;
                break;
            case UNCHECKED:
                message = R.string.classic_wardrobe_unchecked;
                action = R.string.classic_wardrobe_check;
                break;
            case NO_SOURCE:
            default:
                message = R.string.classic_wardrobe_unconfigured;
                break;
        }
        dialog.setMessage(getContext().getText(message));
        Button positive = dialog.getButton(AlertDialog.BUTTON_POSITIVE);
        positive.setVisibility(action == 0 ? GONE : VISIBLE);
        if (action != 0) positive.setText(action);
    }

    /** Passive identity from one ordinary profile row, never a native dialog or apply request. */
    private static final class PassiveWardrobe {
        final ClassicAttachment attachment;
        final ClassicReadiness.Snapshot snapshot;
        final ClassicWardrobe.Binding binding;
        final Owner origin;
        final View rowView;
        final int page;
        final Row row;
        final ClassicWardrobeEntry.VoiceBookmark voice;
        final ClassicWardrobe.Choice outfit;
        final int scroll;

        PassiveWardrobe(ClassicAttachment attachment, Owner origin, int page, Row row,
                ClassicWardrobeEntry.VoiceBookmark voice, ClassicWardrobe.Choice outfit, int scroll) {
            this.attachment = attachment;
            snapshot = attachment.snapshot;
            binding = snapshot.wardrobe();
            this.origin = origin;
            rowView = origin.source();
            this.page = page;
            this.row = row;
            this.voice = voice;
            this.outfit = outfit;
            this.scroll = scroll;
        }
    }

    private boolean ownsPassiveWardrobe(PassiveWardrobe saved) {
        return saved != null && !disposed && isAttachedToWindow()
                && saved.attachment == classic && admittedOriginalAttachment() == saved.snapshot
                && saved.snapshot.wardrobe() == saved.binding && saved.origin.current()
                && saved.origin.source() == saved.rowView && saved.rowView.isAttachedToWindow()
                && workspace.getCurrentPage() == saved.page;
    }

    private PassiveWardrobe takePassiveWardrobe(Row row, ClassicReadiness.Snapshot base,
            ClassicWardrobe.Binding binding) {
        PassiveWardrobe saved = passiveWardrobe;
        passiveWardrobe = null;
        // A different explicit row or profile visit consumes nothing from the old draft.
        return ownsPassiveWardrobe(saved) && wardrobeOrigin != null && wardrobeOrigin.current()
                && wardrobeOrigin.source() == saved.rowView && wardrobeOriginPage == saved.page
                && saved.row == row && saved.snapshot == base && saved.binding == binding ? saved : null;
    }

    private PassiveWardrobe capturePassiveWardrobe() {
        AlertDialog dialog = wardrobeDialog;
        if (dialog == null) return ownsPassiveWardrobe(passiveWardrobe) ? passiveWardrobe : null;
        // The P9 profile uses its already admitted attachment, not a live GL frame
        // on the separate role page. Snapshot only a still-owned, unconfirmed child.
        if (!hasClassicWardrobe() || wardrobeOrigin == null || !ownsWardrobeDialog(dialog)
                || dialog == wardrobeStatusDialog || wardrobeRequest != null || wardrobeOwner != null
                || wardrobeApplyOrigin != null || candidate != null
                || workspace.getCurrentPage() != wardrobeOriginPage) return null;
        ClassicWardrobe.Binding binding = classic.snapshot.wardrobe();
        if (dialog instanceof ClassicRoleChooser.Preparation) {
            ClassicRoleChooser.Preparation roster = (ClassicRoleChooser.Preparation) dialog;
            if (!roster.preparing()) {
                return new PassiveWardrobe(classic, wardrobeOrigin, wardrobeOriginPage, Row.ASSISTANT,
                        null, null, roster.scrollForReturn());
            }
        } else if (dialog instanceof ClassicOutfitChooser.Preparation) {
            ClassicWardrobe.Choice checked = ((ClassicOutfitChooser.Preparation) dialog).passiveChoice(binding);
            if (checked != null) {
                return new PassiveWardrobe(classic, wardrobeOrigin, wardrobeOriginPage, Row.OUTFIT,
                        null, checked, -1);
            }
        } else if (wardrobeVoiceDraft != null) {
            ClassicWardrobeEntry.VoiceBookmark checked = wardrobeVoiceDraft.bookmark(dialog);
            if (checked != null) {
                return new PassiveWardrobe(classic, wardrobeOrigin, wardrobeOriginPage, checked.row(),
                        checked, null, -1);
            }
        }
        return null;
    }

    private boolean openVoices(ClassicReadiness.Snapshot base, ClassicWardrobe.Binding binding, Row row) {
        PassiveWardrobe saved = takePassiveWardrobe(row, base, binding);
        ClassicVoiceChooser.Draft draft = new ClassicVoiceChooser.Draft();
        boolean opened = ClassicVoiceChooser.open(getContext(), binding, row, this::showWardrobeDialog,
                shown -> ownsWardrobeDialog(shown) && hasClassicWardrobe()
                        && base == classic.snapshot && base.wardrobe() == binding
                        && wardrobeOrigin != null && workspace.getCurrentPage() == wardrobeOriginPage,
                (shown, voice) -> startSelection(base, null, null, voice),
                saved == null ? null : saved.voice, draft);
        wardrobeVoiceDraft = opened ? draft : null;
        return opened;
    }

    private void openAssistants(ClassicReadiness.Snapshot base, ClassicWardrobe.Binding binding) {
        Owner origin = wardrobeOrigin;
        PassiveWardrobe saved = takePassiveWardrobe(Row.ASSISTANT, base, binding);
        int scroll = saved != null ? saved.scroll : origin == null ? 0 : origin.roleChooserScroll();
        showWardrobeDialog(ClassicRoleChooser.showPreparation(getContext(), binding, scroll, (shown, target) -> {
            if (!ownsWardrobeDialog(shown) || !hasClassicWardrobe() || base != classic.snapshot
                    || origin == null || wardrobeOrigin != origin || workspace.getCurrentPage() != wardrobeOriginPage
                    || !binding.canSwitch(target)) return false;
            return startSelection(base, null, target, null, shown, false);
        }));
    }

    private void openOutfits(ClassicReadiness.Snapshot base, ClassicWardrobe.Binding binding) {
        PassiveWardrobe saved = takePassiveWardrobe(Row.OUTFIT, base, binding);
        ClassicWardrobe.OutfitPick pick = new ClassicWardrobe.OutfitPick(binding);
        if (saved != null) pick.restoreChecked(saved.outfit);
        java.util.function.Predicate<DialogInterface> owns = shown -> ownsWardrobeDialog(shown)
                && hasClassicWardrobe() && base == classic.snapshot && wardrobeRequest == null
                && classic.snapshot.wardrobe() == binding
                && (wardrobeOrigin == null || workspace.getCurrentPage() == wardrobeOriginPage);
        showWardrobeDialog(ClassicOutfitChooser.createOwned(getContext(), pick, owns, shown -> {
            if (!owns.test(shown)) return false;
            ClassicWardrobe.Choice choice = pick.pending(binding);
            // Saving the unchanged outfit exits without starting or writing a trial.
            return choice == null || selectClassic(base, choice);
        }));
    }

    private boolean openColors(ClassicReadiness.Snapshot base, ClassicWardrobe.Binding binding,
            List<ClassicWardrobe.Choice> colors) {
        passiveWardrobe = null;
        if (colors.size() <= 1) return false;
        List<ClassicWardrobeColorSheet.Row<ClassicWardrobe.Choice>> rows = new ArrayList<>();
        int checked = -1;
        for (ClassicWardrobe.Choice color : colors) {
            if (color.look.equals(binding.appearance())) checked = rows.size();
            rows.add(new ClassicWardrobeColorSheet.Row<>(color, color.color, color.swatchArgb));
        }
        // A row click requests the existing trial; only the eligible first frame can commit it.
        showWardrobeDialog(ClassicWardrobeColorSheet.create(getContext(), rows, checked,
                (shown, choice) -> {
                    return ownsWardrobeDialog(shown) && hasClassicWardrobe()
                            && base == classic.snapshot && base.wardrobe() == binding
                            && (wardrobeOrigin == null || workspace.getCurrentPage() == wardrobeOriginPage)
                            && startSelection(base, choice, null, null, null, true);
                }));
        return true;
    }

    private void showWardrobeDialog(AlertDialog dialog) {
        AlertDialog previous = wardrobeDialog;
        long revision = ++wardrobeDialogRevision;
        wardrobeDialog = dialog;
        wardrobeVoiceDraft = null;
        if (wardrobeStatusDialog != dialog) wardrobeStatusDialog = null;
        if (previous != null) previous.dismiss();
        dialog.setOnDismissListener(shown -> {
            if (wardrobeDialog != dialog) return;
            wardrobeDialog = null;
            wardrobeVoiceDraft = null;
            if (wardrobeStatusDialog == dialog) {
                wardrobeStatusDialog = null;
                if (manualPreparation != null) cancelPreparation(manualPreparation, false);
            }
            Owner origin = wardrobeOrigin;
            int page = wardrobeOriginPage;
            wardrobeOrigin = null;
            boolean cancelledSwitch = dialog instanceof ClassicRoleChooser.Preparation
                    && ((ClassicRoleChooser.Preparation) dialog).preparing()
                    && wardrobeRequest != null && origin != null && origin == wardrobeApplyOrigin;
            if (cancelledSwitch) cancelWardrobe();
            VoiceHandoff voice = voiceHandoff;
            if (voice != null && voice.picker == dialog) voice.continueIfFocused();
            if (origin != null && origin != wardrobeApplyOrigin) origin.source().post(() -> {
                if (wardrobeDialogRevision == revision && wardrobeDialog == null && !disposed
                        && resumed && workspace.getCurrentPage() == page && origin.current()
                        && origin.source().isShown()) {
                    origin.source().requestFocus();
                }
            });
        });
        dialog.show();
    }

    /** M122's ordinary voice picker dismisses on OK; a local held-frame handoff still needs its parent. */
    private final class VoiceHandoff implements ViewTreeObserver.OnWindowFocusChangeListener {
        private final Object ticket;
        private final ClassicReadiness.Snapshot base;
        private final Owner origin;
        final AlertDialog picker;
        private final int page;
        private final View source;
        private ViewTreeObserver observer;
        private Runnable prepared;

        VoiceHandoff(Object ticket, ClassicReadiness.Snapshot base, Owner origin, AlertDialog picker) {
            this.ticket = ticket;
            this.base = base;
            this.origin = origin;
            this.picker = picker;
            page = wardrobeOriginPage;
            source = origin.source();
        }

        private boolean current() {
            return wardrobeOwner == ticket && wardrobeApplyOrigin == origin && origin.current()
                    && source.isAttachedToWindow() && source.isShown() && workspace.getCurrentPage() == page
                    && hasClassicWardrobe() && classic.snapshot == base
                    && (wardrobeDialog == null || wardrobeDialog == picker);
        }

        boolean canLeave() {
            return current() && !picker.isShowing() && source.hasWindowFocus();
        }

        boolean canReport() {
            if (canLeave()) return true;
            if (!current() || !ownsWardrobeDialog(picker)) return false;
            Button ok = picker.getButton(AlertDialog.BUTTON_POSITIVE);
            return ok != null && ok.isAttachedToWindow() && ok.isShown() && ok.hasWindowFocus();
        }

        void whenFocused(Runnable action) {
            if (prepared != null) return;
            if (!current()) {
                cancelWardrobe();
            } else if (canLeave()) {
                action.run();
            } else {
                // Readiness' existing timeout owns this detached-renderer interval.
                observer = source.getViewTreeObserver();
                if (!observer.isAlive()) {
                    cancelWardrobe();
                    return;
                }
                prepared = action;
                observer.addOnWindowFocusChangeListener(this);
            }
        }

        @Override public void onWindowFocusChanged(boolean focused) {
            if (focused) continueIfFocused();
        }

        void continueIfFocused() {
            if (prepared == null || !canLeave()) return;
            Runnable action = prepared;
            clear();
            action.run();
        }

        void clear() {
            ViewTreeObserver previous = observer;
            observer = null;
            prepared = null;
            if (previous != null && previous.isAlive()) previous.removeOnWindowFocusChangeListener(this);
        }
    }

    private void clearVoiceHandoff() {
        VoiceHandoff previous = voiceHandoff;
        voiceHandoff = null;
        if (previous != null) previous.clear();
    }

    private boolean selectClassic(ClassicReadiness.Snapshot base, ClassicWardrobe.Choice option) {
        return startSelection(base, option, null, null);
    }

    private boolean startSelection(ClassicReadiness.Snapshot base, ClassicWardrobe.Choice option,
            ClassicWardrobe.Role target, ClassicWardrobe.Voice voice) {
        return startSelection(base, option, target, voice, null, false);
    }

    private boolean startSelection(ClassicReadiness.Snapshot base, ClassicWardrobe.Choice option,
            ClassicWardrobe.Role target, ClassicWardrobe.Voice voice, ClassicRoleChooser.Preparation waiting,
            boolean returnColor) {
        if (!hasClassicWardrobe() || base != classic.snapshot || wardrobeRequest != null) return false;
        Owner origin = wardrobeOrigin;
        AlertDialog picker = wardrobeDialog;
        if (voice != null && (origin == null || !ownsWardrobeDialog(picker))) return false;
        classic.playback.cancelHomeOutfitReturn();
        Object owner = new Object();
        wardrobeOwner = owner;
        wardrobeApplyOrigin = origin;
        VoiceHandoff voiceVisit = voice == null ? null : new VoiceHandoff(owner, base, origin, picker);
        voiceHandoff = voiceVisit;
        boolean[] handedOff = {false};
        // Before departure, feedback belongs to the exact chooser/profile, not to Home.
        BooleanSupplier reportsFailure = () -> {
            if (wardrobeOwner != owner) return false;
            if (handedOff[0]) return voiceVisit == null || (candidate != null && ownsCommittedHome(base));
            return voiceVisit != null ? voiceVisit.canReport()
                    : waiting == null || (origin != null && origin == wardrobeOrigin
                    && workspace.getCurrentPage() == wardrobeOriginPage
                    && hasClassicWardrobe() && classic.snapshot == base
                    && ownsWardrobeDialog(waiting) && waiting.canLeaveForApply());
        };
        Runnable showFailure = () -> {
            // Release can reenter the UI; do not publish a retired voice's cue over a successor.
            if (voiceVisit == null || !handedOff[0]
                    || (wardrobeOwner == null && ownsCommittedHome(base))) wardrobeFailed();
        };
        java.util.function.Consumer<ClassicReadiness.Trial> install = trial -> {
            if (wardrobeOwner != owner) return;
            if (voiceVisit != null) {
                if (!voiceVisit.canLeave()) {
                    cancelWardrobe();
                    return;
                }
                if (trial.expired()) return; // The armed timeout still retires this exact request.
            }
            try {
                ClassicAttachment staged = attachClassic(trial.prepared(), null, trial);
                if (wardrobeOwner != owner) {
                    staged.release();
                    return;
                }
                if (voiceVisit != null && trial.expired()) {
                    staged.release();
                    return;
                }
                if ((waiting != null && (!ownsWardrobeDialog(waiting) || !waiting.canLeaveForApply()))
                        || (voiceVisit != null && !voiceVisit.canLeave())) {
                    staged.release();
                    cancelWardrobe();
                    return;
                }
                staged.voiceReplacement = voiceVisit != null;
                staged.outfitProfileSelection = option != null && !returnColor && origin != null;
                staged.colorProfileSelection = option != null && returnColor && origin != null;
                if (target != null && waiting != null && origin != null) {
                    staged.roleRosterScroll = waiting.scrollForReturn();
                }
                candidate = staged;
                // A native modal above Home prevents the candidate's first-frame admission.
                // Only an admitted staged result can close its exact My Assistant parent.
                clearVoiceHandoff();
                wardrobeApplyOrigin = null;
                boolean left = origin == null || origin.leaveForApply();
                if (wardrobeOwner != owner) return;
                if (!left || !hasClassicWardrobe() || classic.snapshot != base) {
                    cancelWardrobe();
                    return;
                }
                wardrobeProfileReturn = returnColor || voiceVisit != null || staged.outfitProfileSelection
                        || staged.roleRosterScroll >= 0 ? origin : null;
                handedOff[0] = true;
                showPage(launcher.companionScreenId());
                invalidate();
            } catch (RuntimeException | LinkageError unavailable) {
                if (wardrobeOwner != owner) return;
                boolean report = reportsFailure.getAsBoolean();
                rolePreparationFailed(waiting);
                if (report) showFailure.run();
            }
        };
        java.util.function.Consumer<ClassicReadiness.Trial> accept = trial -> {
            if (wardrobeOwner != owner) return;
            if ((origin != null && (!origin.current() || workspace.getCurrentPage() != wardrobeOriginPage))
                    || !hasClassicWardrobe() || classic.snapshot != base
                    || (waiting != null && (!ownsWardrobeDialog(waiting) || !waiting.canLeaveForApply()))) {
                cancelWardrobe();
                return;
            }
            if (trial == null) {
                boolean report = reportsFailure.getAsBoolean();
                rolePreparationFailed(waiting);
                if (report) showFailure.run();
            } else if (voiceVisit == null) {
                install.accept(trial);
            } else {
                voiceVisit.whenFocused(() -> install.accept(trial));
            }
        };
        Runnable abort = () -> {
            if (wardrobeOwner != owner) return;
            if (handedOff[0] && candidate != null
                    && (candidate.outfitProfileSelection || candidate.voiceReplacement
                            || candidate.colorProfileSelection || candidate.roleRosterScroll >= 0)) {
                failAttachment(candidate, candidate.trial.abortedForDeadline());
                return;
            }
            boolean report = reportsFailure.getAsBoolean();
            rolePreparationFailed(waiting);
            invalidate();
            if (report) showFailure.run();
        };
        ClassicReadiness.Request began;
        if (voice != null) began = ClassicReadiness.switchVoice(base, voice, accept, abort);
        else if (target != null) began = ClassicReadiness.switchRole(base, target, accept, abort);
        else began = ClassicReadiness.selectFromColorSheet(base, option, accept, abort);
        // A rejected deadline scheduler may abort inline before it returns this ticket.
        if (wardrobeOwner == owner) wardrobeRequest = began;
        else began.cancel();
        return true;
    }

    private void rolePreparationFailed(ClassicRoleChooser.Preparation waiting) {
        if (waiting == null || candidate != null || !ownsWardrobeDialog(waiting)
                || !waiting.preparing() || wardrobeOrigin != wardrobeApplyOrigin) {
            cancelWardrobe();
            return;
        }
        // No trial has become the Home candidate. Retry in the same chooser without carrying
        // the old ticket or its callbacks into a second press.
        wardrobeOwner = null;
        wardrobeApplyOrigin = null;
        ClassicReadiness.Request previous = wardrobeRequest;
        wardrobeRequest = null;
        if (previous != null) previous.cancel();
        waiting.retry();
    }

    private ClassicAttachment attachClassic(ClassicReadiness.Prepared prepared,
            ClassicReadiness.Snapshot snapshot, ClassicReadiness.Trial trial) {
        ClassicAttachment owner = new ClassicAttachment(snapshot, trial);
        ClassicHomePlayback.PreparedSurface surface = prepared.create(getContext(),
                ClassicWindowFailure.defer(this::post, () -> owns(owner), () -> failAttachment(owner)));
        if (surface == null) throw new IllegalArgumentException("Classic surface unavailable");
        boolean consumed = false;
        try {
            if (surface.view() == null || surface.view() == this || surface.view().getParent() != null) {
                throw new IllegalArgumentException("Classic surface already owned");
            }
            ClassicAppearance expected = prepared.appearance();
            if (expected != null && (surface.pack() == null
                    || !expected.equals(surface.pack().variant.appearance)
                    || !surface.pack().profile.equals(prepared.voiceProfile()))) {
                throw new IllegalArgumentException("Classic surface pack does not match selection");
            }
            owner.playback = ClassicHomePlayback.create(this, surface, prepared.schedule(), prepared.l3Activities(),
                    live -> presented(owner, live), () -> post(() -> failAttachment(owner)));
            consumed = true;
            if (touchRegistration != null) {
                surface.setWorkspaceWindowListener(window -> updateInput(owner, window));
            }
            View view = owner.view();
            view.setVisibility(INVISIBLE);
            // Both initial admission and a wardrobe replacement use one non-blank test swap
            // while the previous view remains in place. This is not a TextureView latch receipt.
            owner.playback.holdPresentation();
            view.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
            addView(view, LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT);
            return owner;
        } catch (RuntimeException | LinkageError failure) {
            if (consumed) owner.release();
            else surface.release();
            throw failure;
        }
    }

    private boolean owns(ClassicAttachment owner) {
        return owner == classic || owner == candidate || owner == startup;
    }

    private void resumeStartup() {
        ClassicAttachment pending = startup;
        if (pending == null || !canPresentCharacter()) return;
        if (pending.snapshot != ClassicReadiness.current()) {
            cancelStartup();
            return;
        }
        if (pending.resumed) return;
        pending.startupBy = SystemClock.elapsedRealtime() + ClassicWardrobeStatus.PREPARATION_TIMEOUT_MS;
        pending.startupTimeout = new Runnable() {
            @Override public void run() {
                if (startup != pending || pending.startupTimeout != this) return;
                if (pending.snapshot != ClassicReadiness.current()) cancelStartup();
                else if (!canPresentCharacter()) suspendStartup();
                else failAttachment(pending);
            }
        };
        if (!postDelayed(pending.startupTimeout, ClassicWardrobeStatus.PREPARATION_TIMEOUT_MS)) {
            failAttachment(pending);
            return;
        }
        pending.resume();
    }

    private void suspendStartup() {
        ClassicAttachment pending = startup;
        if (pending == null || (!pending.resumed && pending.startupTimeout == null)) return;
        if (pending.startupTimeout != null) removeCallbacks(pending.startupTimeout);
        pending.startupTimeout = null;
        pending.pause(true);
    }

    private void cancelStartup() {
        ClassicAttachment pending = startup;
        if (pending == null) return;
        startup = null; // Revoke ownership before either session or native callbacks can run.
        if (pending.startupTimeout != null) removeCallbacks(pending.startupTimeout);
        pending.startupTimeout = null;
        pending.release();
    }

    private void presentStartup(ClassicAttachment owner, BooleanSupplier live) {
        if (owner.snapshot != ClassicReadiness.current()) {
            cancelStartup();
            return;
        }
        if (owner.startupTimeout == null || !live.getAsBoolean()) return;
        if (!canPresentCharacter()) {
            // The held window publishes only once. A modal can clear before the next predraw,
            // so revoke this exact window now to allow a fresh receipt, rather than wait it out.
            suspendStartup();
            return;
        }
        if (SystemClock.elapsedRealtime() >= owner.startupBy) {
            failAttachment(owner);
            return;
        }
        removeCallbacks(owner.startupTimeout);
        owner.startupTimeout = null;
        startup = null;
        classic = owner; // Retain exact failure/release ownership before exposing it to View work.
        owner.playback.acceptPresentation(live);
        stopFixture();
        if (classic != owner || !owner.resumed || owner.playback.session.closed()) return;
        active = true;
        voiceControls.refresh();
        owner.view().setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_AUTO);
        refreshWardrobeStatus();
        invalidate();
    }

    private void presented(ClassicAttachment owner, BooleanSupplier live) {
        if (startup == owner) {
            presentStartup(owner, live);
            return;
        }
        if (candidate != owner) return;
        if (!canPresentCharacter() || owner.trial.base != ClassicReadiness.current()) {
            // This window is no longer eligible for selection; the old attachment still owns Home.
            cancelWardrobe();
            invalidate();
            return;
        }
        ClassicReadiness.Snapshot accepted = ClassicReadiness.commit(owner.trial, live);
        if (accepted == null) {
            // A stale, rejected or failed durable write must not move the visible selection.
            failAttachment(owner, owner.trial.failedToCommit());
            return;
        }
        ClassicAttachment previous = classic;
        Owner profileReturn = wardrobeProfileReturn;
        wardrobeProfileReturn = null;
        candidate = null;
        wardrobeRequest = null;
        wardrobeOwner = null;
        owner.trial = null;
        owner.snapshot = accepted;
        classic = owner;
        active = true;
        voiceControls.refresh();
        owner.playback.acceptPresentation(live);
        if (previous != null) {
            previous.release();
            if (classic == owner && canDispatchClassic(owner.view())) {
                if (owner.outfitProfileSelection && profileReturn != null) {
                    owner.playback.outfitApplied(previous.snapshot, accepted, live,
                            shown -> post(() -> returnToHomeProfile(owner, profileReturn, accepted, shown, null, null)));
                } else {
                    owner.playback.outfitApplied(previous.snapshot, accepted, live);
                }
            }
        }
        owner.view().setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_AUTO);
        boolean switched = previous != null && previous.snapshot.wardrobe().active != accepted.wardrobe().active;
        boolean changedVoice = previous != null
                && !previous.snapshot.wardrobe().voiceProfile().equals(accepted.wardrobe().voiceProfile());
        announceForAccessibility(getContext().getString(switched ? R.string.classic_role_changed
                : changedVoice ? R.string.classic_voice_changed : R.string.classic_wardrobe_applied));
        if (profileReturn != null && !owner.outfitProfileSelection && (owner.roleRosterScroll < 0 || switched)) {
            post(() -> returnToHomeProfile(owner, profileReturn, accepted, live, null, null));
        }
        invalidate();
    }

    private void returnToHomeProfile(ClassicAttachment owner, Owner origin, ClassicReadiness.Snapshot accepted,
            BooleanSupplier live, ClassicReadiness.Trial rejected, Runnable failedReturn) {
        if (classic != owner || owner.snapshot != accepted || !owner.resumed || wardrobeOwner != null
                || wardrobeDialog != null || !canDispatchClassic(owner.view()) || !live.getAsBoolean()
                || (rejected != null && !rejected.isLatestSelection())) return;
        View source = origin.homeProfileReturnSource();
        int index = workspace.getPageIndexForScreenId(HomePages.SERVICE);
        CellLayout service = workspace.getScreenWithId(HomePages.SERVICE);
        if (index < 0 || service == null || service.getParent() != workspace) return;
        ViewParent parent = source == null ? null : source.getParent();
        while (parent instanceof View && parent != service) parent = parent.getParent();
        if (parent != service) return;

        // The original only dismisses the child prompt. Once Home has resolved
        // its held-frame trip, restore the same Services page before reopening M122.
        workspace.setCurrentPage(index);
        if (workspace.getCurrentPage() == index && workspace.getNextPage() == index
                && workspace.getScreenWithId(HomePages.SERVICE) == service
                && ownsHomePresentation() && classic == owner && owner.snapshot == accepted
                && accepted == ClassicReadiness.current() && wardrobeOwner == null && wardrobeDialog == null
                && origin.homeProfileReturnSource() == source
                && (rejected == null || rejected.isLatestSelection())) {
            if (rejected != null) {
                if (failedReturn != null) failedReturn.run();
            } else if (owner.roleRosterScroll >= 0) origin.homeRoleApplied(owner.roleRosterScroll);
            else if (owner.outfitProfileSelection) origin.homeQuietOutfitApplied();
            else if (owner.voiceReplacement) origin.homeVoiceApplied();
            else origin.colorApplied(null);
        }
    }

    private boolean ownsCommittedHome(ClassicReadiness.Snapshot base) {
        return base != null && hasClassicWardrobe() && classic.snapshot == base && canPresentCharacter();
    }

    private void failAttachment(ClassicAttachment owner) { failAttachment(owner, true); }

    private void failAttachment(ClassicAttachment owner, boolean genuineSelectionFailure) {
        if (disposed || !owns(owner)) return;
        if (owner == startup) {
            cancelStartup();
            if (owner.snapshot == ClassicReadiness.current()) {
                ClassicReadiness.failed(owner.snapshot);
                wardrobeStatus.markError();
            }
            refreshWardrobeStatus();
            invalidate();
        } else if (owner == candidate) {
            ClassicReadiness.Trial trial = owner.trial;
            ClassicReadiness.Snapshot base = trial == null ? null : trial.base;
            boolean failedVoice = owner.voiceReplacement;
            boolean failedColor = owner.colorProfileSelection;
            int failedRosterScroll = owner.roleRosterScroll;
            boolean scopedFailure = failedVoice || failedColor || failedRosterScroll >= 0;
            // A rejected held-frame lease is not a genuine selection failure.
            boolean reportScoped = scopedFailure && genuineSelectionFailure && trial != null
                    && trial.canRecoverFailure() && ownsCommittedHome(base);
            Owner failedProfile = (owner.outfitProfileSelection || scopedFailure) && genuineSelectionFailure
                    && trial != null && trial.canRecoverFailure() && ownsCommittedHome(base)
                    ? wardrobeProfileReturn : null;
            ClassicAttachment previous = classic;
            cancelWardrobe();
            invalidate();
            // The failed renderer cannot certify return. Reuse the existing
            // one-shot Home profile proof on the exact old committed owner,
            // capturing only the failed route and its passive roster offset.
            if (failedProfile != null && classic == previous && wardrobeOwner == null
                    && trial.isLatestSelection() && ownsCommittedHome(base)) {
                Runnable failedReturn = failedVoice ? failedProfile::homeVoiceApplyFailed
                        : failedColor ? failedProfile::homeColorApplyFailed
                        : failedRosterScroll >= 0 ? () -> failedProfile.homeRoleApplyFailed(failedRosterScroll)
                        : failedProfile::homeOutfitApplyFailed;
                previous.playback.awaitHomeOutfitFrame(shown ->
                        post(() -> returnToHomeProfile(previous, failedProfile, base, shown, trial, failedReturn)));
                if (owner.outfitProfileSelection) wardrobeFailed();
            }
            if (!owner.outfitProfileSelection && (!scopedFailure || (reportScoped && wardrobeOwner == null
                    && trial.isLatestSelection() && ownsCommittedHome(base)))) {
                wardrobeFailed();
            }
        } else {
            cancelWardrobe();
            if (owner.snapshot == ClassicReadiness.current()) {
                ClassicReadiness.failed(owner.snapshot);
                wardrobeStatus.markError();
            }
            detachClassic();
            invalidate();
        }
    }

    private void wardrobeFailed() {
        Toast.makeText(getContext(), R.string.classic_wardrobe_failed, Toast.LENGTH_SHORT).show();
    }

    private void cancelWardrobe() {
        passiveWardrobe = null;
        wardrobeVoiceDraft = null;
        wardrobeOwner = null;
        wardrobeApplyOrigin = null;
        wardrobeProfileReturn = null;
        clearVoiceHandoff();
        if (wardrobeRequest != null) wardrobeRequest.cancel();
        wardrobeRequest = null;
        if (wardrobeDialog != null) wardrobeDialog.dismiss();
        ClassicAttachment stale = candidate;
        candidate = null;
        if (stale != null) stale.release();
    }

    private void cancelPreparation() { cancelPreparation(wardrobeStatus.pending(), true); }

    private void cancelPreparation(ClassicWardrobeStatus.Attempt attempt, boolean retryOnResume) {
        if (wardrobeStatus.cancel(attempt, retryOnResume)) clearPreparation(attempt, true);
    }

    private void clearPreparation(ClassicWardrobeStatus.Attempt attempt, boolean cancel) {
        if (preparationDeadline != null) removeCallbacks(preparationDeadline);
        preparationDeadline = null;
        ClassicReadiness.Request pending = preparation;
        preparation = null;
        if (manualPreparation == attempt) manualPreparation = null;
        if (cancel && pending != null) pending.cancel();
    }

    private void detachClassic() {
        passiveWardrobe = null;
        if (classic == null) return;
        ClassicAttachment previous = classic;
        classic = null;
        active = false;
        previous.release();
        voiceControls.refresh();
    }

    /** Launcher installs the native blank-cell observer; null removes it for this Home only. */
    public interface TouchRegistration {
        boolean set(HomeCompanion home, WorkspaceInput input);
    }

    /** A callback is valid only for its exact original, selection and published GL window. */
    public final class WorkspaceInput {
        private final ClassicAttachment owner;
        private final ClassicReadiness.Snapshot selection;
        private final BooleanSupplier window;
        private final View preview;

        private WorkspaceInput(ClassicAttachment owner, BooleanSupplier window) {
            this.owner = owner;
            selection = owner.snapshot;
            this.window = window;
            preview = null;
        }

        private WorkspaceInput(View preview) {
            owner = null;
            selection = null;
            window = null;
            this.preview = preview;
        }

        private boolean current() {
            return workspaceInput == this && owner.snapshot == selection && window.getAsBoolean()
                    && acceptsInput(owner);
        }

        public boolean permitsPlacement() {
            return preview == null && current() && owner.playback.permitsWorkspacePlacement();
        }

        public boolean beginPlacement(MotionEvent local) {
            return local != null && permitsPlacement() && owner.playback.beginWorkspacePlacement(local);
        }

        public void observe(MotionEvent local) {
            if (preview != null) {
                if (geometryInput != this) return;
                if (local != null && acceptsGeometryInput(preview)) {
                    ((GeometryPreview) preview).observe(local);
                } else {
                    revokeGeometryInput();
                }
                return;
            }
            if (workspaceInput != this) return;
            if (local != null && current()) owner.playback.observeWorkspaceTouch(local);
            else revokeInput(owner);
        }

        public void cancel() {
            if (preview != null) {
                if (geometryInput == this) ((GeometryPreview) preview).cancel();
                return;
            }
            if (workspaceInput == this) owner.playback.cancelWorkspaceTouch();
        }
    }

    private boolean acceptsInput(ClassicAttachment owner) {
        return owner == classic && owner.resumed && owner.trial == null
                && owner.snapshot.isPreparedOriginal() && owner.playback.canTrackPose();
    }

    private void revokeInput(ClassicAttachment owner) {
        if (workspaceInput == null || workspaceInput.owner != owner) return;
        workspaceInput = null;
        // This switch synchronously cancels a stroke or a pending tap, even after native UP.
        owner.playback.setWorkspaceTouchObserved(false);
        touchRegistration.set(this, null);
    }

    private void updateInput(ClassicAttachment owner, BooleanSupplier window) {
        if (window == null || !window.getAsBoolean()) {
            // Surface.pause() sends one null on the same stack. A separate null, even
            // with unchanged view dimensions, means the actual backing frame retired.
            if (window != null || !owner.consumeSwipePauseLoss()) {
                boolean hadSwipeFrame = owner.holdingSwipeFrame;
                owner.clearSwipeFrame();
                if (hadSwipeFrame) owner.pause(true);
            }
            revokeInput(owner);
            return;
        }
        // The current published renderer window, not the held startup swap or isShown()
        // alone, is the receipt for a frame we may leave on screen during a swipe.
        if (owner == classic && owner.resumed && owner.snapshot.isPreparedOriginal()
                && canDispatchClassic(owner.view())) {
            owner.frameWindow = window;
            owner.frameWidth = owner.view().getWidth();
            owner.frameHeight = owner.view().getHeight();
        }
        if (!acceptsInput(owner)) {
            revokeInput(owner);
            return;
        }
        WorkspaceInput previous = workspaceInput;
        if (previous != null) {
            if (previous.owner == owner && previous.window == window && previous.current()) return;
            revokeInput(previous.owner);
        }
        WorkspaceInput input = new WorkspaceInput(owner, window);
        if (touchRegistration.set(this, input)) {
            workspaceInput = input;
            owner.playback.setWorkspaceTouchObserved(true);
        }
    }

    boolean canReact() { return touchCharacter() && canPresentFixture(); }

    boolean canUseClassicTouch(View view) {
        return touchCharacter() && canDispatchClassic(view);
    }

    boolean canPresentFixture() {
        return !geometryPresent() && classic == null && bound != null && figure != null && canPresentCharacter()
                && !desktopHidesFigure();
    }

    private boolean desktopHidesFigure() {
        return com.android.launcher3.DesktopStore.hideBird(launcher);
    }

    boolean canDispatchClassic(View view) {
        return active && classic != null && classic.view() == view && candidate == null
                && classic.slide == null && !classic.playback.session.closed() && canPresentCharacter()
                && classic.snapshot == ClassicReadiness.current();
    }

    private boolean canPresentCharacter() { return showCharacter() && canPresent(); }

    private boolean canPresent() {
        return ownsHomePresentation() && workspace.isCompanionPageSettled();
    }

    private boolean ownsHomePresentation() {
        return !disposed && resumed && isAttachedToWindow()
                && hasWindowFocus() && getWindowVisibility() == VISIBLE && isShown()
                && !launcher.isWorkspaceLocked()
                && !launcher.getDragController().isDragging()
                && !launcher.getAccessibilityDelegate().isInAccessibleDrag()
                && AbstractFloatingView.getTopOpenView(launcher) == null;
    }

    /** Called after an accepted native app-start request for the Launcher process's profile. */
    public void onLauncherAppStarted(String packageName) {
        ClassicAttachment owner = classic;
        try {
            if (owner != null && canDispatchClassic(owner.view())) owner.playback.appLaunched(packageName);
        } catch (RuntimeException | LinkageError unavailable) {
            // Optional feedback must not change an already accepted launch request.
        }
    }

    public boolean openCheckIn() {
        if (!resumed || disposed || !panel.idle()) return false;
        panel.openCheckIn();
        return true;
    }

    public void setResumed(boolean value) {
        PassiveWardrobe saved = value ? passiveWardrobe : capturePassiveWardrobe();
        resumed = value;
        panel.setCheckInResumed(value);
        if (value && geometryPreview != null && desktopHidesFigure()) stopGeometryPreview();
        if (!value) {
            wardrobeDialogRevision++;
            AlertDialog retiredDialog = wardrobeDialog;
            // Retire the exact child synchronously. Its delayed OnDismiss may
            // not erase a newly reopened child or its separate checked draft.
            wardrobeDialog = null;
            wardrobeStatusDialog = null;
            wardrobeOrigin = null;
            cancelStartup();
            cancelPreparation();
            cancelWardrobe();
            if (retiredDialog != null) retiredDialog.dismiss();
            stop();
            if (ownsPassiveWardrobe(saved)) passiveWardrobe = saved;
        } else {
            if (!ownsPassiveWardrobe(saved)) passiveWardrobe = null;
            prepareClassic();
            invalidate();
        }
    }

    interface GeometryPreview {
        boolean framePresented();
        void observe(MotionEvent local);
        void cancel();
    }

    private boolean geometryPresent() {
        return geometryPreview != null && ((GeometryPreview) geometryPreview).framePresented();
    }

    private boolean acceptsGeometryInput(View view) {
        return view != null && view == geometryPreview && geometryPresent()
                && classic == null && workspaceInput == null && touchCharacter()
                && canPresentCharacter() && !desktopHidesFigure();
    }

    private void revokeGeometryInput() {
        WorkspaceInput previous = geometryInput;
        if (previous == null) return;
        geometryInput = null;
        ((GeometryPreview) previous.preview).cancel();
        touchRegistration.set(this, null);
    }

    private void updateGeometryInput() {
        if (!acceptsGeometryInput(geometryPreview)) {
            revokeGeometryInput();
        } else if (geometryInput == null && touchRegistration != null) {
            WorkspaceInput input = new WorkspaceInput(geometryPreview);
            if (touchRegistration.set(this, input)) geometryInput = input;
        }
    }

    private void stopGeometryPreview() {
        revokeGeometryInput();
        if (geometryPreview == null) return;
        View previous = geometryPreview;
        geometryPreview = null;
        removeView(previous);
    }

    private void updateGeometryPreview() {
        if (!BuildConfig.DEBUG || geometryUnavailable) return;
        if (ClassicReadiness.hasOriginalSource() || !canPrepareClassic() || !canPresentCharacter()
                || desktopHidesFigure()) {
            stopGeometryPreview();
            return;
        }
        if (geometryPreview != null) return;
        try {
            Class<? extends View> type = Class.forName(
                    "org.mimikko.launcher.companion.LocalHomeGeometryPreview", false,
                    HomeCompanion.class.getClassLoader()).asSubclass(View.class);
            View view = type.getDeclaredConstructor(Context.class).newInstance(getContext());
            if (!(view instanceof GeometryPreview) || view.getParent() != null) {
                geometryUnavailable = true;
                return;
            }
            geometryPreview = view;
            addView(view, LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT);
        } catch (ReflectiveOperationException | RuntimeException | LinkageError unavailable) {
            stopGeometryPreview();
            geometryUnavailable = true;
        }
    }

    private void stop() {
        stopGeometryPreview();
        suspendStartup();
        if (candidate != null) {
            // The initial profile dismissal and role-page snap precede resume.
            // Once its held window starts, leaving that visit retires only the
            // automatic profile return. A still-current appearance trial can retry.
            if (candidate.resumed) wardrobeProfileReturn = null;
            candidate.pause(true);
        }
        if (classic != null) {
            // A rejected trial can enqueue recovery while the old model is
            // still paused. A cover must revoke that visit before its resume.
            classic.playback.cancelHomeOutfitReturn();
            active = false;
            classic.pause(true);
        } else {
            stopFixture();
        }
    }

    private void stopFixture() {
        if (active && figure != null) {
            active = false;
            figure.setActive(false);
            figure.setVisibility(INVISIBLE);
        }
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (!disposed) {
            voiceControls.attach();
            displayControls.attach();
            prepareClassic();
        }
        getViewTreeObserver().addOnPreDrawListener(this);
    }

    @Override
    protected void onDetachedFromWindow() {
        foregroundOriginEpoch++;
        wardrobeDialogRevision++;
        wardrobeOrigin = null;
        cancelStartup();
        cancelPreparation();
        cancelWardrobe();
        displayControls.detach();
        voiceControls.detach();
        getViewTreeObserver().removeOnPreDrawListener(this);
        stop();
        detachClassic();
        wardrobeStatus.reset();
        super.onDetachedFromWindow();
    }

    @Override
    public void onVisibilityAggregated(boolean visible) {
        super.onVisibilityAggregated(visible);
        if (!visible) stop();
        else invalidate();
    }

    @Override
    public void onWindowFocusChanged(boolean focus) {
        super.onWindowFocusChanged(focus);
        if (!focus) stop();
        else invalidate();
    }

    /** L3 ServantViewProxy: only Overview and spring-loaded drag send the hide event. */
    private boolean travel(ClassicAttachment owner) {
        Workspace.State mode = workspace.getState();
        boolean editing = mode == Workspace.State.OVERVIEW || mode == Workspace.State.SPRING_LOADED;
        if (!editing && (!owner.away || mode != Workspace.State.NORMAL)) return false;
        if (candidate != null || !owner.playback.usesL3Activities()
                || owner.playback.session.closed() || !showCharacter() || !resumed || disposed
                || !isAttachedToWindow() || !hasWindowFocus() || getWindowVisibility() != VISIBLE
                || !isShown() || launcher.isWorkspaceLocked()
                || AbstractFloatingView.getTopOpenView(launcher) != null) return false;
        if (editing) {
            if (!owner.away && !active) return false;
            owner.leaveWorkspace();
        } else {
            owner.waitForWorkspace();
        }
        return true;
    }

    /** Leave one already published frame attached to its page; never run a moving role. */
    private boolean retainAcceptedSwipeFrame(ClassicAttachment owner) {
        View view = owner.view();
        if (owner != classic || owner.snapshot != ClassicReadiness.current()
                || !owner.snapshot.isPreparedOriginal() || owner.playback.session.closed()
                || startup != null || candidate != null || owner.away || owner.slide != null
                || !showCharacter() || !ownsHomePresentation()
                || owner.frameWidth <= 0 || owner.frameHeight <= 0
                || owner.frameWidth != view.getWidth() || owner.frameHeight != view.getHeight()
                || view.getParent() != this || !view.isAttachedToWindow() || !view.isShown()
                || !workspace.isCompanionPageInHorizontalTravel(this)) return false;

        if (owner.holdingSwipeFrame) return true;
        // A failed renderer can retire its exact window before its UI cleanup is delivered.
        BooleanSupplier frame = owner.frameWindow;
        if (frame == null || !frame.getAsBoolean()) return false;

        // Deliberate pause retires action, sound, input and the current GL lease. The
        // native CellLayout still owns drawing and clipping of the previously shown view.
        owner.holdingSwipeFrame = true;
        owner.frameWindow = null;
        active = false;
        owner.pause(false, true);
        // A failed pause can close its session synchronously. Do not show its stale frame
        // for another draw, and do not let its cleanup modify a replacement attachment.
        if (classic != owner || owner.snapshot != ClassicReadiness.current()
                || owner.playback.session.closed()) owner.pause(true);
        return true;
    }

    @Override
    public boolean onPreDraw() {
        updateGeometryPreview();
        updateGeometryInput();
        // Re-evaluate before presentation, including scrolling, overview, drawer and drag.
        // Only an already prepared original can begin a bounded first-window test here.
        // Preserve the existing fallback render path until that exact test is admitted.
        if (startup != null) {
            if (canPresentCharacter()) resumeStartup();
            else suspendStartup();
        }
        if (classic != null) {
            ClassicAttachment previous = classic;
            if (previous.snapshot != ClassicReadiness.current()) {
                stop();
                post(() -> {
                    if (classic != previous) return;
                    failAttachment(previous);
                    prepareClassic();
                });
            } else if (travel(previous) || retainAcceptedSwipeFrame(previous)) {
                return true;
            } else if (!canPresentCharacter() || previous.playback.session.closed()) {
                stop();
            } else if (candidate != null) {
                active = false;
                previous.resetTravel();
                previous.pause(false); // Freeze the old view, never run both GL scenes.
                candidate.resume();
            } else if (!active) {
                active = true;
                previous.resume();
            } else {
                previous.playback.refreshPresentation();
            }
        } else if (!canPresentFixture()) {
            stopFixture();
        } else if (!active) {
            active = true;
            figure.setVisibility(VISIBLE);
            figure.setActive(true);
        }
        return true;
    }

    public void dispose() {
        if (disposed) return;
        disposed = true;
        panel.dispose();
        stop();
        cancelStartup();
        cancelPreparation();
        cancelWardrobe();
        displayControls.detach();
        voiceControls.detach();
        detachClassic();
        if (figure != null) figure.dispose();
        if (isAttachedToWindow()) getViewTreeObserver().removeOnPreDrawListener(this);
    }
}
