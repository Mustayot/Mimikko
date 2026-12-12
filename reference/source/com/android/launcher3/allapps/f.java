package com.android.launcher3.allapps;

import android.content.Context;
import android.os.Process;
import android.os.UserHandle;
import com.android.launcher3.compat.s;
import com.android.launcher3.util.l;
import java.util.Comparator;

/* compiled from: AppInfoComparator.java */
/* loaded from: classes.dex */
public class f implements Comparator<com.android.launcher3.e> {
    private final s xn;
    private final UserHandle mMyUser = Process.myUserHandle();
    private final l Qy = new l();

    public f(Context context) {
        this.xn = s.ap(context);
    }

    @Override // java.util.Comparator
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compare(com.android.launcher3.e eVar, com.android.launcher3.e eVar2) {
        int compare = this.Qy.compare(eVar.title.toString(), eVar2.title.toString());
        if (compare != 0) {
            return compare;
        }
        int compareTo = eVar.componentName.compareTo(eVar2.componentName);
        if (compareTo != 0) {
            return compareTo;
        }
        if (this.mMyUser.equals(eVar.yl)) {
            return -1;
        }
        return Long.valueOf(this.xn.getSerialNumberForUser(eVar.yl)).compareTo(Long.valueOf(this.xn.getSerialNumberForUser(eVar2.yl)));
    }
}
