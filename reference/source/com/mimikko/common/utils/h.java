package com.mimikko.common.utils;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import def.bjo;

/* compiled from: SettingsUtils.java */
/* loaded from: classes.dex */
public final class h {
    private h() {
    }

    public static SharedPreferences cv(Context context) {
        return bjo.gI(context);
    }

    public static String f(Context context, String str, String str2) {
        SharedPreferences cv = cv(context);
        if (cv != null) {
            return cv.getString(str, str2);
        }
        return null;
    }

    public static void g(Context context, String str, String str2) {
        SharedPreferences cv = cv(context);
        if (cv == null || TextUtils.isEmpty(str)) {
            return;
        }
        SharedPreferences.Editor edit = cv.edit();
        edit.putString(str, str2);
        edit.apply();
    }

    public static float a(Context context, String str, float f) {
        SharedPreferences cv = cv(context);
        return cv != null ? cv.getFloat(str, f) : f;
    }

    public static void b(Context context, String str, float f) {
        SharedPreferences cv = cv(context);
        if (cv != null) {
            SharedPreferences.Editor edit = cv.edit();
            edit.putFloat(str, f);
            edit.apply();
        }
    }

    public static long b(Context context, String str, long j) {
        SharedPreferences cv = cv(context);
        return cv != null ? cv.getLong(str, j) : j;
    }

    public static void c(Context context, String str, long j) {
        SharedPreferences cv = cv(context);
        if (cv != null) {
            SharedPreferences.Editor edit = cv.edit();
            edit.putLong(str, j);
            edit.apply();
        }
    }

    public static int d(Context context, String str, int i) {
        SharedPreferences cv = cv(context);
        return cv != null ? cv.getInt(str, i) : i;
    }

    public static void e(Context context, String str, int i) {
        SharedPreferences cv = cv(context);
        if (cv != null) {
            SharedPreferences.Editor edit = cv.edit();
            edit.putInt(str, i);
            edit.apply();
        }
    }

    public static boolean a(Context context, String str, boolean z) {
        SharedPreferences cv = cv(context);
        return cv != null ? cv.getBoolean(str, z) : z;
    }

    public static void b(Context context, String str, boolean z) {
        SharedPreferences cv = cv(context);
        if (cv != null) {
            SharedPreferences.Editor edit = cv.edit();
            edit.putBoolean(str, z);
            edit.apply();
        }
    }
}
