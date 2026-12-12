package com.android.launcher3.model;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.UserHandle;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.ad;
import com.android.launcher3.util.r;
import com.android.launcher3.util.t;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;

/* loaded from: classes.dex */
public class SdCardAvailableReceiver extends BroadcastReceiver {
    private final LauncherModel Al;
    private final r<UserHandle, String> afb;
    private final Context mContext;

    public SdCardAvailableReceiver(ad adVar, r<UserHandle, String> rVar) {
        this.Al = adVar.kx();
        this.mContext = adVar.getContext();
        this.afb = rVar;
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        com.android.launcher3.compat.i an = com.android.launcher3.compat.i.an(context);
        t tVar = new t(context);
        for (Map.Entry<UserHandle, String> entry : this.afb.entrySet()) {
            UserHandle key = entry.getKey();
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            Iterator it = new HashSet((Collection) entry.getValue()).iterator();
            while (it.hasNext()) {
                String str = (String) it.next();
                if (!an.g(str, key)) {
                    if (tVar.j(str, key)) {
                        arrayList2.add(str);
                    } else {
                        arrayList.add(str);
                    }
                }
            }
            if (!arrayList.isEmpty()) {
                this.Al.a(key, (String[]) arrayList.toArray(new String[arrayList.size()]));
            }
            if (!arrayList2.isEmpty()) {
                this.Al.onPackagesUnavailable((String[]) arrayList2.toArray(new String[arrayList2.size()]), key, false);
            }
        }
        this.mContext.unregisterReceiver(this);
    }
}
