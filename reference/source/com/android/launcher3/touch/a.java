package com.android.launcher3.touch;

/* compiled from: OverScroll.java */
/* loaded from: classes.dex */
public class a {
    private static final float ake = 0.07f;

    private static float W(float f) {
        float f2 = f - 1.0f;
        return (f2 * f2 * f2) + 1.0f;
    }

    public static int i(float f, int i) {
        if (Float.compare(f, 0.0f) == 0) {
            return 0;
        }
        float f2 = i;
        float f3 = f / f2;
        float abs = (f3 / Math.abs(f3)) * W(Math.abs(f3));
        if (Math.abs(abs) >= 1.0f) {
            abs /= Math.abs(abs);
        }
        return Math.round(abs * ake * f2);
    }
}
