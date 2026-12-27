package org.mimikko.launcher.companion;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.Toast;

import com.android.launcher3.R;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import java.util.function.BiFunction;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** One scoped M128 foreground attachment. Never borrows a Home view or opens its own files. */
public final class ClassicForeground implements View.OnAttachStateChangeListener,
        ViewTreeObserver.OnPreDrawListener {
    private static final class Offer {
        final String token = UUID.randomUUID().toString();
        final WeakReference<HomeCompanion> origin;
        ClassicReadiness.Snapshot snapshot;
        ClassicForeground visit;
        boolean presented;
        Offer(HomeCompanion origin, ClassicReadiness.Snapshot snapshot) {
            this.origin = new WeakReference<>(origin);
            this.snapshot = snapshot;
            presented = snapshot != null; // Only Home's already presented snapshot can arrive here.
        }
    }

    // Main-thread, process-local capability. A restored Activity cannot reload material.
    private static Offer last;

    public static String offer(Activity home) {
        if (!home.hasWindowFocus() || home.isFinishing() || home.isDestroyed()) return null;
        View bound = home.findViewById(R.id.classic_home_companion);
        if (!(bound instanceof HomeCompanion)) return null;
        HomeCompanion companion = (HomeCompanion) bound;
        ClassicReadiness.Snapshot snapshot = companion.presentedForegroundRole();
        if (snapshot == null && !companion.canPrepareHiddenForegroundRole()) return null;
        if (last != null && last.snapshot == snapshot
                && (snapshot != null ? last.presented : last.origin.get() == companion)) {
            // A queued duplicate launch must not obsolete the token in the first Intent.
            return last.token;
        }
        last = new Offer(companion, snapshot);
        return last.token;
    }

    public static void revoke(String token) {
        if (last != null && last.token.equals(token)) last = null;
    }

    private static final class InitialPreparation {
        final long deadline = SystemClock.elapsedRealtime() + ClassicWardrobeStatus.PREPARATION_TIMEOUT_MS;
        ClassicReadiness.Request request;
        Runnable timeout;
    }

    private static final class Slot {
        Selection change;
        ClassicHomePlayback playback;
        Runnable deadline;
        BooleanSupplier frame;
    }

    private static final class WaitingChoice {
        final AlertDialog dialog;
        final BooleanSupplier canLeave;
        final Runnable retry;

        WaitingChoice(AlertDialog dialog, BooleanSupplier canLeave, Runnable retry) {
            this.dialog = dialog;
            this.canLeave = canLeave;
            this.retry = retry;
        }
    }

    private static final class Selection {
        final ClassicReadiness.Snapshot base;
        final ClassicWardrobeEntry.Owner origin;
        final int announcement;
        final WaitingChoice waiting;
        final boolean outfitCue;
        ClassicReadiness.Request request;
        ClassicReadiness.Trial trial;
        boolean departing, returned;

        Selection(ClassicReadiness.Snapshot base, ClassicWardrobeEntry.Owner origin, int announcement,
                WaitingChoice waiting, boolean outfitCue) {
            this.outfitCue = outfitCue;
            this.base = base;
            this.origin = origin;
            this.announcement = announcement;
            this.waiting = waiting;
        }
    }

    private final Activity activity;
    private final FrameLayout mount;
    private final View unavailable;
    private final Offer source;
    private final SharedPreferences settings;
    private ViewTreeObserver observer;
    private Slot slot;
    private InitialPreparation initialPreparation;
    private ClassicReadiness.Snapshot admitted;
    private long admissionEpoch;
    private AlertDialog choiceDialog;
    private ClassicWardrobeEntry.Owner chooserOwner;
    private Selection selection;
    private boolean started, resumed, focused, closed, failed;
    private final SharedPreferences.OnSharedPreferenceChangeListener policy = (prefs, key) -> {
        update();
        if (slot != null && slot.playback != null) slot.playback.voicePolicyChanged();
    };

    public ClassicForeground(Activity activity, FrameLayout mount, View unavailable, String token) {
        this.activity = activity;
        this.mount = mount;
        this.unavailable = unavailable;
        source = last != null && last.token.equals(token) ? last : null;
        settings = source == null ? null : CompanionVoiceControls.preferences(activity);
        if (source != null) {
            source.visit = this;
            mount.addOnAttachStateChangeListener(this);
            if (mount.isAttachedToWindow()) onViewAttachedToWindow(mount);
        }
    }

    /** M128's M122 child can change its own qualified role, outfit, color or voice. */
    public ClassicWardrobeEntry profileEntry() {
        return new ClassicWardrobeEntry() {
            @Override public Profile currentProfile() {
                ClassicWardrobe.Binding binding = profileBinding();
                return binding == null ? null
                        : new Profile(binding.currentLabel(Row.ASSISTANT), binding.voiceProfile().level);
            }

            @Override public String currentLabel(Row row) {
                ClassicWardrobe.Binding binding = profileBinding();
                return binding == null || row == null ? null : binding.currentLabel(row);
            }

            @Override public boolean offersAppearanceActions() { return false; }

            @Override public boolean offersAppearanceActions(Row row) {
                if (row == Row.COLOR) return canChooseColor();
                if (row == Row.OUTFIT) return canChooseOutfit();
                return row == Row.ASSISTANT ? canSwitchRole() : hasVoiceChoices(row);
            }

            @Override public boolean hasVoiceChoices(Row row) {
                ClassicWardrobe.Binding binding = admittedBinding();
                return binding != null && voiceRow(row) && binding.voices(row).size() > 1;
            }

            @Override public boolean openAppearance(Row row, Owner owner) {
                if (!offersAppearanceActions(row) || !canOpenChoice(owner)) return false;
                if (row == Row.COLOR) return openColors(owner);
                if (row == Row.OUTFIT) return openOutfits(owner);
                return row == Row.ASSISTANT ? openRoles(owner) : openVoices(row, owner);
            }

            @Override public void closeAppearance(Owner owner) {
                if (chooserOwner == owner) dismissChoice();
                Selection pending = selection;
                if (pending != null && pending.origin == owner && !pending.departing && !pending.returned) {
                    cancelSelection(pending, false);
                }
            }
        };
    }

    private ClassicWardrobe.Binding admittedBinding() {
        ClassicWardrobe.Binding binding = profileBinding();
        return !failed && binding != null && admitted == source.snapshot ? binding : null;
    }

    private boolean canSwitchRole() {
        ClassicWardrobe.Binding binding = admittedBinding();
        if (binding == null) return false;
        for (ClassicWardrobe.Role role : binding.roster.roles) {
            if (binding.canSwitch(role)) return true;
        }
        return false;
    }

    private static boolean voiceRow(ClassicWardrobeEntry.Row row) {
        return row == ClassicWardrobeEntry.Row.LANGUAGE || row == ClassicWardrobeEntry.Row.LEVEL
                || row == ClassicWardrobeEntry.Row.SALUTATION;
    }

    private boolean canChooseColor() {
        ClassicWardrobe.Binding binding = admittedBinding();
        return binding != null && binding.catalog.colors(binding.appearance()).size() > 1;
    }

    private boolean canChooseOutfit() {
        ClassicWardrobe.Binding binding = admittedBinding();
        // A selected outfit is inspectable even if Save has no different look to apply.
        return binding != null && !binding.catalog.outfits.isEmpty();
    }

    private boolean canOpenChoice(ClassicWardrobeEntry.Owner origin) {
        return origin != null && origin.current() && origin.source().isAttachedToWindow()
                && origin.source().hasWindowFocus() && choiceDialog == null && selection == null;
    }

    private boolean ownsChoice(DialogInterface shown, ClassicWardrobeEntry.Owner origin,
            ClassicReadiness.Snapshot base) {
        // Both dialogs enforce focus on their own exact button, not on the covered profile.
        return choiceDialog != null && shown == choiceDialog && choiceDialog.isShowing()
                && chooserOwner == origin && origin.current() && admittedBinding() != null
                && source.snapshot == base && selection == null;
    }

    private boolean openRoles(ClassicWardrobeEntry.Owner origin) {
        ClassicReadiness.Snapshot base = source.snapshot;
        ClassicWardrobe.Binding binding = base.wardrobe();
        AlertDialog dialog = ClassicRoleChooser.showPreparation(activity, binding, (shown, target) ->
                ownsChoice(shown, origin, base) && binding.canSwitch(target)
                        && beginSelection(base, origin, R.string.classic_role_changed,
                                new WaitingChoice(shown, shown::canLeaveForApply, shown::retry),
                                (ready, aborted) -> ClassicReadiness.switchRole(base, target, ready, aborted)));
        showChoice(dialog, origin);
        return dialog.isShowing();
    }

    private boolean openVoices(ClassicWardrobeEntry.Row row, ClassicWardrobeEntry.Owner origin) {
        ClassicReadiness.Snapshot base = source.snapshot;
        ClassicWardrobe.Binding binding = base.wardrobe();
        return ClassicVoiceChooser.openPreparing(activity, binding, row, dialog -> showChoice(dialog, origin),
                shown -> ownsChoice(shown, origin, base),
                (pending, target) -> beginSelection(base, origin, R.string.classic_voice_changed,
                        new WaitingChoice(pending.dialog, pending::canLeaveForApply, pending::retry),
                        (ready, aborted) -> ClassicReadiness.switchVoice(base, target, ready, aborted)));
    }

    private boolean openColors(ClassicWardrobeEntry.Owner origin) {
        ClassicReadiness.Snapshot base = source.snapshot;
        ClassicWardrobe.Binding binding = base.wardrobe();
        List<ClassicWardrobeColorSheet.Row<ClassicWardrobe.Choice>> rows = new ArrayList<>();
        int checked = -1;
        for (ClassicWardrobe.Choice color : binding.catalog.colors(binding.appearance())) {
            if (color.look.equals(binding.appearance())) checked = rows.size();
            rows.add(new ClassicWardrobeColorSheet.Row<>(color, color.color, color.swatchArgb));
        }
        if (checked < 0) return false;
        // Unlike the outfit grid's Save, the donor's explicit color row can reapply itself.
        AlertDialog dialog = ClassicWardrobeColorSheet.create(activity, rows, checked,
                (shown, color) -> ownsChoice(shown, origin, base)
                        && beginSelection(base, origin, R.string.classic_wardrobe_applied,
                                (ready, aborted) -> ClassicReadiness.selectFromColorSheet(base, color, ready, aborted)));
        showChoice(dialog, origin);
        return dialog.isShowing();
    }

    private boolean openOutfits(ClassicWardrobeEntry.Owner origin) {
        ClassicReadiness.Snapshot base = source.snapshot;
        ClassicWardrobe.Binding binding = base.wardrobe();
        ClassicWardrobe.OutfitPick draft = new ClassicWardrobe.OutfitPick(binding);
        AlertDialog dialog = ClassicOutfitChooser.createPreparing(activity, draft, shown -> {
            if (!ownsChoice(shown, origin, base)) return false;
            ClassicWardrobe.Choice choice = draft.pending(binding);
            // Save without a different outfit just closes the native draft.
            if (choice == null) return true;
            shown.begin();
            beginSelection(base, origin, R.string.classic_wardrobe_applied,
                    new WaitingChoice(shown, shown::canLeaveForApply, shown::retry), true,
                    (ready, aborted) -> ClassicReadiness.select(base, choice, ready, aborted));
            return false; // Wait inside the grid; the exact prepared result can close it.
        }, this::outfitPreparationStopped);
        showChoice(dialog, origin);
        return dialog.isShowing();
    }

    private void outfitPreparationStopped(ClassicOutfitChooser.Preparation stopped) {
        Selection pending = selection;
        if (pending != null && pending.waiting != null && pending.waiting.dialog == stopped
                && !pending.departing && !pending.returned) {
            cancelSelection(pending, false);
        }
    }

    private boolean beginSelection(ClassicReadiness.Snapshot base, ClassicWardrobeEntry.Owner origin,
            int announcement, BiFunction<Consumer<ClassicReadiness.Trial>, Runnable, ClassicReadiness.Request> stage) {
        return beginSelection(base, origin, announcement, null, stage);
    }

    private boolean beginSelection(ClassicReadiness.Snapshot base, ClassicWardrobeEntry.Owner origin,
            int announcement, WaitingChoice waiting,
            BiFunction<Consumer<ClassicReadiness.Trial>, Runnable, ClassicReadiness.Request> stage) {
        return beginSelection(base, origin, announcement, waiting, false, stage);
    }

    private boolean beginSelection(ClassicReadiness.Snapshot base, ClassicWardrobeEntry.Owner origin,
            int announcement, WaitingChoice waiting, boolean outfitCue,
            BiFunction<Consumer<ClassicReadiness.Trial>, Runnable, ClassicReadiness.Request> stage) {
        Selection requested = new Selection(base, origin, announcement, waiting, outfitCue);
        selection = requested;
        ClassicReadiness.Request began = stage.apply(trial -> stageSelection(requested, trial),
                () -> finishPreparation(requested, true));
        if (selection == requested) requested.request = began;
        else began.cancel(); // An inline scheduler refusal may already have retired the request.
        return true;
    }

    private void showChoice(AlertDialog dialog, ClassicWardrobeEntry.Owner origin) {
        chooserOwner = origin;
        choiceDialog = dialog;
        dialog.setOnDismissListener(ignored -> {
            if (choiceDialog == dialog) {
                choiceDialog = null;
                chooserOwner = null;
                Selection pending = selection;
                if (pending != null && pending.waiting != null && pending.waiting.dialog == dialog && !pending.departing && !pending.returned) {
                    cancelSelection(pending, false);
                }
            }
        });
        dialog.show();
    }

    private void dismissChoice() {
        AlertDialog previous = choiceDialog;
        choiceDialog = null;
        chooserOwner = null;
        if (previous != null) previous.dismiss();
    }

    private void stageSelection(Selection requested, ClassicReadiness.Trial trial) {
        if (selection != requested) return;
        if (!currentSource() || source.snapshot != requested.base || !requested.origin.current()) {
            if (requested.waiting != null && choiceDialog == requested.waiting.dialog) dismissChoice();
            cancelSelection(requested, false);
            return;
        }
        if (requested.waiting != null
                && (!ownsPreparation(requested) || !requested.waiting.canLeave.getAsBoolean())) {
            finishPreparation(requested, false);
            return;
        }
        if (trial == null) {
            finishPreparation(requested, true);
            return;
        }
        requested.trial = trial;
        requested.departing = true;
        boolean left;
        try {
            left = requested.origin.leaveForApply();
        } catch (RuntimeException | LinkageError unavailable) {
            finishPreparation(requested, true);
            return;
        } finally {
            requested.departing = false;
        }
        if (selection != requested) return;
        if (!left || !currentSource()) {
            finishPreparation(requested, false);
            return;
        }
        requested.returned = true;
        if (requested.waiting != null && choiceDialog == requested.waiting.dialog) dismissChoice();
        stopSlot();
        update(); // Only actual foreground focus can start the held replacement.
    }

    private boolean ownsPreparation(Selection pending) {
        return pending.waiting != null && choiceDialog == pending.waiting.dialog && choiceDialog.isShowing()
                && chooserOwner == pending.origin && pending.origin.current() && admittedBinding() != null
                && source.snapshot == pending.base;
    }

    private void finishPreparation(Selection pending, boolean report) {
        if (selection != pending) return;
        boolean retry = ownsPreparation(pending);
        boolean feedback = report && (pending.waiting == null || pending.returned
                || (retry && pending.waiting.canLeave.getAsBoolean()));
        cancelSelection(pending, feedback);
        if (retry && ownsPreparation(pending)) pending.waiting.retry.run();
    }

    private void cancelSelection(Selection requested, boolean report) {
        if (requested == null || selection != requested) return;
        selection = null;
        if (requested.request != null) requested.request.cancel();
        if (slot != null && slot.change == requested) stopSlot();
        if (report && currentSource()) {
            Toast.makeText(activity, R.string.classic_wardrobe_failed, Toast.LENGTH_SHORT).show();
        }
        mount.invalidate();
    }

    /** Capture a reset only from the live admitted surface before opening the profile. */
    public BooleanSupplier positionResetAction() {
        Slot current = slot;
        if (current == null || current.frame == null || !owns(current) || !current.frame.getAsBoolean()) {
            return null;
        }
        ClassicReadiness.Snapshot exact = source.snapshot;
        long epoch = admissionEpoch;
        Runnable reset = current.playback.foregroundPositionReset();
        if (admitted != exact || reset == null) return null;
        return () -> {
            // A profile/settings window may cover the admitted view, but an Activity pause,
            // failed frame or role replacement permanently retires that captured capability.
            if (failed || !currentSource() || admitted != exact
                    || source.snapshot != exact || admissionEpoch != epoch) return false;
            reset.run();
            return true;
        };
    }

    private ClassicWardrobe.Binding profileBinding() {
        // The child dialog covers this Activity; focus loss retires the GL window, not
        // the admitted role. Stop/detach/destroy and an obsolete snapshot still retire it.
        return currentSource() && source.presented ? source.snapshot.wardrobe() : null;
    }

    public void start() { started = true; update(); }
    public void resume() { resumed = true; update(); }
    public void focus(boolean windowFocused) { focused = windowFocused; update(); }
    public void pause() { resumed = false; update(); }
    public void stop() { started = false; update(); }

    public void destroy() {
        closed = true;
        update();
        if (source != null && source.visit == this) source.visit = null;
        removeObserver();
        mount.removeOnAttachStateChangeListener(this);
    }

    @Override public void onViewAttachedToWindow(View view) {
        if (closed || observer != null) return;
        observer = mount.getViewTreeObserver();
        observer.addOnPreDrawListener(this);
        settings.registerOnSharedPreferenceChangeListener(policy);
        update();
    }

    @Override public void onViewDetachedFromWindow(View view) {
        removeObserver();
        update();
    }

    private void removeObserver() {
        if (observer == null) return;
        if (observer.isAlive()) observer.removeOnPreDrawListener(this);
        observer = null;
        settings.unregisterOnSharedPreferenceChangeListener(policy);
    }

    @Override public boolean onPreDraw() {
        update();
        if (slot != null && slot.frame != null && !slot.frame.getAsBoolean()) {
            // A new native surface must prove its own frame before suppressing the fallback.
            Slot lost = slot;
            lost.frame = null;
            retireAdmission();
            lost.playback.view.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
            unavailable.setVisibility(View.VISIBLE);
            awaitFrame(lost);
        }
        return true;
    }

    private boolean focusedVisit() {
        return !failed && focused && activity.hasWindowFocus() && mount.isShown() && currentVisit();
    }

    private boolean window() { return focusedVisit() && currentSource(); }

    private boolean currentVisit() {
        return !closed && started && resumed && observer != null && !activity.isFinishing()
                && !activity.isDestroyed() && mount.isAttachedToWindow()
                && source != null && source == last && source.visit == this;
    }

    private boolean currentSource() {
        return currentVisit() && source.snapshot != null && source.snapshot == ClassicReadiness.current();
    }

    private void prepareInitialSource() {
        if (initialPreparation != null) return;
        InitialPreparation pending = new InitialPreparation();
        initialPreparation = pending;
        pending.timeout = () -> finishInitialSource(pending, null);
        if (!mount.postDelayed(pending.timeout, ClassicWardrobeStatus.PREPARATION_TIMEOUT_MS)) {
            finishInitialSource(pending, null);
            return;
        }
        ClassicReadiness.Request request = ClassicReadiness.prepare(activity,
                result -> finishInitialSource(pending, result));
        if (initialPreparation == pending) pending.request = request;
        else request.cancel();
    }

    private void finishInitialSource(InitialPreparation pending, ClassicReadiness.Snapshot result) {
        if (initialPreparation != pending) return;
        cancelInitialPreparation();
        if (!focusedVisit()) return;
        if (result == null || result != ClassicReadiness.current() || !result.isPreparedOriginal()
                || SystemClock.elapsedRealtime() >= pending.deadline) {
            failed = true; // Keep the existing fallback. An explicit new visit can retry.
            return;
        }
        // Preparation proves the files, not the window. Keep the profile, actions and
        // fallback unqualified until this page accepts its own held type-1 buffer.
        source.snapshot = result;
        update();
    }

    private void cancelInitialPreparation() {
        InitialPreparation pending = initialPreparation;
        if (pending == null) return;
        initialPreparation = null;
        mount.removeCallbacks(pending.timeout);
        if (pending.request != null) pending.request.cancel();
    }

    private boolean owns(Slot candidate) { return slot == candidate && window(); }

    private void retireAdmission() {
        if (admitted != null) admissionEpoch++;
        admitted = null;
    }

    private void update() {
        if (source != null && source.snapshot == null) {
            if (focusedVisit()) prepareInitialSource();
            else cancelInitialPreparation();
            return;
        }
        if (!currentSource()) {
            retireAdmission();
            dismissChoice();
            cancelSelection(selection, false);
            stopSlot();
        } else if (!window()) {
            if (slot != null && slot.change != null) cancelSelection(slot.change, false);
            stopSlot();
        } else if (slot == null) {
            Selection pending = selection;
            if (pending == null) mountSlot(source.snapshot.prepared, null);
            else if (pending.returned) mountSlot(pending.trial.prepared(), pending);
        }
    }

    private void mountSlot(ClassicReadiness.Prepared binding, Selection change) {
        Slot candidate = new Slot();
        candidate.change = change;
        slot = candidate;
        ClassicHomePlayback.PreparedSurface surface = null;
        boolean ownedSurface = false;
        try {
            surface = binding.createPage(activity, ClassicWindowFailure.defer(
                    mount::post, () -> owns(candidate), () -> fail(candidate)));
            if (surface == null) {
                fail(candidate);
                return;
            }
            View view = surface.view();
            if (view == null || view == mount || view.getParent() != null) {
                // Not our surface. Do not release another window's renderer.
                fail(candidate);
                return;
            }
            ownedSurface = true;
            ClassicPack pack = surface.pack();
            if (pack == null || !binding.appearance().equals(pack.variant.appearance)
                    || !binding.voiceProfile().equals(pack.profile)) {
                throw new IllegalArgumentException("Foreground pack does not match the original binding");
            }
            ClassicActionTiming timing = pack.actionTiming(binding.schedule(), binding.l3Activities());
            candidate.playback = ClassicHomePlayback.createPage(activity, surface, timing,
                    binding.l3Activities(), () -> owns(candidate) && candidate.change == null,
                    () -> owns(candidate) && candidate.change == null && CompanionDisplayControls.allowsTouch(settings),
                    proof -> visible(candidate, proof), () -> mount.post(() -> fail(candidate)));
            candidate.playback.holdPresentation();
            view.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
            mount.addView(view, FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT);
            if (!awaitFrame(candidate)) return;
            candidate.playback.session.resume();
        } catch (RuntimeException | LinkageError unavailableSurface) {
            if (ownedSurface && candidate.playback == null) {
                try {
                    surface.release();
                } catch (RuntimeException | LinkageError ignored) {
                    // A failed page-only backend must not take down the activity.
                }
            }
            fail(candidate);
        }
    }

    private void visible(Slot candidate, BooleanSupplier proof) {
        if (!owns(candidate) || !proof.getAsBoolean()) return;
        Selection change = candidate.change;
        if (change != null) {
            if (selection != change || change.base != source.snapshot) return;
            ClassicReadiness.Snapshot applied = ClassicReadiness.commit(change.trial,
                    () -> owns(candidate) && selection == change && proof.getAsBoolean());
            if (applied == null) {
                fail(candidate);
                return;
            }
            source.snapshot = applied;
            selection = null;
            candidate.change = null;
        }
        admitted = source.snapshot;
        source.presented = true;
        clearDeadline(candidate);
        candidate.frame = proof;
        if (change != null && change.outfitCue) {
            ClassicReadiness.Snapshot applied = source.snapshot;
            candidate.playback.queuePageOutfitCue(change.base, applied,
                    () -> owns(candidate) && source.snapshot == applied
                            && candidate.frame == proof && proof.getAsBoolean());
        }
        candidate.playback.acceptPresentation(proof);
        candidate.playback.view.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_AUTO);
        unavailable.setVisibility(View.GONE);
        if (change != null) mount.announceForAccessibility(activity.getString(change.announcement));
    }

    private void fail(Slot candidate) {
        if (slot != candidate) return;
        if (candidate.change != null) {
            cancelSelection(candidate.change, true);
            return;
        }
        retireAdmission();
        failed = true;
        stopSlot(); // Page failure cannot invalidate the admitted Home binding.
    }

    // Every native window must produce its own frame. Draws while it is missing do not
    // extend the wait, and a callback retained from an older wait cannot fail a new one.
    private boolean awaitFrame(Slot candidate) {
        Runnable expiry = new Runnable() {
            @Override public void run() {
                if (slot != candidate || candidate.deadline != this) return;
                if (owns(candidate)) fail(candidate);
                else if (candidate.change != null) cancelSelection(candidate.change, false);
                else stopSlot();
            }
        };
        candidate.deadline = expiry;
        if (mount.postDelayed(expiry, ClassicWardrobeStatus.PREPARATION_TIMEOUT_MS)) return true;
        fail(candidate);
        return false;
    }

    private void clearDeadline(Slot candidate) {
        if (candidate.deadline != null) mount.removeCallbacks(candidate.deadline);
        candidate.deadline = null;
    }

    private void stopSlot() {
        Slot previous = slot;
        if (previous == null) return;
        slot = null;
        unavailable.setVisibility(View.VISIBLE);
        clearDeadline(previous);
        if (previous.playback == null) return;
        View view = previous.playback.view;
        view.setVisibility(View.INVISIBLE);
        try {
            try {
                previous.playback.session.pause();
            } finally {
                previous.playback.session.release();
            }
        } catch (RuntimeException | LinkageError ignored) {
            // Attachment authority was already retired; do not leave the view mounted.
        } finally {
            if (view.getParent() == mount) mount.removeView(view);
        }
    }
}
