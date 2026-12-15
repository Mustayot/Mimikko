package org.mimikko.launcher.companion;

import java.io.IOException;

/** Private review cases; never used by the regular launcher. */
enum VisualProbePhase {
    SHAPE(false, false, false),
    SHAPE_CLEAR(true, false, false),
    PHYSICS_REFERENCE(false, true, false),
    PHYSICS_PULSE(false, true, true),
    PHYSICS_CLEAR(true, true, true);

    final boolean clear, physics, simulate;

    VisualProbePhase(boolean clear, boolean physics, boolean simulate) {
        this.clear = clear;
        this.physics = physics;
        this.simulate = simulate;
    }

    static boolean physicsMode(boolean supplied, String mode) throws IOException {
        if (!supplied) return false;
        if ("physics".equals(mode)) return true;
        throw new IOException("Unsupported private visual mode");
    }

    static int changed(int[] reference, int[] pulse, int[] clear) throws IOException {
        if (reference == null || pulse == null || clear == null || reference.length == 0
                || reference.length != pulse.length || pulse.length != clear.length) {
            throw new IOException("Incomplete physics comparison");
        }
        int changed = 0;
        for (int i = 0; i < reference.length; i++) {
            if (clear[i] != 0) throw new IOException("Cleared physics still wrote pixel data");
            if (reference[i] != pulse[i]) changed++;
        }
        if (changed == 0) throw new IOException("Authored physics did not change presented pixels");
        return changed;
    }
}
