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
        final WeakReference<Activity> home;
        final WeakReference<HomeCompanion> origin;
        final long originEpoch;
        final int task;
        final boolean independent;
        ClassicReadiness.Snapshot snapshot;
        ClassicReadiness.Snapshot base;
        ClassicWardrobe.Binding local;
        ClassicForeground visit;
        boolean bound, originAccepted;
        boolean initialFailed; // Terminal for this explicit visit, including Activity recreation.
        Object configuration;

        Offer(Activity home, HomeCompanion origin, ClassicReadiness.Snapshot snapshot) {
            this.home = new WeakReference<>(home);
            this.origin = new WeakReference<>(origin);
            originEpoch = origin.foregroundOriginEpoch();
            task = home.getTaskId();
            independent = snapshot == null;
            this.snapshot = snapshot;
        }

        boolean ownsOrigin() {
            Activity activity = home.get();
            HomeCompanion attached = origin.get();
            return activity != null && attached != null
                    && !activity.isFinishing() && !activity.isDestroyed() && activity.getTaskId() == task
                    && activity.findViewById(R.id.classic_home_companion) == attached
                    && attached.retainsHiddenForegroundOrigin(originEpoch);
        }

        boolean canBind(Activity page, Object retained) {
            if (!independent) return true;
            return task >= 0 && task == page.getTaskId() && visit == null
                    && (bound ? retained != null && retained == configuration : retained == null);
        }
    }

    // Main-thread, process-local capability. Neither a saved Intent nor Bundle restores a cold grant.
    private static Offer last;

    public static String offer(Activity home) {
        if (!home.hasWindowFocus() || home.isFinishing() || home.isDestroyed()) return null;
        View bound = home.findViewById(R.id.classic_home_companion);
        if (!(bound instanceof HomeCompanion)) return null;
        HomeCompanion companion = (HomeCompanion) bound;
        ClassicReadiness.Snapshot snapshot = companion.presentedForegroundRole();
        if (snapshot == null && (home.getTaskId() < 0 || !companion.canPrepareHiddenForegroundRole())) return null;
        if (last != null && last.snapshot == snapshot && (snapshot != null
                || (!last.originAccepted && !last.initialFailed
                        && last.origin.get() == companion && last.ownsOrigin()))) {
            // A queued duplicate launch must not obsolete the token in the first Intent.
            return last.token;
        }
        last = new Offer(home, companion, snapshot);
        return last.token;
    }

    public static void revoke(String token) {
        if (last != null && last.token.equals(token)) last = null;
    }

    private static final class InitialPreparation {
        final long deadline = SystemClock.elapsedRealtime() + ClassicWardrobeStatus.PREPARATION_TIMEOUT_MS;
        ClassicReadiness.Snapshot base;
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
        final ClassicWardrobeEntry.Row appliedRow;
        ClassicReadiness.Request request;
        ClassicReadiness.Trial trial;
        boolean departing, returned;
        int roleScroll;

        Selection(ClassicReadiness.Snapshot base, ClassicWardrobeEntry.Owner origin, int announcement,
                WaitingChoice waiting, ClassicWardrobeEntry.Row appliedRow) {
            this.appliedRow = appliedRow;
            this.base = base;
            this.origin = origin;
            this.announcement = announcement;
            this.waiting = waiting;
        }
    }

    private static final class ProfileRecovery {
        final ClassicReadiness.Snapshot base;
        final ClassicWardrobeEntry.Owner origin;
        final ClassicWardrobeEntry.Row row;
        final ClassicReadiness.Trial fencedTrial;
        final int rosterScroll;

        ProfileRecovery(Selection rejected) {
            base = rejected.base;
            origin = rejected.origin;
            row = rejected.appliedRow;
            fencedTrial = fencedFailureRow(row) ? rejected.trial : null;
            rosterScroll = rejected.roleScroll;
        }
    }

    private final Activity activity;
    // The original Activity keeps one generated manager ID across ordinary covers.
    // This inert key has no window, model, permission or role references.
    private final Object admissionClient = new Object();
    private final FrameLayout mount;
    private final View unavailable;
    private final Offer source;
    private final SharedPreferences settings;
    private ViewTreeObserver observer;
    private Slot slot;
    private View passiveView;
    private BooleanSupplier passiveNative;
    private Object coverBasis;
    private ClassicReadiness.Snapshot coverBasisSnapshot;
    private long coverBasisGeneration;
    private InitialPreparation initialPreparation;
    private Object admitted;
    private long admissionEpoch;
    private AlertDialog choiceDialog;
    private ClassicVoiceChooser.Draft voiceDraft;
    private Object voiceBookmarkVisit; // Rotated only by an invalid original scope, never an ordinary cover.

    private final Object outfitBookmarkVisit = new Object();

    private static final class OutfitReturn implements ClassicWardrobeEntry.OutfitBookmark {
        final Object visit;
        final ClassicReadiness.Snapshot snapshot;
        final ClassicOutfitChooser.Passive passive;
        boolean consumed;

        OutfitReturn(Object visit, ClassicReadiness.Snapshot snapshot, ClassicOutfitChooser.Passive passive) {
            this.visit = visit;
            this.snapshot = snapshot;
            this.passive = passive;
        }
    }

    private static final class VoiceReturn implements ClassicWardrobeEntry.VoiceBookmark {
        final Object visit;
        final ClassicReadiness.Snapshot snapshot;
        final ClassicWardrobeEntry.VoiceBookmark checked;
        boolean consumed;

        VoiceReturn(Object visit, ClassicReadiness.Snapshot snapshot, ClassicWardrobeEntry.VoiceBookmark checked) {
            this.visit = visit;
            this.snapshot = snapshot;
            this.checked = checked;
        }

        @Override public ClassicWardrobeEntry.Row row() { return checked.row(); }
    }
    private ClassicWardrobeEntry.Owner chooserOwner;
    private Selection selection;
    private ProfileRecovery profileRecovery;
    private Runnable rosterFrameReturn;
    private long rosterReturnEpoch;
    private boolean started, resumed, focused, closed, failed;
    private final SharedPreferences.OnSharedPreferenceChangeListener policy = (prefs, key) -> {
        update();
        if (slot != null && slot.playback != null) slot.playback.voicePolicyChanged();
    };

    public ClassicForeground(Activity activity, FrameLayout mount, View unavailable, String token,
            Object retained) {
        this.activity = activity;
        this.mount = mount;
        this.unavailable = unavailable;
        source = last != null && last.token.equals(token) && last.canBind(activity, retained) ? last : null;
        settings = source == null ? null : CompanionVoiceControls.preferences(activity);
        if (source != null) {
            source.visit = this;
            source.bound = true;
            source.configuration = null;
            mount.addOnAttachStateChangeListener(this);
            if (mount.isAttachedToWindow()) onViewAttachedToWindow(mount);
        }
    }

    /** Android alone hands this one-use grant to the replacement of this Activity record. */
    public Object retainForConfiguration() {
        if (source == null || !source.independent || source != last || source.visit != this
                || closed || activity.getTaskId() != source.task || !activity.isChangingConfigurations()
                || activity.isFinishing() || activity.isDestroyed()) return null;
        source.configuration = new Object();
        return source.configuration;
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
                // Inspecting the installed roster does not require a different role.
                return row == Row.ASSISTANT ? admittedBinding() != null : hasVoiceChoices(row);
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

            @Override public int rosterScrollForReturn(Owner owner) {
                if (chooserOwner != owner || selection != null || admittedBinding() == null
                        || !(choiceDialog instanceof ClassicRoleChooser.Preparation)) return -1;
                ClassicRoleChooser.Preparation roster = (ClassicRoleChooser.Preparation) choiceDialog;
                return roster.isShowing() && !roster.preparing() ? roster.scrollForReturn() : -1;
            }

            @Override public VoiceBookmark voiceBookmarkForReturn(Owner owner) {
                if (chooserOwner != owner || selection != null || admittedBinding() == null
                        || voiceDraft == null) return null;
                VoiceBookmark checked = voiceDraft.bookmark(choiceDialog);
                if (checked == null || !ownsVoiceBookmarkScope()
                        || !ClassicVoiceChooser.acceptsBookmark(admittedBinding(), checked)) return null;
                if (voiceBookmarkVisit == null) voiceBookmarkVisit = new Object();
                return new VoiceReturn(voiceBookmarkVisit, source.snapshot, checked);
            }

            @Override public boolean acceptsVoiceBookmark(VoiceBookmark bookmark) {
                return acceptedVoiceBookmark(bookmark) != null;
            }

            @Override public OutfitBookmark outfitBookmarkForReturn(Owner owner) {
                if (chooserOwner != owner || owner == null || !owner.current() || selection != null
                        || admittedBinding() == null || !(choiceDialog instanceof ClassicOutfitChooser.Preparation)) return null;
                ClassicOutfitChooser.Passive passive = ((ClassicOutfitChooser.Preparation) choiceDialog).passiveForReturn();
                return passive == null ? null : new OutfitReturn(outfitBookmarkVisit, source.snapshot, passive);
            }

            @Override public boolean acceptsOutfitBookmark(OutfitBookmark bookmark) {
                return acceptedOutfitBookmark(bookmark) != null;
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
        return !failed && binding != null && !source.independent && admitted == source.snapshot ? binding : null;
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
        AlertDialog dialog = ClassicRoleChooser.showPreparation(activity, binding, origin.roleChooserScroll(),
                (shown, target) -> ownsChoice(shown, origin, base) && binding.canSwitch(target)
                        && beginSelection(base, origin, R.string.classic_role_changed,
                                new WaitingChoice(shown, shown::canLeaveForApply, shown::retry),
                                ClassicWardrobeEntry.Row.ASSISTANT,
                                (ready, aborted) -> ClassicReadiness.switchRole(base, target, ready, aborted)));
        showChoice(dialog, origin);
        return dialog.isShowing();
    }

    private VoiceReturn acceptedVoiceBookmark(ClassicWardrobeEntry.VoiceBookmark bookmark) {
        if (!(bookmark instanceof VoiceReturn)) return null;
        VoiceReturn exact = (VoiceReturn) bookmark;
        if (exact.consumed || exact.visit != voiceBookmarkVisit) return null;
        if (!ownsVoiceBookmarkScope() || exact.snapshot != source.snapshot) {
            voiceBookmarkVisit = null; // Even an observed mismatch during validation is permanent.
            return null;
        }
        ClassicWardrobe.Binding binding = admittedBinding();
        if (binding == null) return null; // A fresh current frame must still prove the visit.
        if (!ClassicVoiceChooser.acceptsBookmark(binding, exact.checked)) {
            exact.consumed = true; // An observed removal or replacement cannot revive this check.
            return null;
        }
        return exact;
    }

    private boolean openVoices(ClassicWardrobeEntry.Row row, ClassicWardrobeEntry.Owner origin) {
        ClassicReadiness.Snapshot base = source.snapshot;
        ClassicWardrobe.Binding binding = base.wardrobe();
        VoiceReturn prior = acceptedVoiceBookmark(origin.voiceBookmark());
        ClassicWardrobeEntry.VoiceBookmark restored = null;
        if (prior != null) {
            prior.consumed = true;
            if (prior.row() == row) restored = prior.checked;
        }
        ClassicVoiceChooser.Draft draft = new ClassicVoiceChooser.Draft();
        voiceDraft = draft;
        boolean opened = ClassicVoiceChooser.openPreparing(activity, binding, row, dialog -> showChoice(dialog, origin),
                shown -> ownsChoice(shown, origin, base),
                (pending, target) -> beginSelection(base, origin, R.string.classic_voice_changed,
                        new WaitingChoice(pending.dialog, pending::canLeaveForApply, pending::retry), row,
                        (ready, aborted) -> ClassicReadiness.switchVoice(base, target, ready, aborted)),
                restored, draft);
        if (!opened && voiceDraft == draft) voiceDraft = null;
        return opened;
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
                        && beginSelection(base, origin, R.string.classic_wardrobe_applied, null, ClassicWardrobeEntry.Row.COLOR,
                                (ready, aborted) -> ClassicReadiness.selectFromColorSheet(base, color, ready, aborted)));
        showChoice(dialog, origin);
        return dialog.isShowing();
    }

    private OutfitReturn acceptedOutfitBookmark(ClassicWardrobeEntry.OutfitBookmark bookmark) {
        if (!(bookmark instanceof OutfitReturn) || admittedBinding() == null) return null;
        OutfitReturn exact = (OutfitReturn) bookmark;
        return !exact.consumed && exact.visit == outfitBookmarkVisit && exact.snapshot == source.snapshot ? exact : null;
    }

    private boolean openOutfits(ClassicWardrobeEntry.Owner origin) {
        ClassicReadiness.Snapshot base = source.snapshot;
        ClassicWardrobe.Binding binding = base.wardrobe();
        ClassicWardrobe.OutfitPick draft = new ClassicWardrobe.OutfitPick(binding);
        OutfitReturn prior = acceptedOutfitBookmark(origin.outfitBookmark());
        if (prior != null) prior.consumed = true;
        AlertDialog dialog = ClassicOutfitChooser.createPreparing(activity, draft, shown -> {
            if (!ownsChoice(shown, origin, base)) return false;
            ClassicWardrobe.Choice choice = draft.pending(binding);
            // Save without a different outfit just closes the native draft.
            if (choice == null) return true;
            shown.begin();
            beginSelection(base, origin, R.string.classic_wardrobe_applied,
                    new WaitingChoice(shown, shown::canLeaveForApply, shown::retry), ClassicWardrobeEntry.Row.OUTFIT,
                    (ready, aborted) -> ClassicReadiness.select(base, choice, ready, aborted));
            return false; // Wait inside the grid; the exact prepared result can close it.
        }, this::outfitPreparationStopped, shown -> ownsChoice(shown, origin, base),
                prior == null ? null : prior.passive);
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
            int announcement, WaitingChoice waiting, ClassicWardrobeEntry.Row appliedRow,
            BiFunction<Consumer<ClassicReadiness.Trial>, Runnable, ClassicReadiness.Request> stage) {
        profileRecovery = null;
        clearCoverBasis();
        voiceBookmarkVisit = null; // Explicit preparation invalidates any prior passive check.
        Selection requested = new Selection(base, origin, announcement, waiting, appliedRow);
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
                voiceDraft = null;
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
        voiceDraft = null;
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
        if (requested.appliedRow == ClassicWardrobeEntry.Row.ASSISTANT
                && requested.waiting != null && requested.waiting.dialog instanceof ClassicRoleChooser.Preparation) {
            requested.roleScroll = ((ClassicRoleChooser.Preparation) requested.waiting.dialog).scrollForReturn();
        }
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
        // The selection deadline starts before the frame deadline and can reach
        // this callback first. Do not turn a cancellation or supersession into a return.
        if (report && fencedFailureRow(pending.appliedRow) && pending.trial != null && pending.trial.abortedForDeadline()) {
            rememberFailedProfile(slot, pending);
        }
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
        Object exact = acceptedIdentity();
        long epoch = admissionEpoch;
        Runnable reset = current.playback.foregroundPositionReset();
        if (admitted != exact || reset == null) return null;
        return () -> {
            // A profile/settings window may cover the admitted view, but an Activity pause,
            // failed frame or role replacement permanently retires that captured capability.
            if (failed || !currentSource() || admitted != exact
                    || acceptedIdentity() != exact || admissionEpoch != epoch) return false;
            reset.run();
            return true;
        };
    }

    /** Committed role identifier for read-only same-task settings navigation; not a renderer grant. */
    public String configurationReadingRole() {
        if (closed || source == null || source != last || source.visit != this
                || activity.isFinishing() || activity.isDestroyed()) return null;
        ClassicWardrobe.Binding binding;
        if (source.independent) {
            binding = source.base == ClassicReadiness.current() ? source.local : null;
        } else {
            binding = source.snapshot == ClassicReadiness.current() ? source.snapshot.wardrobe() : null;
        }
        return binding == null ? null : binding.committedRoleId();
    }

    private ClassicWardrobe.Binding profileBinding() {
        // The child dialog covers this Activity; focus loss retires the GL window, not
        // the admitted role. Stop/detach/destroy and an obsolete snapshot still retire it.
        if (!currentSource()) return null;
        if (!source.independent) return source.snapshot.wardrobe();
        return admitted == source.local ? source.local : null;
    }

    public void start() { started = true; update(); }
    public void resume() { resumed = true; update(); }
    public void focus(boolean windowFocused) { focused = windowFocused; update(); }
    public void pause() { resumed = false; cancelRosterWait(); update(); }
    public void stop() { started = false; cancelRosterWait(); update(); }

    /** A resumed M124 may wait for a frame without putting a dialog over its producer. */
    public boolean awaitRosterWindow(Runnable resumeRoster) {
        Slot exact = slot;
        if (exact == null || !owns(exact) || source.independent || selection != null
                || (exact.frame != null && exact.frame.getAsBoolean())) return false;
        rosterReturnEpoch++;
        rosterFrameReturn = resumeRoster;
        return true;
    }

    private void cancelRosterWait() {
        rosterReturnEpoch++;
        rosterFrameReturn = null;
    }

    private void releaseRosterWait() {
        Runnable next = rosterFrameReturn;
        rosterFrameReturn = null;
        if (next == null) return;
        long epoch = rosterReturnEpoch;
        // Give this visit another chance to find a qualified chooser, or go back to M122.
        Runnable resume = () -> { if (rosterReturnEpoch == epoch) next.run(); };
        if (!mount.post(resume)) resume.run();
    }

    public void destroy() {
        closed = true;
        cancelRosterWait();
        update();
        if (source != null && source.visit == this) {
            source.visit = null;
            if (source == last && (!activity.isChangingConfigurations()
                    || (source.independent && source.configuration == null))) last = null;
        }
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
        return !failed && focused && activity.hasWindowFocus() && mount.isShown()
                && currentVisit() && !source.initialFailed;
    }

    private boolean window() { return focusedVisit() && currentSource(); }

    private boolean currentVisit() {
        return !closed && started && resumed && observer != null && !activity.isFinishing()
                && !activity.isDestroyed() && mount.isAttachedToWindow()
                && source != null && source == last && source.visit == this;
    }

    private boolean currentSource() {
        if (!currentVisit()) return false;
        return source.independent ? source.local != null && source.base == ClassicReadiness.current()
                : source.snapshot == ClassicReadiness.current();
    }

    private Object acceptedIdentity() {
        return source.independent ? source.local : source.snapshot;
    }

    private ClassicReadiness.Prepared selected() {
        return source.independent ? source.local : source.snapshot.prepared;
    }

    private void prepareInitialSource() {
        if (initialPreparation != null) return;
        if (!source.originAccepted) {
            // Validate once on the acquiring focused page, not when its Intent was posted.
            if (!source.ownsOrigin()) {
                source.initialFailed = true;
                return;
            }
            source.originAccepted = true;
        }
        InitialPreparation pending = new InitialPreparation();
        pending.base = ClassicReadiness.current();
        initialPreparation = pending;
        pending.timeout = () -> finishInitialSource(pending, null);
        if (!mount.postDelayed(pending.timeout, ClassicWardrobeStatus.PREPARATION_TIMEOUT_MS)) {
            finishInitialSource(pending, null);
            return;
        }
        ClassicReadiness.Request request = ClassicReadiness.prepareForeground(activity,
                result -> finishInitialSource(pending, result));
        if (initialPreparation == pending) pending.request = request;
        else request.cancel();
    }

    private void finishInitialSource(InitialPreparation pending, ClassicReadiness.Snapshot result) {
        if (initialPreparation != pending) return;
        cancelInitialPreparation();
        if (!focusedVisit()) return;
        if (result == null || pending.base != ClassicReadiness.current() || !result.isPreparedOriginal()
                || SystemClock.elapsedRealtime() >= pending.deadline) {
            source.initialFailed = true; // Only a new explicit visit can retry.
            return;
        }
        // Preparation proves the files, not the window. Keep the profile, actions and
        // fallback unqualified until this page accepts its own held type-1 buffer.
        source.base = pending.base;
        source.local = result.wardrobe();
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
        profileRecovery = null;
    }

    private void clearCoverBasis() {
        coverBasisGeneration++;
        coverBasis = null;
        coverBasisSnapshot = null;
    }

    private boolean ownsCoverScope() {
        // Unlike window ownership, this is only an in-memory reading identity
        // during the original attached Activity visit. No readiness grant.
        return !closed && !failed && source != null && source == last && source.visit == this
                && !source.independent && source.snapshot != null && source.snapshot == ClassicReadiness.current()
                && observer != null && mount.isAttachedToWindow() && mount.isShown()
                && !activity.isFinishing() && !activity.isDestroyed() && !activity.isChangingConfigurations()
                && selection == null && profileRecovery == null;
    }

    private boolean ownsVoiceBookmarkScope() {
        // A CPU-only installed-package identity can wait through a normal Activity cover.
        // Actual detachment/recreation, changed binding, or a new selection is not that visit.
        return !closed && !failed && source != null && source == last && source.visit == this
                && !source.independent && source.snapshot != null && source.snapshot == ClassicReadiness.current()
                && observer != null && mount.isAttachedToWindow()
                && !activity.isFinishing() && !activity.isDestroyed() && !activity.isChangingConfigurations()
                && selection == null && profileRecovery == null
                && (!(started && resumed && focused && activity.hasWindowFocus()) || mount.isShown());
    }

    private void update() {
        if (!ownsVoiceBookmarkScope()) voiceBookmarkVisit = null;
        boolean coverScope = ownsCoverScope();
        if (!coverScope || (coverBasisSnapshot != null && coverBasisSnapshot != source.snapshot)) {
            clearCoverBasis();
        }
        if (source != null && source.independent && source.local == null) {
            if (focusedVisit()) prepareInitialSource();
            else cancelInitialPreparation();
            return;
        }
        if (!currentSource()) {
            if (passiveView != null && !passiveNative.getAsBoolean()) clearCoverBasis();
            // A real Pause may arrive before focus loss. Retire the same
            // quiescent frame here too, without keeping its native backdrop.
            if (coverScope && slot != null && admitted == source.snapshot
                    && retireToBackdrop(slot, true) && (currentSource() || slot != null)) {
                return; // Reentrant resume or a fresh attachment owns the rest of this update.
            }
            clearPassiveBackdrop();
            retireAdmission();
            dismissChoice();
            cancelSelection(selection, false);
            stopSlot();
        } else if (!window()) {
            profileRecovery = null;
            if (slot != null && slot.change != null) cancelSelection(slot.change, false);
            if (!mayKeepPassiveBackdrop()) {
                clearPassiveBackdrop();
                stopSlot();
            } else if (slot != null) {
                if (!retireToBackdrop(slot, coverScope)) stopSlot();
            } else if (passiveView != null && !passiveNative.getAsBoolean()) {
                clearCoverBasis();
                clearPassiveBackdrop();
            }
        } else if (slot == null) {
            if (passiveView != null && !passiveNative.getAsBoolean()) clearCoverBasis();
            clearPassiveBackdrop();
            Selection pending = selection;
            if (pending == null) mountSlot(selected(), null);
            else if (pending.returned) mountSlot(pending.trial.prepared(), pending);
        }
    }

    private boolean mayKeepPassiveBackdrop() {
        // Called only during a still-started/resumed current Activity's focus
        // loss, not its real Pause/Stop, a pending choice or a failed window.
        return !failed && mount.isShown() && selection == null
                && (!focused || !activity.hasWindowFocus()) && admitted == acceptedIdentity();
    }

    private boolean retireToBackdrop(Slot previous, boolean mayCaptureBasis) {
        if (previous.frame == null || !previous.frame.getAsBoolean() || previous.change != null) return false;
        View view = previous.playback.view;
        if (view.getParent() != mount || !view.isAttachedToWindow() || !view.isShown()) return false;
        long basisGeneration = coverBasisGeneration;
        ClassicReadiness.Snapshot basisSnapshot = mayCaptureBasis && ownsCoverScope()
                && admitted == source.snapshot ? source.snapshot : null;
        BooleanSupplier nativeLease = previous.playback.retireForPassiveBackdrop();
        if (nativeLease == null) return false;
        if (slot != previous) return true; // A reentrant retirement already decided the old owner's lifetime.
        BooleanSupplier basisNative = basisSnapshot != null && basisGeneration == coverBasisGeneration
                && ownsCoverScope() && source.snapshot == basisSnapshot && admitted == basisSnapshot
                ? previous.playback.retiredForegroundBasisNative() : null;
        Object basis = basisNative == null ? null : previous.playback.takeRetiredForegroundBasis();

        // The producer is already revoked. Now retire the whole session and
        // discard its frame. Nothing from it grants input or media authority.
        slot = null;
        clearDeadline(previous);
        view.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        boolean backdrop = currentSource() && mayKeepPassiveBackdrop();
        if (!backdrop) view.setVisibility(View.INVISIBLE); // Real Pause keeps its existing cleanup order.
        boolean released = releasePlayback(previous);
        if (released && basis != null && slot == null && basisGeneration == coverBasisGeneration
                && ownsCoverScope() && source.snapshot == basisSnapshot && admitted == basisSnapshot
                && view.getParent() == mount && basisNative.getAsBoolean()
                && (!backdrop || nativeLease.getAsBoolean())) {
            coverBasis = basis;
            coverBasisSnapshot = basisSnapshot;
        }
        if (backdrop && released && slot == null && basisGeneration == coverBasisGeneration
                && currentSource() && mayKeepPassiveBackdrop() && nativeLease.getAsBoolean()) {
            passiveView = view;
            passiveNative = nativeLease;
        } else {
            if (backdrop) view.setVisibility(View.INVISIBLE);
            if (view.getParent() == mount) mount.removeView(view);
            if (slot == null) unavailable.setVisibility(View.VISIBLE);
        }
        return true;
    }

    private void clearPassiveBackdrop() {
        View previous = passiveView;
        passiveView = null;
        passiveNative = null;
        if (previous == null) return;
        previous.setVisibility(View.INVISIBLE);
        if (previous.getParent() == mount) mount.removeView(previous);
        unavailable.setVisibility(View.VISIBLE);
    }

    private void mountSlot(ClassicReadiness.Prepared binding, Selection change) {
        ClassicReadiness.Snapshot basisSnapshot = coverBasisSnapshot;
        Object basis = change == null && ownsCoverScope() && source.snapshot == basisSnapshot
                ? coverBasis : null;
        clearCoverBasis(); // A failed, covered or changed fresh trial cannot replay it.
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
                    proof -> visible(candidate, proof), () -> mount.post(() -> fail(candidate)), admissionClient,
                    !source.independent);
            candidate.playback.holdPresentation();
            if (basis != null && owns(candidate) && ownsCoverScope()
                    && source.snapshot == basisSnapshot && binding == selected()) {
                candidate.playback.offerForegroundBasis(basis);
            }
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
        admitted = acceptedIdentity();
        clearDeadline(candidate);
        candidate.frame = proof;
        if (change != null && change.appliedRow == ClassicWardrobeEntry.Row.OUTFIT) {
            ClassicReadiness.Snapshot applied = source.snapshot;
            candidate.playback.queuePageOutfitCue(change.base, applied,
                    () -> owns(candidate) && source.snapshot == applied
                            && candidate.frame == proof && proof.getAsBoolean(),
                    () -> returnAfterOutfitCue(change, candidate, proof, applied));
        }
        candidate.playback.acceptPresentation(proof);
        candidate.playback.view.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_AUTO);
        unavailable.setVisibility(View.GONE);
        if (change != null) mount.announceForAccessibility(activity.getString(change.announcement));
        else returnAfterSelectionFailure(candidate, proof);
        if (change != null && (change.appliedRow == ClassicWardrobeEntry.Row.COLOR
                || change.appliedRow == ClassicWardrobeEntry.Row.ASSISTANT || voiceRow(change.appliedRow))) {
            ClassicReadiness.Snapshot applied = source.snapshot;
            // The exact held frame must finish the transaction before a dialog can
            // cover the actual M128 window again. This grants no second trial.
            mount.post(() -> {
                if (owns(candidate) && selection == null && source.snapshot == applied
                        && candidate.frame == proof && proof.getAsBoolean()) {
                    BooleanSupplier reset = positionResetAction();
                    if (change.appliedRow == ClassicWardrobeEntry.Row.COLOR) change.origin.colorApplied(reset);
                    else if (change.appliedRow == ClassicWardrobeEntry.Row.ASSISTANT) {
                        change.origin.roleApplied(reset, change.roleScroll);
                    } else change.origin.voiceApplied(reset);
                }
            });
        }
        releaseRosterWait();
    }

    private void returnAfterOutfitCue(Selection change, Slot candidate, BooleanSupplier proof,
            ClassicReadiness.Snapshot applied) {
        // L3 finishes the child regardless of the optional cue. Keep the dedicated
        // foreground cue audible before returning; never lend an old window its profile.
        mount.post(() -> {
            if (owns(candidate) && selection == null && source.snapshot == applied
                    && candidate.frame == proof && proof.getAsBoolean()) {
                change.origin.outfitApplied(positionResetAction());
            }
        });
    }

    private void returnAfterSelectionFailure(Slot candidate, BooleanSupplier proof) {
        ProfileRecovery recovery = profileRecovery;
        profileRecovery = null;
        if (recovery == null || source.snapshot != recovery.base) return;
        mount.post(() -> {
            if (owns(candidate) && selection == null && source.snapshot == recovery.base
                    && (recovery.fencedTrial == null || recovery.fencedTrial.isLatestSelection())
                    && candidate.frame == proof && proof.getAsBoolean()) {
                BooleanSupplier reset = positionResetAction();
                if (recovery.row == ClassicWardrobeEntry.Row.COLOR) recovery.origin.colorApplyFailed(reset);
                else if (recovery.row == ClassicWardrobeEntry.Row.ASSISTANT) {
                    recovery.origin.roleApplyFailed(reset, recovery.rosterScroll);
                } else if (voiceRow(recovery.row)) recovery.origin.voiceApplyFailed(reset);
                else recovery.origin.outfitApplyFailed(reset);
            }
        });
    }

    private static boolean fencedFailureRow(ClassicWardrobeEntry.Row row) {
        return row == ClassicWardrobeEntry.Row.ASSISTANT || voiceRow(row);
    }

    private void rememberFailedProfile(Slot candidate, Selection rejected) {
        if (candidate != null && owns(candidate) && candidate.change == rejected
                && rejected == selection && rejected.returned && source.snapshot == rejected.base
                && (rejected.appliedRow == ClassicWardrobeEntry.Row.OUTFIT
                    || rejected.appliedRow == ClassicWardrobeEntry.Row.COLOR
                    || (fencedFailureRow(rejected.appliedRow) && rejected.trial != null
                        && rejected.trial.canRecoverFailure()))) {
            // Retain the visit and its applicable transaction fence, never the rejected renderer.
            profileRecovery = new ProfileRecovery(rejected);
        }
    }

    private void fail(Slot candidate) {
        if (slot != candidate) return;
        if (candidate.change != null) {
            Selection rejected = candidate.change;
            rememberFailedProfile(candidate, rejected);
            cancelSelection(rejected, true);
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
        if (previous.playback == null) {
            releaseRosterWait();
            return;
        }
        View view = previous.playback.view;
        view.setVisibility(View.INVISIBLE);
        try {
            releasePlayback(previous);
        } finally {
            if (view.getParent() == mount) mount.removeView(view);
            releaseRosterWait();
        }
    }

    private static boolean releasePlayback(Slot previous) {
        try {
            try {
                previous.playback.session.pause();
            } finally {
                previous.playback.session.release();
            }
            return true;
        } catch (RuntimeException | LinkageError ignored) {
            // Attachment authority was already retired; do not display a failed release.
            return false;
        }
    }
}
