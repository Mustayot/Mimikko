package com.android.launcher3;

import android.appwidget.AppWidgetHostView;
import android.content.ComponentName;
import android.content.Intent;
import android.os.Process;
import com.android.launcher3.al;

/* compiled from: LauncherAppWidgetInfo.java */
/* loaded from: classes.dex */
public class af extends aa {
    public static final int Cc = 0;
    public static final int Cd = 1;
    public static final int Ce = 2;
    public static final int Cf = 4;
    public static final int Cg = 8;
    public static final int Ch = 16;
    public static final int Ci = 32;
    static final int Cj = -100;
    public static final int Ck = 0;
    public static final int NO_ID = -1;
    public int Cl;
    public ComponentName Cm;
    public int Cn;
    public int Co;
    public Intent Cp;
    public com.android.launcher3.model.l Cq;
    private boolean Cr;

    public af(int i, ComponentName componentName) {
        this.Cl = -1;
        this.Co = -1;
        if (i == -100) {
            this.ze = 5;
        } else {
            this.ze = 4;
        }
        this.Cl = i;
        this.Cm = componentName;
        this.spanX = -1;
        this.spanY = -1;
        this.yl = Process.myUserHandle();
        this.Cn = 0;
    }

    public af() {
        this.Cl = -1;
        this.Co = -1;
        this.ze = 4;
    }

    public boolean kM() {
        return this.Cl == -100;
    }

    @Override // com.android.launcher3.aa
    public void a(com.android.launcher3.util.d dVar) {
        super.a(dVar);
        dVar.a(al.d.EH, Integer.valueOf(this.Cl)).y(al.d.EI, this.Cm.flattenToString()).a(al.d.RESTORED, Integer.valueOf(this.Cn)).a(al.b.INTENT, this.Cp);
    }

    void a(Launcher launcher, AppWidgetHostView appWidgetHostView) {
        if (this.Cr) {
            return;
        }
        AppWidgetResizeFrame.a(appWidgetHostView, launcher, this.spanX, this.spanY);
        this.Cr = true;
    }

    @Override // com.android.launcher3.aa
    protected String gH() {
        return super.gH() + " appWidgetId=" + this.Cl;
    }

    public final boolean kN() {
        return (this.Cn & 1) == 0 || (this.Cn & 16) == 16;
    }

    public final boolean ac(int i) {
        return (this.Cn & i) == i;
    }
}
