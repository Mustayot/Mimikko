package com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets;

import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.content.pm.PackageManager;
import android.support.annotation.Nullable;
import com.android.launcher3.LauncherAppWidgetProviderInfo;
import com.android.launcher3.ad;
import com.android.launcher3.bf;
import com.android.launcher3.compat.i;
import com.android.launcher3.compat.r;
import com.android.launcher3.model.p;
import com.android.launcher3.model.q;
import com.android.launcher3.util.u;
import com.android.launcher3.util.v;
import com.android.launcher3.y;
import def.ayx;
import def.bgl;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: MimikkoWidgetsModel.java */
/* loaded from: classes2.dex */
public class d extends q {
    @Override // com.android.launcher3.model.q
    public void a(ad adVar, @Nullable u uVar) {
        v.sZ();
        Context context = adVar.getContext();
        ArrayList<? extends com.android.launcher3.util.b> arrayList = new ArrayList<>();
        try {
            PackageManager packageManager = context.getPackageManager();
            y kA = adVar.kA();
            List<AppWidgetProviderInfo> d = com.android.launcher3.compat.b.am(context).d(uVar);
            if (d != null) {
                for (AppWidgetProviderInfo appWidgetProviderInfo : d) {
                    String packageName = appWidgetProviderInfo.provider.getPackageName();
                    if (!packageName.contains("huawei") && !ayx.alY().gA(packageName)) {
                        if (bf.Jv) {
                            arrayList.add(new p(LauncherAppWidgetProviderInfo.a(context, appWidgetProviderInfo), packageManager, kA));
                        } else {
                            arrayList.add(new p(LauncherAppWidgetProviderInfo.a(context, appWidgetProviderInfo), packageManager, kA, r.oX().getUser()));
                        }
                    }
                }
            }
            Iterator<com.android.launcher3.compat.q> it = i.an(context).e(uVar).iterator();
            while (it.hasNext()) {
                arrayList.add(new p(it.next()));
            }
            a(arrayList, adVar, uVar);
        } catch (Exception e) {
            bgl.e("MimikkoWidgetsModel", "update: ", e);
        }
        adVar.kz().a(arrayList, uVar);
    }
}
