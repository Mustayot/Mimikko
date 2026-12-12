package com.mimikko.schedule.utils.audiopicker;

import android.content.Context;
import android.content.Intent;
import def.atp;

/* compiled from: Util.java */
/* loaded from: classes2.dex */
public class i {
    public static boolean j(Context context, Intent intent) {
        return context.getPackageManager().queryIntentActivities(intent, 65536).size() > 0;
    }

    public static String cK(long j) {
        StringBuilder sb;
        StringBuilder sb2;
        StringBuilder sb3;
        long j2 = (j % 86400000) / com.mimikko.mimikkoui.analytics.bugly.a.bRh;
        long j3 = (j % com.mimikko.mimikkoui.analytics.bugly.a.bRh) / 60000;
        long j4 = (j % 60000) / 1000;
        if (j2 < 10) {
            sb = new StringBuilder();
            sb.append("0");
            sb.append(j2);
        } else {
            sb = new StringBuilder();
            sb.append(j2);
            sb.append("");
        }
        String sb4 = sb.toString();
        if (j3 < 10) {
            sb2 = new StringBuilder();
            sb2.append("0");
            sb2.append(j3);
        } else {
            sb2 = new StringBuilder();
            sb2.append(j3);
            sb2.append("");
        }
        String sb5 = sb2.toString();
        if (j4 < 10) {
            sb3 = new StringBuilder();
            sb3.append("0");
            sb3.append(j4);
        } else {
            sb3 = new StringBuilder();
            sb3.append(j4);
            sb3.append("");
        }
        String sb6 = sb3.toString();
        if (j2 != 0) {
            return sb4 + ":" + sb5 + ":" + sb6;
        }
        return sb5 + ":" + sb6;
    }

    public static String jb(String str) {
        return str.substring(str.lastIndexOf(atp.bKk) + 1);
    }

    public static String jc(String str) {
        try {
            return str.substring(str.lastIndexOf(atp.bKk) + 1, str.lastIndexOf("."));
        } catch (StringIndexOutOfBoundsException e) {
            e.printStackTrace();
            return "";
        }
    }

    public static String jd(String str) {
        return str.substring(0, str.lastIndexOf(atp.bKk) + 1);
    }

    public static String je(String str) {
        return str.substring(0, str.lastIndexOf(atp.bKk));
    }

    public static String jf(String str) {
        return str.contains(".") ? str.substring(str.lastIndexOf(".") + 1) : "";
    }
}
