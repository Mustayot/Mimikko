package com.android.launcher3;

/* compiled from: WallpaperPartMode.java */
/* loaded from: classes.dex */
public class bg {
    private boolean JH;
    private boolean JI;

    public bg(boolean z, boolean z2) {
        this.JH = z;
        this.JI = z2;
    }

    public boolean my() {
        return this.JH;
    }

    public boolean mz() {
        return this.JI;
    }

    public String toString() {
        return "WallpaperPartMode{mIsStatusBarDarkMode=" + this.JH + ", mIsTopMenuBarDarkMode=" + this.JI + '}';
    }

    public static bg mA() {
        return new bg(true, true);
    }
}
