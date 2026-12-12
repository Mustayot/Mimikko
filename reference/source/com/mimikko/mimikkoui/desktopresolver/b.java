package com.mimikko.mimikkoui.desktopresolver;

import android.content.ActivityNotFoundException;
import android.content.Context;
import android.util.DisplayMetrics;
import android.util.Log;
import def.avp;
import def.avq;
import def.avy;

/* compiled from: DesktopResolverManager.java */
/* loaded from: classes.dex */
public class b {
    private static b bTt = new b();
    public static float bTu = 0.0f;

    private b() {
    }

    public static b aal() {
        return bTt;
    }

    public void init(Context context) {
        cE(context);
    }

    public void a(Context context, c cVar) {
        init(context);
        try {
            avq.a(context, cVar);
        } catch (ActivityNotFoundException e) {
            e.printStackTrace();
            cVar.onSetDeskHomeEnd(false);
        } catch (Exception e2) {
            e2.printStackTrace();
            cVar.onSetDeskHomeEnd(false);
        }
    }

    public boolean cD(Context context) {
        init(context);
        return avq.cD(context);
    }

    public void b(int i, Context context) {
        if (i == 128 || i == 129 || i == 130 || i == 131) {
            Log.e("HongLi", "requestCode == RESULT_CANCEL_DEFAULT_LAUNCHER_DESK_AUTO|RESULT_CANCEL_DEFAULT_LAUNCHER_DESK_MANU|OPPOR9S_SYSTEM_SET_DESPTOR|RESULT_DEFAULT_LAUNCHER_DESK_VIVO_SWITCH");
            if (i == 131) {
                Log.e("HongLi", "requestCode == RESULT_DEFAULT_LAUNCHER_DESK_VIVO_SWITCH");
                avy.abL();
            }
            String dh = avq.dh(context);
            if (dh == null || !dh.contains(".")) {
                return;
            }
            Log.e("HongLi", "currentHomePackage != null && currentHomePackage.contains(\".\")");
            if (avq.cD(context)) {
                return;
            }
            avp.aaX();
            if (avq.dd(context)) {
                return;
            }
            avq.cZ(context);
        }
    }

    private void cE(Context context) {
        if (bTu != 0.0f) {
            return;
        }
        new DisplayMetrics();
        bTu = context.getResources().getDisplayMetrics().density;
    }
}
