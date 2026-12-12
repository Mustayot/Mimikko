package com.android.launcher3.widget;

import com.android.launcher3.model.l;
import com.android.launcher3.model.p;
import java.util.List;

/* compiled from: WidgetListRowEntry.java */
/* loaded from: classes.dex */
public class f {
    public final l apd;
    public final List<p> ape;
    public String apf;

    public f(l lVar, List<p> list) {
        this.apd = lVar;
        this.ape = list;
    }

    public String toString() {
        return this.apd.packageName + ":" + this.ape.size();
    }
}
