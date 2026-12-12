package com.mimikko.mimikkoui.launcher3.views;

/* compiled from: OverScrollHelper.java */
/* loaded from: classes2.dex */
public class a {
    private static final float ake = 0.07f;

    private static float W(float f) {
        float f2 = f - 1.0f;
        return (f2 * f2 * f2) + 1.0f;
    }

    public static int b(float f, int i, float f2) {
        if (Float.compare(f, 0.0f) == 0) {
            return 0;
        }
        float f3 = f / i;
        float abs = (f3 / Math.abs(f3)) * W(Math.abs(f3));
        if (Math.abs(abs) >= 1.0f) {
            abs /= Math.abs(abs);
        }
        return Math.round(f2 * abs);
    }

    public static int i(float f, int i) {
        return b(f, i, i * ake);
    }
}
