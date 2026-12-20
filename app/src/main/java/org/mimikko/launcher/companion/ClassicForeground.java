package org.mimikko.launcher.companion;

import android.app.Activity;
import android.content.SharedPreferences;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;

import com.android.launcher3.R;

import java.util.UUID;
import java.util.function.BooleanSupplier;

/** One scoped M128 foreground attachment. Never prepares, selects, or borrows a Home view. */
public final class ClassicForeground implements View.OnAttachStateChangeListener,
        ViewTreeObserver.OnPreDrawListener {
    private static final class Offer {
        final String token = UUID.randomUUID().toString();
        final ClassicReadiness.Snapshot snapshot;
        Offer(ClassicReadiness.Snapshot snapshot) { this.snapshot = snapshot; }
    }

    // Main-thread, process-local capability. A restored Activity cannot reload material.
    private static Offer last;

    public static String offer(Activity home) {
        View bound = home.findViewById(R.id.classic_home_companion);
        ClassicReadiness.Snapshot snapshot = bound instanceof HomeCompanion && home.hasWindowFocus()
                ? ((HomeCompanion) bound).presentedForegroundRole() : null;
        if (snapshot == null) return null;
        if (last != null && last.snapshot == snapshot) return last.token;
        last = new Offer(snapshot);
        return last.token;
    }

    public static void revoke(String token) {
        if (last != null && last.token.equals(token)) last = null;
    }

    private static final class Slot {
        ClassicHomePlayback playback;
        Runnable deadline;
        BooleanSupplier frame;
    }

    private final Activity activity;
    private final FrameLayout mount;
    private final View unavailable;
    private final Offer source;
    private final SharedPreferences settings;
    private ViewTreeObserver observer;
    private Slot slot;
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
            mount.addOnAttachStateChangeListener(this);
            if (mount.isAttachedToWindow()) onViewAttachedToWindow(mount);
        }
    }

    /** M128's M122 child may read the accepted Home role, not borrow its chooser. */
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
            @Override public boolean openAppearance(Row row, Owner owner) { return false; }
            @Override public void closeAppearance(Owner owner) {}
        };
    }

    /** Capture a reset only from the live admitted surface before opening the profile. */
    public Runnable positionResetAction() {
        Slot current = slot;
        if (current == null || current.frame == null || !owns(current) || !current.frame.getAsBoolean()) {
            return null;
        }
        Runnable reset = current.playback.foregroundPositionReset();
        if (reset == null) return null;
        return () -> {
            // The original covered view stayed registered. A retired or replaced role cannot
            // receive this action, even though the previous surface no longer draws.
            if (!failed && currentSource()) reset.run();
        };
    }

    private ClassicWardrobe.Binding profileBinding() {
        // The child dialog covers this Activity; focus loss retires the GL window, not
        // the admitted role. Stop/detach/destroy and an obsolete snapshot still retire it.
        return currentSource() ? source.snapshot.wardrobe() : null;
    }

    public void start() { started = true; update(); }
    public void resume() { resumed = true; update(); }
    public void focus(boolean windowFocused) { focused = windowFocused; update(); }
    public void pause() { resumed = false; stopSlot(); }
    public void stop() { started = false; stopSlot(); }

    public void destroy() {
        closed = true;
        stopSlot();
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
        stopSlot();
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
            lost.playback.view.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
            unavailable.setVisibility(View.VISIBLE);
            awaitFrame(lost);
        }
        return true;
    }

    private boolean window() {
        return !failed && focused && activity.hasWindowFocus() && currentSource();
    }

    private boolean currentSource() {
        return !closed && started && resumed && observer != null && !activity.isFinishing()
                && !activity.isDestroyed() && mount.isAttachedToWindow()
                && source != null && source == last && source.snapshot == ClassicReadiness.current()
                && CompanionDisplayControls.showsCharacter(settings);
    }

    private boolean owns(Slot candidate) { return slot == candidate && window(); }

    private void update() {
        if (!window()) {
            stopSlot();
        } else if (slot == null) {
            mountSlot();
        }
    }

    private void mountSlot() {
        Slot candidate = new Slot();
        slot = candidate;
        ClassicHomePlayback.PreparedSurface surface = null;
        boolean ownedSurface = false;
        try {
            ClassicReadiness.Prepared binding = source.snapshot.prepared;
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
                    binding.l3Activities(), () -> owns(candidate), () -> owns(candidate) && CompanionDisplayControls.allowsTouch(settings),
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
        clearDeadline(candidate);
        candidate.frame = proof;
        candidate.playback.acceptPresentation(proof);
        candidate.playback.view.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_AUTO);
        unavailable.setVisibility(View.GONE);
    }

    private void fail(Slot candidate) {
        if (slot != candidate) return;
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
