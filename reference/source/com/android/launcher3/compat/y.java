package com.android.launcher3.compat;

/* compiled from: WallpaperColorsCompat.java */
/* loaded from: classes.dex */
public class y {
    public static final int SW = 1;
    public static final int SX = 2;
    private final int SY;
    private final int SZ;
    private final int Ta;
    private final int Tb;

    public y(int i, int i2, int i3, int i4) {
        this.SY = i;
        this.SZ = i2;
        this.Ta = i3;
        this.Tb = i4;
    }

    public int getPrimaryColor() {
        return this.SY;
    }

    public int pa() {
        return this.SZ;
    }

    public int pb() {
        return this.Ta;
    }

    public int pc() {
        return this.Tb;
    }
}
