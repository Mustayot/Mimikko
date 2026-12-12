package com.android.launcher3.compat;

import android.annotation.TargetApi;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.os.Parcelable;
import android.os.Process;
import android.os.UserHandle;
import android.support.annotation.Nullable;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.ad;
import com.android.launcher3.bb;
import com.android.launcher3.compat.q;
import com.android.launcher3.graphics.LauncherIcons;
import java.util.ArrayList;
import java.util.List;

/* compiled from: LauncherAppsCompatVO.java */
@TargetApi(26)
/* loaded from: classes.dex */
public class l extends k {
    l(Context context) {
        super(context);
    }

    @Override // com.android.launcher3.compat.k, com.android.launcher3.compat.i
    public ApplicationInfo getApplicationInfo(String str, int i, UserHandle userHandle) {
        try {
            ApplicationInfo applicationInfo = this.Sv.getApplicationInfo(str, i, userHandle);
            if ((applicationInfo.flags & 8388608) != 0) {
                if (applicationInfo.enabled) {
                    return applicationInfo;
                }
            }
            return null;
        } catch (PackageManager.NameNotFoundException unused) {
            return null;
        }
    }

    @Override // com.android.launcher3.compat.k, com.android.launcher3.compat.i
    public List<q> e(@Nullable com.android.launcher3.util.u uVar) {
        String str;
        List<UserHandle> list;
        ArrayList arrayList = new ArrayList();
        UserHandle myUserHandle = Process.myUserHandle();
        if (uVar == null) {
            list = s.ap(this.mContext).getUserProfiles();
            str = null;
        } else {
            ArrayList arrayList2 = new ArrayList(1);
            arrayList2.add(uVar.xA);
            str = uVar.mPackageName;
            list = arrayList2;
        }
        for (UserHandle userHandle : list) {
            boolean equals = myUserHandle.equals(userHandle);
            for (LauncherActivityInfo launcherActivityInfo : this.Sv.getShortcutConfigActivityList(str, userHandle)) {
                if (equals || launcherActivityInfo.getApplicationInfo().targetSdkVersion >= 26) {
                    arrayList.add(new q.b(launcherActivityInfo, this.mContext.getPackageManager()));
                }
            }
        }
        return arrayList;
    }

    @Nullable
    public static bb a(Context context, final LauncherApps.PinItemRequest pinItemRequest, final long j) {
        if (pinItemRequest == null || pinItemRequest.getRequestType() != 1 || !pinItemRequest.isValid()) {
            return null;
        }
        if (j <= 0) {
            if (!pinItemRequest.accept()) {
                return null;
            }
        } else {
            new com.android.launcher3.util.o(LauncherModel.lf()).execute(new Runnable() { // from class: com.android.launcher3.compat.l.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        Thread.sleep(j);
                    } catch (InterruptedException unused) {
                    }
                    if (pinItemRequest.isValid()) {
                        pinItemRequest.accept();
                    }
                }
            });
        }
        com.android.launcher3.shortcuts.e eVar = new com.android.launcher3.shortcuts.e(pinItemRequest.getShortcutInfo());
        bb bbVar = new bb(eVar, context);
        bbVar.zi = LauncherIcons.createShortcutIcon(eVar, context, false);
        ad.T(context).kx().a(bbVar, eVar);
        return bbVar;
    }

    public static LauncherApps.PinItemRequest getPinItemRequest(Intent intent) {
        Parcelable parcelableExtra = intent.getParcelableExtra("android.content.pm.extra.PIN_ITEM_REQUEST");
        if (parcelableExtra instanceof LauncherApps.PinItemRequest) {
            return (LauncherApps.PinItemRequest) parcelableExtra;
        }
        return null;
    }
}
