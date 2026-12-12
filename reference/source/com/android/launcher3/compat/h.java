package com.android.launcher3.compat;

import android.annotation.TargetApi;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import com.android.launcher3.ad;
import java.util.List;

/* compiled from: LauncherActivityInfoCompatVL.java */
@TargetApi(21)
/* loaded from: classes.dex */
public class h extends f {
    private PackageManager Sp;
    private LauncherActivityInfo Sq;

    h(LauncherActivityInfo launcherActivityInfo, PackageManager packageManager) {
        this.Sq = launcherActivityInfo;
        this.Sp = packageManager;
    }

    @Override // com.android.launcher3.compat.f, def.bet
    public ComponentName getComponentName() {
        return this.Sq.getComponentName();
    }

    @Override // com.android.launcher3.compat.f
    public r oL() {
        return r.c(this.Sq.getUser());
    }

    @Override // com.android.launcher3.compat.f
    public CharSequence getLabel() {
        return this.Sq.getLabel();
    }

    public Drawable aV(int i) {
        Intent intent = new Intent();
        intent.setComponent(this.Sq.getComponentName());
        intent.setAction("android.intent.action.MAIN");
        intent.addCategory("android.intent.category.LAUNCHER");
        List<ResolveInfo> queryIntentActivities = this.Sp.queryIntentActivities(intent, 0);
        ResolveInfo resolveInfo = (queryIntentActivities == null || queryIntentActivities.isEmpty()) ? null : queryIntentActivities.get(0);
        if (resolveInfo != null) {
            return resolveInfo.loadIcon(this.Sp);
        }
        return null;
    }

    private void e(Drawable drawable) {
        com.android.launcher3.y kB = ad.kB();
        if (drawable == null || !(drawable instanceof BitmapDrawable) || kB == null) {
            return;
        }
        ((BitmapDrawable) drawable).setTargetDensity(kB.yZ);
    }

    @Override // com.android.launcher3.compat.f
    public Drawable getIcon(int i) {
        Drawable aV = aV(i);
        if (aV == null) {
            aV = this.Sq.getIcon(i);
        }
        if (aV == null) {
            aV = this.Sq.getApplicationInfo().loadIcon(this.Sp);
        }
        e(aV);
        return aV;
    }

    @Override // com.android.launcher3.compat.f
    public ApplicationInfo getApplicationInfo() {
        return this.Sq.getApplicationInfo();
    }

    @Override // com.android.launcher3.compat.f
    public long getFirstInstallTime() {
        return this.Sq.getFirstInstallTime();
    }

    @Override // com.android.launcher3.compat.f, def.bet
    public Drawable getBadgedIcon(int i) {
        return getIcon(i);
    }

    @Override // com.android.launcher3.compat.f
    public LauncherActivityInfo oM() {
        return this.Sq;
    }
}
