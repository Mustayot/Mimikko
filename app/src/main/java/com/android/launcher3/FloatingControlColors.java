package com.android.launcher3;

/** L3 floating control palette (array k) and the two independent backdrop layers. */
final class FloatingControlColors {
    static final int DEFAULT = 0xff313737;
    private static final int[] PALETTE = {
            DEFAULT, 0xffd33931, 0xfff63f3b, 0xfff7657c, 0xffff7547, 0xffff883a,
            0xffffc40e, 0xffcbeb26, 0xff68c917, 0xff14c895, 0xff389ee9, 0xff5179f2,
            0xff7a67ff, 0xffaf71ec, 0xffe571ec, 0xfff99db4, 0xfffe76c8
    };

    private FloatingControlColors() {}

    static int count() {
        return PALETTE.length;
    }

    static int at(int index) {
        return PALETTE[index];
    }

    static int indexOf(int tint) {
        for (int i = 0; i < PALETTE.length; i++) {
            if (PALETTE[i] == tint) return i;
        }
        return -1;
    }

    static int normalize(int tint) {
        return indexOf(tint) < 0 ? DEFAULT : tint;
    }

    static int frame(int tint) {
        return (tint & 0x00ffffff) | 0xcc000000;
    }

    static int center(int tint) {
        // bgr.nV subtracts one packed integer, not independent clamped components.
        return tint - 0x141e00;
    }

    static int text(int tint) {
        int color = center(tint);
        double luminance = 0.2126 * linear((color >>> 16) & 255)
                + 0.7152 * linear((color >>> 8) & 255) + 0.0722 * linear(color & 255);
        return luminance >= Math.sqrt(.0525) - .05 ? 0xff000000 : 0xffffffff;
    }

    private static double linear(int channel) {
        double c = channel / 255.0;
        return c <= .04045 ? c / 12.92 : Math.pow((c + .055) / 1.055, 2.4);
    }
}
