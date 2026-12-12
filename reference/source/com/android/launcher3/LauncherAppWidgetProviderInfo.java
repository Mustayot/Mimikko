package com.android.launcher3;

import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Parcel;
import android.os.Process;
import android.os.UserHandle;
import android.support.annotation.NonNull;

/* loaded from: classes.dex */
public class LauncherAppWidgetProviderInfo extends AppWidgetProviderInfo {
    public boolean Cs;
    public int spanX;
    public int spanY;
    public int zf;
    public int zg;

    public static LauncherAppWidgetProviderInfo a(Context context, AppWidgetProviderInfo appWidgetProviderInfo) {
        LauncherAppWidgetProviderInfo launcherAppWidgetProviderInfo;
        if (appWidgetProviderInfo instanceof LauncherAppWidgetProviderInfo) {
            launcherAppWidgetProviderInfo = (LauncherAppWidgetProviderInfo) appWidgetProviderInfo;
        } else {
            Parcel obtain = Parcel.obtain();
            appWidgetProviderInfo.writeToParcel(obtain, 0);
            obtain.setDataPosition(0);
            launcherAppWidgetProviderInfo = new LauncherAppWidgetProviderInfo(obtain);
            obtain.recycle();
        }
        launcherAppWidgetProviderInfo.W(context);
        return launcherAppWidgetProviderInfo;
    }

    private LauncherAppWidgetProviderInfo(Parcel parcel) {
        super(parcel);
        this.Cs = false;
    }

    public LauncherAppWidgetProviderInfo(Context context, i iVar) {
        this.Cs = false;
        this.Cs = true;
        this.provider = new ComponentName(context, iVar.getClass().getName());
        this.icon = iVar.getIcon();
        this.label = iVar.getLabel();
        this.previewImage = iVar.hR();
        this.initialLayout = iVar.hS();
        this.resizeMode = iVar.hX();
        W(context);
    }

    public void W(Context context) {
        y U = ad.U(context);
        Point id = U.yV.id();
        Point id2 = U.yW.id();
        float n = k.n(Math.min(U.yV.uZ - id.x, U.yW.uZ - id2.x), U.numColumns);
        float n2 = k.n((Math.min(U.yV.va - id.y, U.yW.va - id2.y) - U.yW.getInsets().top) - U.yW.getInsets().bottom, U.numRows);
        Rect defaultPaddingForWidget = AppWidgetHostView.getDefaultPaddingForWidget(context, this.provider, null);
        this.spanX = Math.max(1, (int) Math.ceil(((this.minWidth + defaultPaddingForWidget.left) + defaultPaddingForWidget.right) / n));
        this.spanY = Math.max(1, (int) Math.ceil(((this.minHeight + defaultPaddingForWidget.top) + defaultPaddingForWidget.bottom) / n2));
        this.zf = Math.max(1, (int) Math.ceil(((this.minResizeWidth + defaultPaddingForWidget.left) + defaultPaddingForWidget.right) / n));
        this.zg = Math.max(1, (int) Math.ceil(((this.minResizeHeight + defaultPaddingForWidget.top) + defaultPaddingForWidget.bottom) / n2));
    }

    public String getLabel(PackageManager packageManager) {
        if (this.Cs) {
            return bf.b(this.label);
        }
        if (bf.Jv) {
            return super.loadLabel(packageManager);
        }
        return this.label;
    }

    public Drawable a(Context context, t tVar) {
        if (this.Cs || bf.Jx) {
            return tVar.k(this.provider.getPackageName(), this.icon);
        }
        return super.loadIcon(context, ad.U(context).yR);
    }

    public Drawable f(@NonNull Context context, int i) {
        if (bf.Jv) {
            return loadPreviewImage(context, i);
        }
        return context.getPackageManager().getDrawable(this.provider.getPackageName(), this.previewImage, null);
    }

    public String a(PackageManager packageManager) {
        if (this.Cs) {
            return "WidgetProviderInfo(" + this.provider + ")";
        }
        return String.format("WidgetProviderInfo provider:%s package:%s short:%s label:%s", this.provider.toString(), this.provider.getPackageName(), this.provider.getShortClassName(), getLabel(packageManager));
    }

    public Point a(y yVar, Context context) {
        return new Point((this.resizeMode & 1) != 0 ? this.zf : -1, (this.resizeMode & 2) != 0 ? this.zg : -1);
    }

    public UserHandle getUser() {
        return this.Cs ? Process.myUserHandle() : getProfile();
    }
}
