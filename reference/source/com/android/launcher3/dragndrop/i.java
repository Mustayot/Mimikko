package com.android.launcher3.dragndrop;

import com.android.launcher3.CellLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.Workspace;
import com.android.launcher3.aq;

/* compiled from: SpringLoadedDragController.java */
/* loaded from: classes.dex */
public class i implements aq {
    final long WT = 500;
    final long WU = 950;
    com.android.launcher3.a WV = new com.android.launcher3.a();
    private CellLayout WW;
    private Launcher pD;

    public i(Launcher launcher) {
        this.pD = launcher;
        this.WV.a(this);
    }

    public void cancel() {
        this.WV.gF();
    }

    public void f(CellLayout cellLayout) {
        this.WV.gF();
        this.WV.o(cellLayout == null ? 950L : 500L);
        this.WW = cellLayout;
    }

    @Override // com.android.launcher3.aq
    public void a(com.android.launcher3.a aVar) {
        if (this.WW != null) {
            Workspace jt = this.pD.jt();
            int indexOfChild = jt.indexOfChild(this.WW);
            if (indexOfChild != jt.getCurrentPage()) {
                jt.ar(indexOfChild);
                return;
            }
            return;
        }
        this.pD.jC().pk();
    }
}
