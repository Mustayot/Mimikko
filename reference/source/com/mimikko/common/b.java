package com.mimikko.common;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.support.annotation.NonNull;
import com.mimikko.common.bean.SkinInfo;

/* compiled from: LocalResolver.java */
/* loaded from: classes.dex */
public class b {
    public static Uri CONTENT_URI = null;
    public static final String EZ = "value";
    private static final String TAG = "LocalResolver";
    private static final String bHA = "method_logout";
    private static final String bHB = "get_token";
    private static final String bHC = "get_skin_info";
    private static final String bHD = "is_login";
    public static final String bHE = "save_skin_info";
    private static final String bHw = "get_request_vip_status_time";
    private static final String bHx = "set_request_vip_status_time";
    private static final String bHy = "get_vip_status";
    private static final String bHz = "set_vip_status";
    private static Context sContext;

    public static void init(@NonNull Context context, String str) {
        sContext = context.getApplicationContext();
        CONTENT_URI = Uri.parse("content://" + str + "");
    }

    private b() {
    }

    public static void Xl() {
        ep(bHA);
    }

    public static void bW(long j) {
        Bundle bundle = new Bundle();
        bundle.putLong("value", j);
        c(bHx, bundle);
    }

    public static boolean Xm() {
        return Xn() <= 0;
    }

    public static long Xn() {
        Bundle ep = ep(bHw);
        if (ep == null) {
            return 0L;
        }
        return ep.getLong("value");
    }

    public static boolean Xo() {
        Bundle ep = ep(bHy);
        if (ep == null) {
            return false;
        }
        return ep.getBoolean("value");
    }

    public static void cA(boolean z) {
        Bundle bundle = new Bundle();
        bundle.putBoolean("value", z);
        c(bHz, bundle);
    }

    private static Bundle call(String str, String str2, Bundle bundle) {
        try {
            return sContext.getContentResolver().call(CONTENT_URI, str, str2, bundle);
        } catch (Exception unused) {
            return null;
        }
    }

    private static Bundle c(String str, Bundle bundle) {
        return call(str, null, bundle);
    }

    private static Bundle ep(String str) {
        return c(str, null);
    }

    public static String getToken() {
        Bundle ep = ep(bHB);
        if (ep != null) {
            return ep.getString("value", null);
        }
        return null;
    }

    @NonNull
    public static SkinInfo Xp() {
        SkinInfo skinInfo;
        Bundle ep = ep(bHC);
        if (ep != null) {
            ep.setClassLoader(SkinInfo.class.getClassLoader());
            skinInfo = (SkinInfo) ep.getParcelable("value");
        } else {
            skinInfo = null;
        }
        return skinInfo == null ? new SkinInfo() : skinInfo;
    }

    public static boolean Xq() {
        Bundle ep = ep(bHD);
        return ep != null && ep.getBoolean("value", false);
    }

    public static boolean a(int i, int i2, int i3, int i4, String str) {
        SkinInfo skinInfo = new SkinInfo();
        skinInfo.setSkinThemeColor(i);
        skinInfo.setSkinFuzzy(i2);
        skinInfo.setSkinAlpha(i3);
        skinInfo.setSkinType(i4);
        skinInfo.setSkinImgUrl(str);
        Bundle bundle = new Bundle();
        bundle.putParcelable("value", skinInfo);
        Bundle c = c(bHE, bundle);
        if (c != null) {
            return c.getBoolean("value");
        }
        return false;
    }
}
