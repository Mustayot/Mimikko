package com.android.launcher3.folder;

import com.android.launcher3.folder.FolderIcon;

/* compiled from: StackFolderIconLayoutRule.java */
/* loaded from: classes.dex */
public class i implements FolderIcon.a {
    static final int XP = 3;
    private static final float abG = 0.35f;
    private static final float abH = 0.18f;
    private float Ya;
    private int abI;
    private int abJ;
    private float abK;

    @Override // com.android.launcher3.folder.FolderIcon.a
    public float J(int i, int i2) {
        return 1.0f - ((1.0f - ((((3 - i) - 1) * 1.0f) / 2.0f)) * abG);
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public int pS() {
        return 3;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public boolean pT() {
        return false;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public boolean pU() {
        return false;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public void a(int i, float f, int i2, int i3, boolean z) {
        this.abJ = i;
        this.Ya = (((int) ((this.abJ / 2) * 1.8f)) * 1.0f) / ((int) (1.1800001f * f));
        this.abI = (int) (f * this.Ya);
        this.abK = this.abI * abH;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public g a(int i, int i2, g gVar) {
        float J = J(i, i2);
        float f = 1.0f - ((((3 - i) - 1) * 1.0f) / 2.0f);
        float f2 = this.abI * J;
        float f3 = this.abJ - (((this.abK * f) + f2) + ((1.0f - J) * this.abI));
        float f4 = (this.abJ - f2) / 2.0f;
        float f5 = this.Ya * J;
        float f6 = (f * 80.0f) / 255.0f;
        if (gVar == null) {
            return new g(f4, f3, f5, f6);
        }
        gVar.d(f4, f3, f5);
        gVar.abn = f6;
        return gVar;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public float pR() {
        return this.abI;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public int pV() {
        throw new RuntimeException("hasEnterExitIndices not supported");
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public int pW() {
        throw new RuntimeException("hasEnterExitIndices not supported");
    }
}
