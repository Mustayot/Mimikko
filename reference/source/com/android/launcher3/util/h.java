package com.android.launcher3.util;

import android.graphics.Rect;
import java.lang.reflect.Array;

/* compiled from: GridOccupancy.java */
/* loaded from: classes.dex */
public class h {
    public final boolean[][] amu;
    private final int sn;
    private final int so;

    public h(int i, int i2) {
        this.sn = i;
        this.so = i2;
        this.amu = (boolean[][]) Array.newInstance((Class<?>) boolean.class, i, i2);
    }

    public boolean b(int[] iArr, int i, int i2) {
        int i3 = 0;
        while (true) {
            int i4 = i3 + i2;
            if (i4 > this.so) {
                return false;
            }
            int i5 = 0;
            while (true) {
                int i6 = i5 + i;
                if (i6 <= this.sn) {
                    boolean z = !this.amu[i5][i3];
                    int i7 = i5;
                    while (true) {
                        if (i7 >= i6) {
                            break;
                        }
                        boolean z2 = z;
                        for (int i8 = i3; i8 < i4; i8++) {
                            z2 = z2 && !this.amu[i7][i8];
                            if (!z2) {
                                z = z2;
                                break;
                            }
                        }
                        i7++;
                        z = z2;
                    }
                    if (z) {
                        iArr[0] = i5;
                        iArr[1] = i3;
                        return true;
                    }
                    i5++;
                }
            }
            i3++;
        }
    }

    public void a(h hVar) {
        for (int i = 0; i < this.sn; i++) {
            for (int i2 = 0; i2 < this.so; i2++) {
                hVar.amu[i][i2] = this.amu[i][i2];
            }
        }
    }

    public boolean b(int i, int i2, int i3, int i4) {
        int i5 = (i3 + i) - 1;
        int i6 = (i4 + i2) - 1;
        if (i < 0 || i2 < 0 || i5 >= this.sn || i6 >= this.so) {
            return false;
        }
        while (i <= i5) {
            for (int i7 = i2; i7 <= i6; i7++) {
                if (this.amu[i][i7]) {
                    return false;
                }
            }
            i++;
        }
        return true;
    }

    public void a(int i, int i2, int i3, int i4, boolean z) {
        if (i < 0 || i2 < 0) {
            return;
        }
        for (int i5 = i; i5 < i + i3 && i5 < this.sn; i5++) {
            for (int i6 = i2; i6 < i2 + i4 && i6 < this.so; i6++) {
                this.amu[i5][i6] = z;
            }
        }
    }

    public void a(Rect rect, boolean z) {
        a(rect.left, rect.top, rect.width(), rect.height(), z);
    }

    public void a(a aVar, boolean z) {
        a(aVar.tN, aVar.tO, aVar.spanX, aVar.spanY, z);
    }

    public void b(com.android.launcher3.aa aaVar, boolean z) {
        a(aaVar.tN, aaVar.tO, aaVar.spanX, aaVar.spanY, z);
    }

    public void clear() {
        a(0, 0, this.sn, this.so, false);
    }

    public int W(int i, int i2) {
        int i3 = 0;
        int i4 = 0;
        while (true) {
            int i5 = i3 + i2;
            if (i5 > this.so) {
                return i4;
            }
            int i6 = i4;
            int i7 = 0;
            while (true) {
                int i8 = i7 + i;
                if (i8 <= this.sn) {
                    boolean z = !this.amu[i7][i3];
                    int i9 = i7;
                    while (true) {
                        if (i9 >= i8) {
                            break;
                        }
                        boolean z2 = z;
                        for (int i10 = i3; i10 < i5; i10++) {
                            z2 = z2 && !this.amu[i9][i10];
                            if (!z2) {
                                z = z2;
                                break;
                            }
                        }
                        i9++;
                        z = z2;
                    }
                    if (z) {
                        i6++;
                    }
                    i7++;
                }
            }
            i3++;
            i4 = i6;
        }
    }
}
