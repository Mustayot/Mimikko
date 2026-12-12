package com.mimikko.mimikkoui.feature_launcher_settings.utils;

import android.content.Context;
import com.mimikko.common.utils.h;
import com.mimikko.mimikkoui.launcher_core_service.IMimikkoAppListService;
import def.bhj;
import def.bjm;

/* compiled from: LauncherSettingMaster.java */
/* loaded from: classes.dex */
public class b {
    private static volatile b cek;
    private IMimikkoAppListService cej;

    private b() {
    }

    public static b agf() {
        if (cek == null) {
            synchronized (b.class) {
                if (cek == null) {
                    cek = new b();
                }
            }
        }
        return cek;
    }

    public String agg() {
        IMimikkoAppListService agh = agh();
        if (agh == null) {
            bjm.e("IMimikkoAppListService == null");
            return "";
        }
        return String.valueOf(agh.getAppIconPerRow());
    }

    public void kI(int i) {
        IMimikkoAppListService agh = agh();
        if (agh == null) {
            bjm.e("IMimikkoAppListService == null");
        } else {
            agh.setAppIconsPerRow(i);
        }
    }

    public void kJ(int i) {
        IMimikkoAppListService agh = agh();
        if (agh == null) {
            bjm.e("IMimikkoAppListService == null");
        } else {
            agh.setAppListIconTextColor(i);
        }
    }

    public void setAppListTextSize(int i) {
        IMimikkoAppListService agh = agh();
        if (agh == null) {
            bjm.e("IMimikkoAppListService == null");
        } else {
            agh.setAppListTextSize(i);
        }
    }

    public void setRowsPerPage(int i) {
        IMimikkoAppListService agh = agh();
        if (agh == null) {
            bjm.e("IMimikkoAppListService == null");
        } else {
            agh.setRowsPerPage(i);
        }
    }

    public IMimikkoAppListService agh() {
        if (this.cej == null) {
            this.cej = (IMimikkoAppListService) bhj.ac(IMimikkoAppListService.class);
        }
        return this.cej;
    }

    public int dL(Context context) {
        return h.d(context, com.mimikko.common.settings.b.bKV, 0);
    }

    public void t(Context context, int i) {
        h.e(context, com.mimikko.common.settings.b.bKV, i);
        com.mimikko.common.settings.a.a(context.getContentResolver(), "changed_hotseat_drawable");
    }
}
