package com.android.launcher3;

/** M268. Keep the two source-over passes separate, including their float truncation. */
final class HomeTint {
    private static final int[] COLORS = {0xffac25, 0x90ea89, 0x333541, 0xabdbff};
    private static final int[] ACCENTS = {0xffffa03b, 0xff21d399, 0xff0c2851, 0xff7ebdff};

    final int mode;
    final float strength;
    final float dim;

    HomeTint(int mode, float strength, float dim) {
        this.mode = mode >= 0 && mode < COLORS.length ? mode : 0;
        this.strength = strength >= 0 && strength <= 1 ? strength : .5f;
        this.dim = dim >= 0 && dim <= 1 ? dim : 0;
    }

    static HomeTint from(Object mode, Object strength, Object dim) {
        return new HomeTint(mode instanceof Integer ? (int) mode : 0,
                strength instanceof Float ? (float) strength : .5f,
                dim instanceof Float ? (float) dim : 0f);
    }

    static float fraction(int progress) {
        return progress / 100f;
    }

    static int progress(float fraction) {
        return (int) (fraction * 100f);
    }

    static int accent(int mode) {
        return ACCENTS[mode];
    }

    int color() {
        return ((int) (strength * 102f) << 24) | COLORS[mode];
    }

    int mask() {
        return (int) (dim * 204f) << 24;
    }
}
