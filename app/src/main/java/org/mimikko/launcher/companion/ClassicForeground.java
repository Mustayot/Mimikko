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

/** One scoped M128 foreground attachment. Never borrows or mounts a Home view. */
public final class ClassicForeground implements View.OnAttachStateChangeListener,
        ViewTreeObserver.OnPreDrawListener {
    private static final class Offer {
        final String token = UUID.randomUUID().toString();
        final WeakReference<HomeCompanion> coldHome;
        ClassicReadiness.Snapshot snapshot;
        ClassicForeground visit;
        Offer(ClassicReadiness.Snapshot snapshot) {
            this.snapshot = snapshot;
            coldHome = null;
        }

        Offer(HomeCompanion home) { coldHome = new WeakReference<>(home); }

        boolean cold() { return coldHome != null; }

        boolean pendingFor(HomeCompanion home) {
            return cold() && coldHome.get() == home && snapshot == null
                    && (visit == null || (!visit.closed && !visit.coldChecked
                    && !visit.activity.isFinishing() && !visit.activity.isDestroyed()));
        }

        boolean coldAllowed() {
            HomeCompanion home = coldHome == null ? null : coldHome.get();
            return home != null && home.permitsHiddenForegroundPreparation();
        }
    }

    // Main-thread, process-local capability. A restored Activity cannot reload material.
    private static Offer last;

    public static String offer(Activity home) {
        View bound = home.findViewById(R.id.classic_home_companion);
        ClassicReadiness.Snapshot snapshot = bound instanceof HomeCompanion && home.hasWindowFocus()
                ? ((HomeCompanion) bound).presentedForegroundRole() : null;
        if (snapshot == null) {
            if (!(bound instanceof HomeCompanion) || !home.hasWindowFocus()
                    || !((HomeCompanion) bound).mayOfferHiddenForegroundPreparation()) return null;
            HomeCompanion owner = (HomeCompanion) bound;
            // Two native taps can be enqueued before singleTop's new window gets focus.
            // The same not-yet-used offer remains valid for the first actual Activity.
            if (last != null && last.pendingFor(owner)) return last.token;
            last = new Offer(owner);
            return last.token;
        }
        if (last != null && !last.cold() && last.snapshot == snapshot) return last.token;
        last = new Offer(snapshot);
        return last.token;
    }

    public static void revoke(String token) {
        if (last != null && last.token.equals(token)) last = null;
    }

    private static final class ColdLoad {
        final long startedAt = SystemClock.elapsedRealtime();
        ClassicReadiness.Request request;
        Runnable timeout;
    }

    private static final class Slot {
        Selection change;
        ClassicHomePlayback playback;
        Runnable deadline;
        long frameStartedAt;
        BooleanSupplier frame, pendingColdFrame;
        ClassicReadiness.Request coldVerification;
    }

    private static final class Selection {
        final ClassicReadiness.Snapshot base;
        final ClassicWardrobeEntry.Owner origin;
        final int announcement;
        ClassicReadiness.Request request;
        ClassicReadiness.Trial trial;
        boolean departing, returned;

        Selection(ClassicReadiness.Snapshot base, ClassicWardrobeEntry.Owner origin, int announcement) {
            this.base = base;
            this.origin = origin;
            this.announcement = announcement;
        }
    }

    private final Activity activity;
    private final FrameLayout mount;
    private final View unavailable;
    private final Offer source;
    private final SharedPreferences settings;
    private ViewTreeObserver observer;
    private Slot slot;
    private ClassicReadiness.Snapshot admitted;
    private ColdLoad coldLoad;
    private ClassicReadiness.ColdSelection coldSelection;
    private boolean coldChecked, coldFrameAdmitted, coldProfileVerified;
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

    /** The hot M128 profile owns its qualified choices; the private cold view stays read-only. */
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
        return !failed && binding != null && !source.cold() && admitted == source.snapshot ? binding : null;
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
        return binding != null && !binding.catalog.colors(binding.appearance()).isEmpty();
    }

    private boolean canChooseOutfit() {
        ClassicWardrobe.Binding binding = admittedBinding();
        return binding != null && binding.catalog.outfits.size() > 1;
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
        AlertDialog dialog = ClassicRoleChooser.create(activity, binding, (shown, target) ->
                ownsChoice(shown, origin, base) && binding.canSwitch(target)
                        && beginSelection(base, origin, R.string.classic_role_changed,
                                (ready, aborted) -> ClassicReadiness.switchRole(base, target, ready, aborted)));
        showChoice(dialog, origin);
        return dialog.isShowing();
    }

    private boolean openVoices(ClassicWardrobeEntry.Row row, ClassicWardrobeEntry.Owner origin) {
        ClassicReadiness.Snapshot base = source.snapshot;
        ClassicWardrobe.Binding binding = base.wardrobe();
        return ClassicVoiceChooser.open(activity, binding, row, dialog -> showChoice(dialog, origin),
                shown -> ownsChoice(shown, origin, base),
                (shown, target) -> beginSelection(base, origin, R.string.classic_voice_changed,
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
        AlertDialog dialog = ClassicOutfitChooser.create(activity, draft, shown -> {
            if (!ownsChoice(shown, origin, base)) return false;
            ClassicWardrobe.Choice choice = draft.pending(binding);
            // Save without a different outfit just closes the native draft.
            return choice == null || beginSelection(base, origin, R.string.classic_wardrobe_applied,
                    (ready, aborted) -> ClassicReadiness.select(base, choice, ready, aborted));
        });
        showChoice(dialog, origin);
        return dialog.isShowing();
    }

    private boolean beginSelection(ClassicReadiness.Snapshot base, ClassicWardrobeEntry.Owner origin,
            int announcement, BiFunction<Consumer<ClassicReadiness.Trial>, Runnable, ClassicReadiness.Request> stage) {
        Selection requested = new Selection(base, origin, announcement);
        selection = requested;
        requested.request = stage.apply(trial -> stageSelection(requested, trial),
                () -> cancelSelection(requested, true));
        return true;
    }

    private void showChoice(AlertDialog dialog, ClassicWardrobeEntry.Owner origin) {
        chooserOwner = origin;
        choiceDialog = dialog;
        dialog.setOnDismissListener(ignored -> {
            if (choiceDialog == dialog) {
                choiceDialog = null;
                chooserOwner = null;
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
            cancelSelection(requested, false);
            return;
        }
        if (trial == null) {
            cancelSelection(requested, true);
            return;
        }
        requested.trial = trial;
        requested.departing = true;
        boolean left;
        try {
            left = requested.origin.leaveForApply();
        } catch (RuntimeException | LinkageError unavailable) {
            cancelSelection(requested, true);
            return;
        } finally {
            requested.departing = false;
        }
        if (selection != requested) return;
        if (!left || !currentSource()) {
            cancelSelection(requested, false);
            return;
        }
        requested.returned = true;
        stopSlot();
        update(); // Only actual foreground focus can start the held replacement.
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
    public Runnable positionResetAction() {
        if (source != null && source.cold()) return null;
        Slot current = slot;
        if (current == null || current.frame == null || !owns(current) || !current.frame.getAsBoolean()) {
            return null;
        }
        ClassicReadiness.Snapshot exact = source.snapshot;
        Runnable reset = current.playback.foregroundPositionReset();
        if (reset == null) return null;
        return () -> {
            // The original covered view stayed registered. A retired or replaced role cannot
            // receive this action, even though the previous surface no longer draws.
            if (!failed && currentSource() && source.snapshot == exact) reset.run();
        };
    }

    private ClassicWardrobe.Binding profileBinding() {
        // The child dialog covers this Activity; focus loss retires the GL window, not
        // the admitted role. Stop/detach/destroy and an obsolete snapshot still retire it.
        if (!currentSource()) return null;
        return source.cold() ? (!failed && coldProfileVerified ? coldSelection.binding : null)
                : source.snapshot.wardrobe();
    }

    public void start() { started = true; update(); }
    public void resume() { resumed = true; update(); }
    public void focus(boolean windowFocused) { focused = windowFocused; update(); }
    public void pause() { resumed = false; coldProfileVerified = false; update(); }
    public void stop() { started = false; coldProfileVerified = false; update(); }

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
            admitted = null;
            coldProfileVerified = false;
            lost.playback.view.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
            unavailable.setVisibility(View.VISIBLE);
            awaitFrame(lost);
        }
        return true;
    }

    private boolean window() {
        return !failed && focused && activity.hasWindowFocus() && mount.isShown() && currentSource();
    }

    private boolean ownsVisit() {
        return !closed && started && resumed && observer != null && !activity.isFinishing()
                && !activity.isDestroyed() && mount.isAttachedToWindow()
                && source != null && source == last && source.visit == this;
    }

    private boolean currentSource() {
        if (!ownsVisit()) return false;
        if (source.cold()) return ClassicReadiness.currentColdSelection(coldSelection)
                && (coldFrameAdmitted || source.coldAllowed());
        return source.snapshot != null && source.snapshot == ClassicReadiness.current();
    }

    private boolean owns(Slot candidate) { return slot == candidate && window(); }

    private boolean mayPlay(Slot candidate) {
        return owns(candidate) && candidate.change == null
                && (!source.cold() || (candidate.frame != null && candidate.frame.getAsBoolean()));
    }

    private void update() {
        if (source != null && source.cold() && !coldFrameAdmitted) {
            if (!source.coldAllowed()) {
                cancelColdPreparation(false);
                coldChecked = true;
                coldSelection = null;
            } else if (coldSelection == null) {
                updateColdPreparation();
            }
        }
        if (!currentSource()) {
            admitted = null;
            coldProfileVerified = false;
            dismissChoice();
            cancelSelection(selection, false);
            stopSlot();
        } else if (!window()) {
            if (slot != null && slot.change != null) cancelSelection(slot.change, false);
            stopSlot();
        } else if (slot == null) {
            Selection pending = selection;
            if (pending == null) mountSlot(source.cold() ? coldSelection.binding : source.snapshot.prepared, null);
            else if (pending.returned) mountSlot(pending.trial.prepared(), pending);
        }
    }

    private void updateColdPreparation() {
        if (!coldWindow()) {
            if (coldLoad != null) cancelColdPreparation(true);
            return;
        }
        if (coldChecked || coldLoad != null) return;
        coldChecked = true;
        ColdLoad attempt = new ColdLoad();
        coldLoad = attempt;
        attempt.timeout = () -> {
            if (coldLoad == attempt) cancelColdPreparation(false);
        };
        if (!mount.postDelayed(attempt.timeout, ClassicWardrobeStatus.PREPARATION_TIMEOUT_MS)) {
            cancelColdPreparation(false);
            return;
        }
        ClassicReadiness.Request request = ClassicReadiness.prepareSelectedForeground(activity, prepared -> {
            if (coldLoad != attempt) return;
            boolean live = coldWindow() && SystemClock.elapsedRealtime() - attempt.startedAt
                    < ClassicWardrobeStatus.PREPARATION_TIMEOUT_MS;
            cancelColdPreparation(false);
            if (live && ClassicReadiness.currentColdSelection(prepared)) {
                coldSelection = prepared;
                update();
            }
        });
        if (coldLoad == attempt) attempt.request = request;
        else request.cancel();
    }

    private boolean coldWindow() {
        return ownsVisit() && focused && activity.hasWindowFocus() && mount.isShown() && source.coldAllowed();
    }

    private void cancelColdPreparation(boolean retryOnFocus) {
        ColdLoad previous = coldLoad;
        if (previous == null) return;
        coldLoad = null;
        coldChecked = !retryOnFocus;
        mount.removeCallbacks(previous.timeout);
        if (previous.request != null) previous.request.cancel();
    }

    private void mountSlot(ClassicReadiness.Prepared binding, Selection change) {
        coldProfileVerified = false; // A new cold window must recheck before projecting this selection.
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
            candidate.playback = ClassicHomePlayback.createPage(activity, surface, binding.schedule(),
                    binding.l3Activities(), () -> mayPlay(candidate),
                    () -> mayPlay(candidate) && CompanionDisplayControls.allowsTouch(settings),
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
        if (source.cold()) {
            verifyColdFrame(candidate, proof);
            return;
        }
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
        showFrame(candidate, proof);
        if (change != null) mount.announceForAccessibility(activity.getString(change.announcement));
    }

    private void verifyColdFrame(Slot candidate, BooleanSupplier proof) {
        if (candidate.pendingColdFrame != null) return;
        candidate.pendingColdFrame = proof;
        ClassicReadiness.ColdSelection exact = coldSelection;
        ClassicReadiness.Request verification = ClassicReadiness.verifySelectedForeground(exact, matches -> {
            if (slot != candidate || candidate.pendingColdFrame != proof) return;
            clearColdVerification(candidate);
            if (!matches || exact != coldSelection || !owns(candidate) || !proof.getAsBoolean()
                    || SystemClock.elapsedRealtime() - candidate.frameStartedAt
                    >= ClassicWardrobeStatus.PREPARATION_TIMEOUT_MS) {
                fail(candidate);
                return;
            }
            coldFrameAdmitted = true;
            coldProfileVerified = true;
            showFrame(candidate, proof);
            candidate.playback.refreshPresentation();
        });
        if (candidate.pendingColdFrame == proof) candidate.coldVerification = verification;
        else verification.cancel();
    }

    private void clearColdVerification(Slot candidate) {
        ClassicReadiness.Request verification = candidate.coldVerification;
        candidate.pendingColdFrame = null;
        candidate.coldVerification = null;
        if (verification != null) verification.cancel();
    }

    private void showFrame(Slot candidate, BooleanSupplier proof) {
        clearDeadline(candidate);
        candidate.frame = proof;
        candidate.playback.acceptPresentation(proof);
        candidate.playback.view.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_AUTO);
        unavailable.setVisibility(View.GONE);
    }

    private void fail(Slot candidate) {
        if (slot != candidate) return;
        if (candidate.change != null) {
            cancelSelection(candidate.change, true);
            return;
        }
        admitted = null;
        failed = true;
        stopSlot(); // Page failure cannot invalidate the admitted Home binding.
    }

    // Every native window must produce its own frame. Draws while it is missing do not
    // extend the wait, and a callback retained from an older wait cannot fail a new one.
    private boolean awaitFrame(Slot candidate) {
        if (source.cold()) candidate.frameStartedAt = SystemClock.elapsedRealtime();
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
        clearColdVerification(previous);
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
