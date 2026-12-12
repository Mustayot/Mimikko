package com.android.launcher3.folder;

import com.android.launcher3.q;
import com.android.launcher3.y;

/* compiled from: FolderIconPreviewVerifier.java */
/* loaded from: classes.dex */
public class c {
    private final int ZL;
    private final int ZM;
    private final int ZN;
    private int ZP;
    private final int[] ZO = new int[2];
    private boolean ZQ = false;

    public boolean K(int i, int i2) {
        return i2 < 9;
    }

    public c(y yVar) {
        this.ZL = yVar.numFolderColumns;
        this.ZM = yVar.numFolderRows;
        this.ZN = this.ZL * this.ZM;
    }

    public void b(q qVar) {
        int size = qVar.wW.size();
        FolderPagedView.a(size, 0, 0, this.ZL, this.ZM, this.ZN, this.ZO);
        this.ZP = this.ZO[0];
        this.ZQ = size > 9;
    }

    public boolean bi(int i) {
        return K(0, i);
    }
}
