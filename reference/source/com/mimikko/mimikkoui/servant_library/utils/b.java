package com.mimikko.mimikkoui.servant_library.utils;

import android.content.Context;
import android.content.SharedPreferences;
import android.support.annotation.NonNull;
import android.util.ArrayMap;
import com.mimikko.mimikkoui.servant_library.enums.StreamType;
import com.mimikko.mimikkoui.servant_service.IServantService;
import com.mimikko.mimikkoui.servant_service.MediaInfo;
import def.bep;
import java.util.Iterator;
import java.util.ServiceLoader;

/* compiled from: ServantHelper.java */
/* loaded from: classes2.dex */
public class b {
    private static Boolean cOA;
    public static final ArrayMap<String, String> cOw = new ArrayMap<>();
    private static boolean cOx = false;
    private static IServantService cOy;
    private static boolean cOz;

    public static boolean asB() {
        return true;
    }

    static {
        cOw.put(bep.cNf, "梦梦奈");
        cOw.put(bep.cNg, "奈姆利");
        cOA = null;
    }

    public static boolean fv(@NonNull Context context) {
        if (cOA == null) {
            cOA = a.O(context, "");
        }
        if (cOA != null) {
            return cOA.booleanValue();
        }
        return true;
    }

    public static void ez(boolean z) {
        cOx = z;
    }

    public static boolean asA() {
        return cOx;
    }

    public static SharedPreferences fw(@NonNull Context context) {
        return context.getSharedPreferences("mimikko_servant_sp", 0);
    }

    public static SharedPreferences fx(@NonNull Context context) {
        return context.getSharedPreferences("mimikko_sp", 0);
    }

    public static String fy(@NonNull Context context) {
        if (fv(context)) {
            return fw(context).getString(bep.cNe, bep.cNf);
        }
        return c.fy(context);
    }

    public static void ab(String str, String str2) {
        cOw.put(str, str2);
    }

    public static String P(@NonNull Context context, @NonNull String str) {
        return cOw.get(str);
    }

    public static String hR(@NonNull String str) {
        return cOw.get(str);
    }

    public static boolean fz(@NonNull Context context) {
        return fw(context).getBoolean(bep.cNd, false);
    }

    public static void o(@NonNull Context context, boolean z) {
        fw(context).edit().putBoolean(bep.cNd, z).apply();
    }

    public static void doOrder(@NonNull Context context, String str, int i, boolean z) {
        doOrder(context, str, i, z, null);
    }

    public static void c(@NonNull Context context, String str, boolean z) {
        doOrder(context, str, StreamType.STREAM_MUSIC.getType(), z, null);
    }

    public static void doOrder(@NonNull Context context, String str, int i, boolean z, String str2) {
        asC();
        if (cOy != null) {
            cOy.doOrder(context, str, i, z, str2);
        }
    }

    public static void f(@NonNull Context context, String str, int i) {
        doOrder(context, str, i, true);
    }

    public static void Q(@NonNull Context context, String str) {
        f(context, str, StreamType.STREAM_MUSIC.getType());
    }

    public static void playSound(@NonNull Context context, @NonNull MediaInfo mediaInfo) {
        asC();
        if (cOy != null) {
            cOy.playSound(context, mediaInfo);
        }
    }

    public static void stopPlaySound(Context context) {
        asC();
        if (cOy != null) {
            cOy.stopPlaySound(context);
        }
    }

    public static String getServantDefAppearanceId(String str) {
        asC();
        if (cOy != null) {
            return cOy.getServantDefAppearanceId(str);
        }
        return null;
    }

    public static boolean isAppSilent() {
        asC();
        return cOy != null && cOy.isAppSilent();
    }

    private static void asC() {
        if (cOz) {
            return;
        }
        cOy = (IServantService) ac(IServantService.class);
        cOz = true;
    }

    private static <T> T ac(@NonNull Class<T> cls) {
        Iterator it = ServiceLoader.load(cls).iterator();
        if (it.hasNext()) {
            return (T) it.next();
        }
        return null;
    }

    public static boolean e(@NonNull Context context, @NonNull String str, @NonNull boolean z) {
        if (fv(context)) {
            return fw(context).getBoolean(str, z);
        }
        return c.e(context, str, z);
    }

    public static String j(@NonNull Context context, @NonNull String str, @NonNull String str2) {
        if (fv(context)) {
            return fw(context).getString(str, str2);
        }
        return c.j(context, str, str2);
    }

    public static boolean fA(@NonNull Context context) {
        return fw(context).getInt(bep.cNB, 0) != 6;
    }

    public static void fB(@NonNull Context context) {
        fw(context).edit().putInt(bep.cNB, 6).apply();
    }

    public static String hS(String str) {
        asC();
        if (cOy != null) {
            return cOy.getServantFilePath(str);
        }
        return null;
    }
}
