package com.android.launcher3.widget;

import android.os.Process;
import android.os.UserHandle;
import com.android.launcher3.model.p;
import java.text.Collator;
import java.util.Comparator;

/* compiled from: WidgetItemComparator.java */
/* loaded from: classes.dex */
public class e implements Comparator<p> {
    private final UserHandle apc = Process.myUserHandle();
    private final Collator QS = Collator.getInstance();

    @Override // java.util.Comparator
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compare(p pVar, p pVar2) {
        boolean z = !this.apc.equals(pVar.yl);
        if ((!this.apc.equals(pVar2.yl)) ^ z) {
            return z ? 1 : -1;
        }
        int compare = this.QS.compare(pVar.label, pVar2.label);
        if (compare != 0) {
            return compare;
        }
        int i = pVar.spanX * pVar.spanY;
        int i2 = pVar2.spanX * pVar2.spanY;
        if (i == i2) {
            return Integer.compare(pVar.spanY, pVar2.spanY);
        }
        return Integer.compare(i, i2);
    }
}
