package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.FrameLayout;
import android.widget.Toast;

import org.mimikko.launcher.assistant.ServiceCards;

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
    private final ServiceCards cards;
    private final SharedPreferences settings;
    private final CompanionPanel panel;
    private final CompanionVoiceControls voiceControls;
    private final CompanionDisplayControls displayControls;
    private BirdSelection.Look bound;
    private HomeFigure figure;
    private ClassicAttachment classic;
    private ClassicAttachment candidate;
    private final ClassicWardrobeStatus wardrobeStatus = new ClassicWardrobeStatus(SystemClock::elapsedRealtime);
    private ClassicReadiness.Request preparation;
    private Runnable preparationDeadline;
    private ClassicWardrobeStatus.Attempt manualPreparation;
    private ClassicReadiness.Request wardrobeRequest;
    private Object wardrobeOwner;
    private AlertDialog wardrobeDialog;
    private AlertDialog wardrobeStatusDialog;
    private Owner wardrobeOrigin;
    private Owner wardrobeApplyOrigin;
    private int wardrobeOriginPage;
    private long wardrobeDialogRevision;
    private boolean resumed;
    private boolean active;
    private boolean workspaceTouchObserved;
    private boolean disposed;

    public HomeCompanion(Context context) {
        super(context);
        launcher = Launcher.getLauncher(context);
        workspace = launcher.getWorkspace();
        settings = CompanionVoiceControls.preferences(launcher);
        View controls = launcher.getLayoutInflater().inflate(R.layout.home_services, this, false);
        controls.setSaveFromParentEnabled(false); // Preferences, not stale hierarchy snapshots.
        panel = new CompanionPanel(this, controls);
        controls.findViewById(R.id.bird_missing_clip).setVisibility(BuildConfig.DEBUG ? VISIBLE : GONE);
        CheckBox voice = controls.findViewById(R.id.bird_mute);
        CheckBox touchVoice = controls.findViewById(R.id.bird_touch_voice);
        CheckBox show = controls.findViewById(R.id.companion_show_character);
        CheckBox touch = controls.findViewById(R.id.companion_touch_character);
        CheckBox shakeVoice = addActivityVoiceRow(touch, R.layout.classic_shake_voice);
        CheckBox batteryVoice = addActivityVoiceRow(shakeVoice == null ? touch : shakeVoice,
                R.layout.classic_battery_voice);
        voiceControls = new CompanionVoiceControls(settings, voice, touchVoice, shakeVoice, batteryVoice,
                this::showActivityVoice, () -> !disposed && isAttachedToWindow(), this::refreshFigureVoice);
        displayControls = new CompanionDisplayControls(settings, show, touch,
                () -> !disposed && isAttachedToWindow(), this::displayPolicyChanged);
        CheckBox omit = controls.findViewById(R.id.bird_omit);
        omit.setVisibility(BuildConfig.DEBUG ? VISIBLE : GONE);
        omit.setChecked(BuildConfig.DEBUG && settings.getBoolean(OMIT, false));
        omit.setOnCheckedChangeListener((button, checked) -> {
            settings.edit().putBoolean(OMIT, checked).apply();
            if (checked) {
                cancelPreparation();
                wardrobeStatus.reset();
                cancelWardrobe();
                detachClassic();
            }
            bindFigure(!checked);
            if (!checked) prepareClassic();
        });
        cards = new ServiceCards(launcher, controls, this);
        controls.findViewById(R.id.bird_return).setOnClickListener(v -> showPage(HomePages.COMPANION));
        launcher.addToCustomContentPage(controls, null, launcher.getString(R.string.service_title));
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
            cancelPreparation();
            wardrobeStatus.reset();
            cancelWardrobe();
            stop();
        }
        if (touchChanged) {
            if (figure != null) figure.setTouchEnabled(touch);
            if (!touch && classic != null) classic.playback.cancelWorkspaceTouch();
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
        CellLayout page = workspace.getScreenWithId(HomePages.COMPANION);
        if ((canReact() || (classic != null && canUseClassicTouch(classic.view()))) && page != null) page.performLongClick();
    }

    private final class ClassicAttachment {
        ClassicReadiness.Snapshot snapshot;
        ClassicReadiness.Trial trial;
        ClassicHomePlayback playback;
        boolean resumed;

        ClassicAttachment(ClassicReadiness.Snapshot snapshot, ClassicReadiness.Trial trial) {
            this.snapshot = snapshot;
            this.trial = trial;
        }

        View view() { return playback.view; }

        void resume() {
            if (resumed) return;
            resumed = true;
            view().setVisibility(VISIBLE);
            playback.session.resume();
        }

        void pause(boolean hide) {
            if (hide) view().setVisibility(INVISIBLE);
            if (!resumed) return;
            resumed = false;
            playback.session.pause();
        }

        void release() {
            playback.session.release();
            removeView(view());
        }
    }

    private boolean canPrepareClassic() {
        return !disposed && isAttachedToWindow() && resumed && showCharacter()
                && !(BuildConfig.DEBUG && settings.getBoolean(OMIT, false));
    }

    private void prepareClassic() { prepareClassic(null); }

    private void prepareClassic(AlertDialog explicitOwner) {
        if (classic != null || preparation != null || !ClassicReadiness.hasOriginalSource()) return;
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
            if (!wardrobeStatus.finish(attempt, "error".equals(snapshot.reason))) {
                preparationTimedOut(attempt);
                return;
            }
            clearPreparation(attempt, false);
            if (canPrepareClassic() && classic == null && snapshot.ready
                    && snapshot == ClassicReadiness.current()) {
                try {
                    ClassicAttachment opened = attachClassic(snapshot.prepared, snapshot, null);
                    if (active) stop();
                    classic = opened;
                    voiceControls.refresh();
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

    /** True only for the attached original catalog. The fixture deck is not a wardrobe. */
    public boolean hasClassicWardrobe() {
        return canPrepareClassic() && classic != null
                && !classic.playback.session.closed() && classic.snapshot == ClassicReadiness.current()
                && classic.snapshot.wardrobe() != null;
    }

    /** Service/assistant entry point. Keep the caller's unavailable state when no catalog qualifies. */
    public boolean openClassicWardrobe() {
        if (!hasClassicWardrobe() || wardrobeRequest != null) return false;
        if (wardrobeDialog != null) return true;
        return showClassicWardrobeChoices(null);
    }

    private boolean showClassicWardrobeChoices(Row row) {
        if (!hasClassicWardrobe() || wardrobeRequest != null) return false;
        ClassicReadiness.Snapshot base = classic.snapshot;
        ClassicWardrobe.Binding binding = base.wardrobe();
        ClassicWardrobe.Choice selected = binding.catalog.option(binding.appearance());
        if (selected == null) return false;
        if (row == Row.OUTFIT) {
            openOutfits(base, binding);
            return true;
        }
        if (row == Row.COLOR) {
            openColors(base, binding, binding.catalog.colors(selected.look));
            return true;
        }
        String[] rows = {
                getContext().getString(R.string.classic_wardrobe_outfit_row, selected.outfit),
                getContext().getString(R.string.classic_wardrobe_color_row, selected.color)
        };
        showWardrobeDialog(new AlertDialog.Builder(getContext())
                .setTitle(R.string.classic_wardrobe_title)
                .setItems(rows, (shown, index) -> {
                    if (!ownsWardrobeDialog(shown) || !hasClassicWardrobe() || base != classic.snapshot) return;
                    if (index == 0) openOutfits(base, binding);
                    else openColors(base, binding, binding.catalog.colors(selected.look));
                })
                .setNegativeButton(android.R.string.cancel, null).create());
        return true;
    }

    @Override public boolean openAppearance(Row row, Owner origin) {
        if (row == null || origin == null || !origin.current() || disposed || !resumed
                || !isAttachedToWindow() || !origin.source().hasWindowFocus()
                || wardrobeRequest != null || wardrobeDialog != null) return false;
        // My Assistant is the foreground Dialog, not the Home Activity window.
        wardrobeOrigin = origin;
        wardrobeOriginPage = workspace.getCurrentPage();
        if (showClassicWardrobeChoices(row)) return true;
        AlertDialog dialog = new AlertDialog.Builder(getContext())
                .setTitle(R.string.classic_wardrobe_title)
                .setMessage(R.string.classic_wardrobe_unavailable)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.classic_wardrobe_retry, null).create();
        wardrobeStatusDialog = dialog;
        showWardrobeDialog(dialog);
        View message = dialog.findViewById(android.R.id.message);
        if (message != null) message.setAccessibilityLiveRegion(ACCESSIBILITY_LIVE_REGION_POLITE);
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> {
            if (wardrobeStatusDialog != dialog || !ownsWardrobeDialog(dialog)) return;
            switch (currentWardrobeStatus()) {
                case READY:
                    showClassicWardrobeChoices(row);
                    break;
                case ERROR:
                case UNAVAILABLE:
                    prepareClassic(dialog);
                    break;
                default:
                    break;
            }
        });
        refreshWardrobeStatus();
        return true;
    }

    @Override public void closeAppearance(Owner origin) {
        if (origin == null) return;
        if (wardrobeOrigin == origin) {
            wardrobeOrigin = null;
            AlertDialog previous = wardrobeDialog;
            wardrobeDialog = null;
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

    private ClassicWardrobeStatus.Status currentWardrobeStatus() {
        return wardrobeStatus.status(canPrepareClassic(), ClassicReadiness.hasOriginalSource(),
                hasClassicWardrobe(), wardrobeRequest != null);
    }

    private void refreshWardrobeStatus() {
        AlertDialog dialog = wardrobeStatusDialog;
        if (!ownsWardrobeDialog(dialog)) return;
        int message;
        int action = 0;
        switch (currentWardrobeStatus()) {
            case DISABLED:
                message = R.string.classic_wardrobe_disabled;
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
                message = R.string.classic_wardrobe_ready;
                action = R.string.classic_wardrobe_open;
                break;
            case UNAVAILABLE:
                message = R.string.classic_wardrobe_unavailable;
                action = R.string.classic_wardrobe_retry;
                break;
            default: // No provider is registered. Nothing local can change by retrying.
                message = R.string.classic_wardrobe_unavailable;
                break;
        }
        dialog.setMessage(getContext().getText(message));
        Button positive = dialog.getButton(AlertDialog.BUTTON_POSITIVE);
        positive.setVisibility(action == 0 ? GONE : VISIBLE);
        if (action != 0) positive.setText(action);
    }

    private void openOutfits(ClassicReadiness.Snapshot base, ClassicWardrobe.Binding binding) {
        List<List<ClassicWardrobe.Choice>> outfits = binding.catalog.outfits;
        String[] labels = new String[outfits.size()];
        List<ClassicWardrobe.Choice> current = binding.catalog.colors(binding.appearance());
        for (int i = 0; i < outfits.size(); i++) labels[i] = outfits.get(i).get(0).outfit;
        showWardrobeDialog(new AlertDialog.Builder(getContext())
                .setTitle(R.string.classic_wardrobe_outfit)
                .setSingleChoiceItems(labels, outfits.indexOf(current), (shown, index) -> {
                    if (!ownsWardrobeDialog(shown) || !hasClassicWardrobe() || base != classic.snapshot) return;
                    openColors(base, binding, outfits.get(index));
                })
                .setNegativeButton(android.R.string.cancel, null).create());
    }

    private void openColors(ClassicReadiness.Snapshot base, ClassicWardrobe.Binding binding,
            List<ClassicWardrobe.Choice> colors) {
        if (colors.isEmpty()) return;
        String[] labels = new String[colors.size()];
        int checked = -1;
        for (int i = 0; i < colors.size(); i++) {
            labels[i] = colors.get(i).color;
            if (colors.get(i).look.equals(binding.appearance())) checked = i;
        }
        int current = checked;
        int[] selected = {checked < 0 && colors.size() == 1 ? 0 : checked};
        AlertDialog dialog = new AlertDialog.Builder(getContext())
                .setTitle(R.string.classic_wardrobe_color)
                .setSingleChoiceItems(labels, selected[0], (shown, index) -> {
                    if (!ownsWardrobeDialog(shown)) return;
                    selected[0] = index;
                    ((AlertDialog) shown).getButton(AlertDialog.BUTTON_POSITIVE)
                            .setEnabled(index != current);
                })
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.classic_wardrobe_apply, (shown, action) -> {
                    if (ownsWardrobeDialog(shown) && selected[0] >= 0 && selected[0] != current) {
                        selectClassic(base, colors.get(selected[0]));
                    }
                }).create();
        showWardrobeDialog(dialog);
        dialog.getButton(AlertDialog.BUTTON_POSITIVE)
                .setEnabled(selected[0] >= 0 && selected[0] != current);
    }

    private void showWardrobeDialog(AlertDialog dialog) {
        AlertDialog previous = wardrobeDialog;
        long revision = ++wardrobeDialogRevision;
        wardrobeDialog = dialog;
        if (wardrobeStatusDialog != dialog) wardrobeStatusDialog = null;
        if (previous != null) previous.dismiss();
        dialog.setOnDismissListener(shown -> {
            if (wardrobeDialog != dialog) return;
            wardrobeDialog = null;
            if (wardrobeStatusDialog == dialog) {
                wardrobeStatusDialog = null;
                if (manualPreparation != null) cancelPreparation(manualPreparation, false);
            }
            Owner origin = wardrobeOrigin;
            int page = wardrobeOriginPage;
            wardrobeOrigin = null;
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

    private boolean selectClassic(ClassicReadiness.Snapshot base, ClassicWardrobe.Choice option) {
        if (!hasClassicWardrobe() || base != classic.snapshot || wardrobeRequest != null) return false;
        Object owner = new Object();
        wardrobeOwner = owner;
        Owner origin = wardrobeOrigin;
        wardrobeApplyOrigin = origin;
        wardrobeRequest = ClassicReadiness.select(base, option, trial -> {
            if (wardrobeOwner != owner) return;
            if ((origin != null && !origin.current()) || !hasClassicWardrobe() || classic.snapshot != base) {
                cancelWardrobe();
                return;
            }
            if (trial == null) {
                cancelWardrobe();
                wardrobeFailed();
                return;
            }
            try {
                ClassicAttachment staged = attachClassic(trial.prepared(), null, trial);
                if (wardrobeOwner != owner) {
                    staged.release();
                    return;
                }
                candidate = staged;
                // A native modal above Home prevents the candidate's first-frame admission.
                // Only an admitted staged result can close its exact My Assistant parent.
                wardrobeApplyOrigin = null;
                boolean left = origin == null || origin.leaveForApply();
                if (wardrobeOwner != owner) return;
                if (!left || !hasClassicWardrobe() || classic.snapshot != base) {
                    cancelWardrobe();
                    return;
                }
                showPage(HomePages.COMPANION);
                invalidate();
            } catch (RuntimeException | LinkageError unavailable) {
                cancelWardrobe();
                wardrobeFailed();
            }
        }, () -> {
            if (wardrobeOwner != owner) return;
            cancelWardrobe();
            invalidate();
            wardrobeFailed();
        });
        return true;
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
            owner.playback.setWorkspaceTouchObserved(workspaceTouchObserved);
            View view = owner.view();
            view.setVisibility(INVISIBLE);
            if (trial != null) {
                // The previous view remains in place while a single new EGL owner tests the pairing.
                owner.playback.holdPresentation();
                view.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
            }
            addView(view, LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT);
            return owner;
        } catch (RuntimeException | LinkageError failure) {
            if (consumed) owner.release();
            else surface.release();
            throw failure;
        }
    }

    private boolean owns(ClassicAttachment owner) { return owner == classic || owner == candidate; }

    private void presented(ClassicAttachment owner, BooleanSupplier live) {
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
            failAttachment(owner);
            return;
        }
        ClassicAttachment previous = classic;
        candidate = null;
        wardrobeRequest = null;
        wardrobeOwner = null;
        owner.trial = null;
        owner.snapshot = accepted;
        classic = owner;
        active = true;
        voiceControls.refresh();
        owner.playback.acceptPresentation(live);
        if (previous != null) previous.release();
        owner.view().setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_AUTO);
        announceForAccessibility(getContext().getString(R.string.classic_wardrobe_applied));
        invalidate();
    }

    private void failAttachment(ClassicAttachment owner) {
        if (disposed || !owns(owner)) return;
        if (owner == candidate) {
            cancelWardrobe();
            invalidate();
            wardrobeFailed();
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
        wardrobeOwner = null;
        wardrobeApplyOrigin = null;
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
        if (classic == null) return;
        ClassicAttachment previous = classic;
        classic = null;
        active = false;
        previous.release();
        voiceControls.refresh();
    }

    /** Owner-only opt-in after the launcher has installed a matching non-consuming observer. */
    public void setClassicWorkspaceTouchObserved(boolean observed) {
        if (disposed || workspaceTouchObserved == observed) return;
        workspaceTouchObserved = observed;
        if (classic != null) classic.playback.setWorkspaceTouchObserved(observed);
        if (candidate != null) candidate.playback.setWorkspaceTouchObserved(observed);
    }

    /** Observe one post-arbitration blank Companion stream in Home view coordinates without owning it. */
    public void observeClassicWorkspaceTouch(MotionEvent homeLocal) {
        if (!workspaceTouchObserved || disposed || homeLocal == null || classic == null) return;
        if (canUseClassicTouch(classic.view())) classic.playback.observeWorkspaceTouch(homeLocal);
        else classic.playback.cancelWorkspaceTouch();
    }

    /** Revoke the stream and any delayed single-tap confirmation, including after UP. */
    public void cancelClassicWorkspaceTouch() {
        if (classic != null) classic.playback.cancelWorkspaceTouch();
    }

    boolean canReact() { return touchCharacter() && canPresentFixture(); }

    boolean canUseClassicTouch(View view) {
        return touchCharacter() && canDispatchClassic(view);
    }

    boolean canPresentFixture() {
        return classic == null && bound != null && figure != null && canPresentCharacter()
                && !com.android.launcher3.DesktopStore.hideBird(launcher);
    }

    boolean canDispatchClassic(View view) {
        return active && classic != null && classic.view() == view && candidate == null
                && !classic.playback.session.closed() && canPresentCharacter()
                && classic.snapshot == ClassicReadiness.current();
    }

    private boolean canPresentCharacter() { return showCharacter() && canPresent(); }

    private boolean canPresent() {
        return !disposed && resumed && isAttachedToWindow()
                && hasWindowFocus() && getWindowVisibility() == VISIBLE && isShown()
                && workspace.isCompanionPageSettled() && !launcher.isWorkspaceLocked()
                && !launcher.getDragController().isDragging()
                && !launcher.getAccessibilityDelegate().isInAccessibleDrag()
                && AbstractFloatingView.getTopOpenView(launcher) == null;
    }

    public boolean openCheckIn() {
        if (!resumed || disposed || !panel.idle()) return false;
        panel.openJournal(null);
        return true;
    }

    public void setResumed(boolean value) {
        resumed = value;
        if (value) cards.refreshWeather();
        if (!value) {
            wardrobeDialogRevision++;
            wardrobeOrigin = null;
            cancelPreparation();
            cancelWardrobe();
            stop();
        } else {
            prepareClassic();
            invalidate();
        }
    }

    private void stop() {
        if (candidate != null) candidate.pause(true);
        if (classic != null) {
            active = false;
            classic.pause(true);
        } else if (active && figure != null) {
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
        wardrobeDialogRevision++;
        wardrobeOrigin = null;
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

    @Override
    public boolean onPreDraw() {
        // Re-evaluate before presentation, including scrolling, overview, drawer and drag.
        // Never schedule a frame here: idle Home has no playback loop.
        if (classic != null) {
            ClassicAttachment previous = classic;
            if (previous.snapshot != ClassicReadiness.current()) {
                stop();
                post(() -> {
                    if (classic != previous) return;
                    failAttachment(previous);
                    prepareClassic();
                });
            } else if (!canPresentCharacter() || previous.playback.session.closed()) {
                stop();
            } else if (candidate != null) {
                active = false;
                previous.pause(false); // Freeze the old view, never run both GL scenes.
                candidate.resume();
            } else if (!active) {
                active = true;
                previous.resume();
            } else {
                previous.playback.refreshPresentation();
            }
        } else if (!canPresentFixture()) {
            stop();
        } else if (!active) {
            active = true;
            figure.setVisibility(VISIBLE);
            figure.setActive(true);
        }
        return true;
    }

    public void dispose() {
        panel.dispose();
        stop();
        disposed = true;
        cancelPreparation();
        cancelWardrobe();
        displayControls.detach();
        voiceControls.detach();
        detachClassic();
        cards.dispose();
        if (figure != null) figure.dispose();
        if (isAttachedToWindow()) getViewTreeObserver().removeOnPreDrawListener(this);
    }
}
