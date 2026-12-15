package org.mimikko.launcher.companion;

import android.view.View;

/** Standalone smoke replaces only the Launcher3 UI bridge; no product source set contains this. */
final class ClassicHomePlayback {
    interface PreparedSurface extends ClassicPerformer.Surface {
        void bind(ClassicHomePlayback playback);
        View view();
        ClassicPack pack();
        void holdPresentation(boolean hold);
    }

    private final ClassicPerformer performer;

    ClassicHomePlayback(ClassicPerformer performer) { this.performer = performer; }

    boolean touchable() { return performer.canDispatch(); }

    boolean hit(ClassicPerformer.Presentation shown, int gesture, float x, float y) {
        return performer.hit(shown, gesture, x, y);
    }

    void hold() {}
}
