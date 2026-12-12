package com.android.launcher3.folder;

import com.android.launcher3.folder.FolderIcon;

/* compiled from: ClippedFolderIconLayoutRule.java */
/* loaded from: classes.dex */
public class a implements FolderIcon.a {
    static final int XP = 4;
    private static final int XQ = 2;
    private static final float XR = 0.48f;
    private static final float XS = 0.58f;
    private static final float XT = 0.15f;
    private static final float XU = 1.33f;
    private static final int XV = -2;
    private static final int XW = -3;
    private float[] XX = new float[2];
    private float XY;
    private float XZ;
    private float Ya;
    private boolean mIsRtl;
    private float mRadius;

    @Override // com.android.launcher3.folder.FolderIcon.a
    public int pS() {
        return 4;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public boolean pT() {
        return true;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public boolean pU() {
        return true;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public int pV() {
        return -2;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public int pW() {
        return -3;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public void a(int i, float f, int i2, int i3, boolean z) {
        float f2 = i;
        this.XY = f2;
        this.mRadius = (XU * f2) / 2.0f;
        this.XZ = f;
        this.mIsRtl = z;
        this.Ya = f2 / (f * 1.0f);
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public g a(int i, int i2, g gVar) {
        float J = J(i, i2);
        if (i == pV()) {
            a(0, 2, this.XX);
        } else if (i == pW()) {
            a(1, 2, this.XX);
        } else if (i >= 4) {
            float[] fArr = this.XX;
            float[] fArr2 = this.XX;
            float f = (this.XY / 2.0f) - ((this.XZ * J) / 2.0f);
            fArr2[1] = f;
            fArr[0] = f;
        } else {
            b(i, i2, this.XX);
        }
        float f2 = this.XX[0];
        float f3 = this.XX[1];
        if (gVar == null) {
            return new g(f2, f3, J, 0.0f);
        }
        gVar.d(f2, f3, J);
        gVar.abn = 0.0f;
        return gVar;
    }

    private void a(int i, int i2, float[] fArr) {
        b(0, 4, fArr);
        float f = fArr[0];
        float f2 = fArr[1];
        b(3, 4, fArr);
        float f3 = fArr[0] - f;
        float f4 = fArr[1] - f2;
        fArr[0] = f + (i2 * f3);
        fArr[1] = f2 + (i * f4);
    }

    private void b(int i, int i2, float[] fArr) {
        int max = Math.max(i2, 2);
        double d = 0.0d;
        double d2 = this.mIsRtl ? 0.0d : 3.141592653589793d;
        int i3 = this.mIsRtl ? 1 : -1;
        int i4 = 3;
        if (max == 3) {
            d = 0.5235987755982988d;
        } else if (max == 4) {
            d = 0.7853981633974483d;
        }
        double d3 = i3;
        Double.isNaN(d3);
        double d4 = d2 + (d * d3);
        if (max == 4 && i == 3) {
            i4 = 2;
        } else if (max != 4 || i != 2) {
            i4 = i;
        }
        float f = this.mRadius * ((((max - 2) * XT) / 2.0f) + 1.0f);
        double d5 = i4;
        double d6 = max;
        Double.isNaN(d6);
        Double.isNaN(d5);
        Double.isNaN(d3);
        double d7 = d4 + (d5 * (6.283185307179586d / d6) * d3);
        float J = (this.XZ * J(i4, max)) / 2.0f;
        float f2 = this.XY / 2.0f;
        double d8 = f;
        double cos = Math.cos(d7);
        Double.isNaN(d8);
        fArr[0] = (f2 + ((float) ((d8 * cos) / 2.0d))) - J;
        float f3 = this.XY / 2.0f;
        double d9 = -f;
        double sin = Math.sin(d7);
        Double.isNaN(d9);
        fArr[1] = (f3 + ((float) ((d9 * sin) / 2.0d))) - J;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public float J(int i, int i2) {
        return (i2 <= 2 ? XS : i2 == 3 ? 0.53f : XR) * this.Ya;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public float pR() {
        return this.XZ;
    }
}
