package com.android.launcher3;

/** L3 bdt.np / nq: rotate first, then mirror the horizontal coordinate of the result. */
enum PhotoOrientation {
    NORMAL(0, false), MIRROR(0, true), HALF(180, false), FLIP(180, true),
    TRANSPOSE(90, true), RIGHT(90, false), TRANSVERSE(270, true), LEFT(270, false);

    final int degrees;
    final boolean mirrorX;

    PhotoOrientation(int degrees, boolean mirrorX) {
        this.degrees = degrees;
        this.mirrorX = mirrorX;
    }

    static PhotoOrientation fromExif(int orientation) {
        switch (orientation) {
            case 2: return MIRROR;
            case 3: return HALF;
            case 4: return FLIP;
            case 5: return TRANSPOSE;
            case 6: return RIGHT;
            case 7: return TRANSVERSE;
            case 8: return LEFT;
            default: return NORMAL;
        }
    }
}
