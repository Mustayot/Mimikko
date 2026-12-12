package com.android.launcher3;

import com.android.launcher3.Workspace;

/* compiled from: TransitionStates.java */
/* loaded from: classes.dex */
public class be {
    public final boolean IJ;
    public final boolean IK;
    public final boolean IL;
    public final boolean IM;
    public final boolean IP;
    public final boolean IQ;
    public final boolean IR;
    public final boolean IT;
    public final boolean IU;
    public final boolean IV;
    public final boolean IW;
    public final boolean IX;
    public final boolean IY;
    public final boolean IZ;
    public final boolean Ja;
    public final boolean Jb;
    public final boolean Jc;
    public final boolean Jd;
    public final boolean Je;

    public be(Workspace.State state, Workspace.State state2) {
        boolean z = false;
        this.IJ = state == Workspace.State.NORMAL;
        this.IK = state == Workspace.State.SPRING_LOADED;
        this.IL = state == Workspace.State.NORMAL_HIDDEN;
        this.IM = state == Workspace.State.OVERVIEW_HIDDEN;
        this.IP = state == Workspace.State.OVERVIEW;
        this.IQ = state == Workspace.State.NORMAL_REALLY_HIDDEN;
        this.IR = state2 == Workspace.State.NORMAL;
        this.IT = state2 == Workspace.State.SPRING_LOADED;
        this.IU = state2 == Workspace.State.NORMAL_HIDDEN;
        this.IV = state2 == Workspace.State.OVERVIEW_HIDDEN;
        this.IW = state2 == Workspace.State.OVERVIEW;
        this.IX = state2 == Workspace.State.NORMAL_REALLY_HIDDEN;
        this.Jb = this.IJ && this.IW;
        this.IY = this.IJ && this.IU;
        this.Jc = this.IP && this.IR;
        this.IZ = this.IP && this.IV;
        this.Ja = this.IL && this.IR;
        this.Jd = this.IK && this.IX;
        if (this.IQ && this.IT) {
            z = true;
        }
        this.Je = z;
    }
}
