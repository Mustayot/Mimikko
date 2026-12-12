package com.android.launcher3.model;

import android.content.pm.PackageManager;
import android.os.Process;
import android.os.UserHandle;
import com.android.launcher3.LauncherAppWidgetProviderInfo;
import com.android.launcher3.bf;
import com.android.launcher3.y;
import java.text.Collator;

/* compiled from: WidgetItem.java */
/* loaded from: classes.dex */
public class p extends com.android.launcher3.util.b implements Comparable<p> {
    private static UserHandle afe;
    private static Collator aff;
    public final LauncherAppWidgetProviderInfo afg;
    public final com.android.launcher3.compat.q afh;
    public final String label;
    public final int spanX;
    public final int spanY;

    public p(LauncherAppWidgetProviderInfo launcherAppWidgetProviderInfo, PackageManager packageManager, y yVar) {
        super(launcherAppWidgetProviderInfo.provider, launcherAppWidgetProviderInfo.getProfile());
        this.label = bf.b(launcherAppWidgetProviderInfo.getLabel(packageManager));
        this.afg = launcherAppWidgetProviderInfo;
        this.afh = null;
        this.spanX = Math.min(launcherAppWidgetProviderInfo.spanX, yVar.numColumns);
        this.spanY = Math.min(launcherAppWidgetProviderInfo.spanY, yVar.numRows);
    }

    public p(LauncherAppWidgetProviderInfo launcherAppWidgetProviderInfo, PackageManager packageManager, y yVar, UserHandle userHandle) {
        super(launcherAppWidgetProviderInfo.provider, userHandle);
        this.label = bf.b(launcherAppWidgetProviderInfo.getLabel(packageManager));
        this.afg = launcherAppWidgetProviderInfo;
        this.afh = null;
        this.spanX = Math.min(launcherAppWidgetProviderInfo.spanX, yVar.numColumns);
        this.spanY = Math.min(launcherAppWidgetProviderInfo.spanY, yVar.numRows);
    }

    public p(com.android.launcher3.compat.q qVar) {
        super(qVar.getComponent(), qVar.getUser());
        this.label = bf.b(qVar.getLabel());
        this.afg = null;
        this.afh = qVar;
        this.spanY = 1;
        this.spanX = 1;
    }

    @Override // java.lang.Comparable
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(p pVar) {
        if (afe == null) {
            afe = Process.myUserHandle();
            aff = Collator.getInstance();
        }
        boolean z = !afe.equals(this.yl);
        if ((!afe.equals(pVar.yl)) ^ z) {
            return z ? 1 : -1;
        }
        int compare = aff.compare(this.label, pVar.label);
        if (compare != 0) {
            return compare;
        }
        int i = this.spanX * this.spanY;
        int i2 = pVar.spanX * pVar.spanY;
        if (i == i2) {
            return Integer.compare(this.spanY, pVar.spanY);
        }
        return Integer.compare(i, i2);
    }

    @Override // com.android.launcher3.util.b
    public boolean equals(Object obj) {
        return super.equals(obj);
    }
}
