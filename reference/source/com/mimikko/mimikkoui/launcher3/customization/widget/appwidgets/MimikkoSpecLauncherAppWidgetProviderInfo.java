package com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets;

import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import com.android.launcher3.LauncherAppWidgetProviderInfo;
import com.android.launcher3.i;
import def.bgo;

/* loaded from: classes2.dex */
public class MimikkoSpecLauncherAppWidgetProviderInfo extends LauncherAppWidgetProviderInfo {
    public int csA;
    private i csz;

    public MimikkoSpecLauncherAppWidgetProviderInfo(@NonNull Context context, @NonNull i iVar) {
        super(context, iVar);
        this.csz = iVar;
        this.spanX = this.csz.hT();
        this.spanY = this.csz.hU();
        this.zf = this.csz.hV();
        this.zg = this.csz.hW();
        this.csA = this.csz.hY();
    }

    @Override // com.android.launcher3.LauncherAppWidgetProviderInfo
    public String getLabel(PackageManager packageManager) {
        return this.csz.getLabel();
    }

    @Override // com.android.launcher3.LauncherAppWidgetProviderInfo
    public Drawable f(@NonNull Context context, int i) {
        if (this.previewImage != 0) {
            return bgo.getDrawable(context, this.previewImage);
        }
        return null;
    }

    @Override // com.android.launcher3.LauncherAppWidgetProviderInfo
    public String a(PackageManager packageManager) {
        if (this.Cs) {
            return "WidgetProviderInfo(" + this.provider + ")";
        }
        return String.format("WidgetProviderInfo provider:%s package:%s short:%s label:%s", this.provider.toString(), this.provider.getPackageName(), this.provider.getShortClassName());
    }
}
