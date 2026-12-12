package com.android.launcher3.util;

import android.view.Window;
import com.android.launcher3.bf;

/* compiled from: SystemUiController.java */
/* loaded from: classes.dex */
public class aa {
    public static final int ani = 0;
    public static final int anj = 1;
    public static final int ank = 2;
    public static final int anl = 3;
    public static final int anm = 1;
    public static final int ann = 2;
    public static final int ano = 4;
    public static final int anp = 8;
    private final int[] anq = new int[4];
    private final Window mWindow;

    public aa(Window window) {
        this.mWindow = window;
    }

    public void e(int i, boolean z) {
        X(i, z ? 5 : 10);
    }

    public void X(int i, int i2) {
        if (this.anq[i] == i2) {
            return;
        }
        this.anq[i] = i2;
        int systemUiVisibility = this.mWindow.getDecorView().getSystemUiVisibility();
        int i3 = systemUiVisibility;
        for (int i4 : this.anq) {
            if (bf.Jq) {
                if ((i4 & 1) != 0) {
                    i3 |= 16;
                } else if ((i4 & 2) != 0) {
                    i3 &= -17;
                }
            }
            if ((i4 & 4) != 0) {
                i3 |= 8192;
            } else if ((i4 & 8) != 0) {
                i3 &= -8193;
            }
        }
        if (i3 != systemUiVisibility) {
            this.mWindow.getDecorView().setSystemUiVisibility(i3);
        }
    }
}
