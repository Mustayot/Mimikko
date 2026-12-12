package com.android.launcher3.folder;

import com.android.launcher3.folder.FolderIcon;

/* compiled from: GridFolderIconLayoutRule.java */
/* loaded from: classes.dex */
public class e implements FolderIcon.a {
    static final int XP = 9;
    static final int aao = 3;
    static final int aap = 3;
    private float XY;
    private float XZ;
    private int aaq;
    private int aar;
    private float aas;
    private float mIconScale;
    private boolean mIsRtl;

    @Override // com.android.launcher3.folder.FolderIcon.a
    public int pS() {
        return 9;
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
        return 0;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public int pW() {
        return 0;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public void a(int i, float f, int i2, int i3, boolean z) {
        this.XY = i - (i2 * 2);
        this.XZ = f;
        this.mIsRtl = z;
        this.aaq = i2;
        this.aar = i3;
        this.aas = ((this.XY - (i3 * 2)) * 1.0f) / 3.0f;
        this.mIconScale = this.aas / f;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public g a(int i, int i2, g gVar) {
        float f = this.aaq + ((i % 3) * (this.aas + this.aar));
        float f2 = this.aaq + ((i / 3) * (this.aas + this.aar));
        float J = J(i, i2);
        if (gVar == null) {
            return new g(f, f2, J, 0.0f);
        }
        gVar.d(f, f2, J);
        return gVar;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public float J(int i, int i2) {
        return this.mIconScale;
    }

    @Override // com.android.launcher3.folder.FolderIcon.a
    public float pR() {
        return this.XZ;
    }
}
