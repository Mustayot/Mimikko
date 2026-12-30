package org.mimikko.launcher.companion;

import android.view.MotionEvent;
import android.view.View;

import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Standalone smoke replaces only the Launcher3 UI bridge; no product source set contains this. */
final class ClassicHomePlayback {
    interface PreparedSurface extends ClassicPerformer.Surface {
        void bind(ClassicHomePlayback playback);
        View view();
        ClassicPack pack();
        default Runnable foregroundPositionReset() { return null; }
        default BooleanSupplier retireForPassiveBackdrop() { return null; }
        default Object takeRetiredForegroundBasis() { return null; }
        default BooleanSupplier retiredForegroundBasisNative() { return null; }
        default void offerForegroundBasis(Object basis) {}
        void holdPresentation();
        void acceptPresentation(BooleanSupplier presented);
        void setWorkspaceWindowListener(Consumer<BooleanSupplier> listener);
        void setWorkspaceTouchObserved(boolean observed);
        default boolean permitsWorkspacePlacement() { return false; }
        default boolean beginWorkspacePlacement(MotionEvent event) { return false; }
        void observeWorkspaceTouch(MotionEvent localEvent);
        void cancelWorkspaceTouch();
    }

    private final ClassicPerformer performer;

    ClassicHomePlayback(ClassicPerformer performer) { this.performer = performer; }

    boolean touchable() { return performer.canDispatch(); }
    boolean canTrackPose() { return touchable(); }
    boolean ownsResize(ClassicPerformer.Presentation expected) { return false; } // No ordinary activity owner.
    boolean isForegroundPage() { return false; }
    boolean usesL3Activities() { return false; }
    boolean canCarryForegroundBasis() { return false; } // Standalone smoke has no admitted ordinary cover.

    boolean hit(ClassicGesture.Hit input) {
        return performer.hit(input);
    }

    void nativeViewResumed() {}

    void homeOutfitFrame(BooleanSupplier window) {}
    void activityFrame(BooleanSupplier window, boolean unmasked) {} // This smoke never installs Android activity inputs.

    ClassicShake.Tilt tilt() { return null; }

    void stopActivities() {}

    void hold() {}
}
