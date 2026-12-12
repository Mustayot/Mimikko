package com.android.launcher3.compat;

import android.R;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;

/* compiled from: LauncherActivityInfoCompatV16.java */
/* loaded from: classes.dex */
public class g extends f {
    private final ResolveInfo Sn;
    private final ActivityInfo So;
    private final PackageManager Sp;
    private final ComponentName mComponentName;

    @Override // com.android.launcher3.compat.f
    public LauncherActivityInfo oM() {
        return null;
    }

    g(Context context, ResolveInfo resolveInfo) {
        this.Sn = resolveInfo;
        this.So = resolveInfo.activityInfo;
        this.mComponentName = new ComponentName(this.So.packageName, this.So.name);
        this.Sp = context.getPackageManager();
    }

    @Override // com.android.launcher3.compat.f, def.bet
    public ComponentName getComponentName() {
        return this.mComponentName;
    }

    @Override // com.android.launcher3.compat.f
    public r oL() {
        return r.oX();
    }

    @Override // com.android.launcher3.compat.f
    public CharSequence getLabel() {
        return this.Sn.loadLabel(this.Sp);
    }

    /* JADX WARN: Removed duplicated region for block: B:12:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x001c  */
    /* JADX WARN: Removed duplicated region for block: B:9:0x0026  */
    @Override // com.android.launcher3.compat.f
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Drawable getIcon(int i) {
        Drawable drawable;
        int iconResource = this.Sn.getIconResource();
        if (i != 0 && iconResource != 0) {
            try {
                drawable = this.Sp.getResourcesForApplication(this.So.applicationInfo).getDrawableForDensity(iconResource, i);
            } catch (PackageManager.NameNotFoundException | Resources.NotFoundException unused) {
            }
            if (drawable == null) {
                drawable = this.Sn.loadIcon(this.Sp);
            }
            return drawable != null ? Resources.getSystem().getDrawableForDensity(R.mipmap.sym_def_app_icon, i) : drawable;
        }
        drawable = null;
        if (drawable == null) {
        }
        if (drawable != null) {
        }
    }

    @Override // com.android.launcher3.compat.f
    public ApplicationInfo getApplicationInfo() {
        return this.So.applicationInfo;
    }

    @Override // com.android.launcher3.compat.f
    public long getFirstInstallTime() {
        try {
            PackageInfo packageInfo = this.Sp.getPackageInfo(this.So.packageName, 0);
            if (packageInfo != null) {
                return packageInfo.firstInstallTime;
            }
            return 0L;
        } catch (PackageManager.NameNotFoundException unused) {
            return 0L;
        }
    }

    public String getName() {
        return this.So.name;
    }

    @Override // com.android.launcher3.compat.f, def.bet
    public Drawable getBadgedIcon(int i) {
        return getIcon(i);
    }
}
