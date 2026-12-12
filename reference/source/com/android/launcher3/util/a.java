package com.android.launcher3.util;

/* compiled from: CellAndSpan.java */
/* loaded from: classes.dex */
public class a {
    public int spanX;
    public int spanY;
    public int tN;
    public int tO;

    public a() {
        this.tN = -1;
        this.tO = -1;
        this.spanX = 1;
        this.spanY = 1;
    }

    public void a(a aVar) {
        this.tN = aVar.tN;
        this.tO = aVar.tO;
        this.spanX = aVar.spanX;
        this.spanY = aVar.spanY;
    }

    public a(int i, int i2, int i3, int i4) {
        this.tN = -1;
        this.tO = -1;
        this.spanX = 1;
        this.spanY = 1;
        this.tN = i;
        this.tO = i2;
        this.spanX = i3;
        this.spanY = i4;
    }

    public String toString() {
        return "(" + this.tN + ", " + this.tO + ": " + this.spanX + ", " + this.spanY + ")";
    }
}
