package com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets;

import android.content.ComponentName;
import com.android.launcher3.af;
import com.android.launcher3.al;

/* compiled from: MimikkoSpecLauncherAppWidgetInfo.java */
/* loaded from: classes2.dex */
public class b extends af {
    public static final int css = 1;
    private static final int cst = -1001;
    public static final int csu = 1001;
    public static final int csv = 1002;
    public int csw;
    public String csx;
    public boolean csy;

    public b(ComponentName componentName) {
        super(-1001, componentName);
        this.ze = al.d.EE;
    }

    public b(ComponentName componentName, int i) {
        super(-1001, componentName);
        this.ze = i;
        this.csy = a.alW().c(componentName);
    }

    @Override // com.android.launcher3.af, com.android.launcher3.aa
    public void a(com.android.launcher3.util.d dVar) {
        super.a(dVar);
        dVar.y(al.d.EL, this.csx);
    }
}
