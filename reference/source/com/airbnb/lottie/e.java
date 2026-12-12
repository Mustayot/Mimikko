package com.airbnb.lottie;

import android.support.annotation.RestrictTo;
import android.support.v4.os.TraceCompat;
import android.util.Log;
import java.util.HashSet;
import java.util.Set;

/* compiled from: L.java */
@RestrictTo({RestrictTo.Scope.LIBRARY})
/* loaded from: classes.dex */
public class e {
    public static boolean DBG = false;
    public static final String TAG = "LOTTIE";
    private static final int ek = 20;
    private static String[] em;
    private static long[] en;
    private static final Set<String> ej = new HashSet();
    private static boolean el = false;
    private static int eo = 0;
    private static int ep = 0;

    public static void debug(String str) {
        if (DBG) {
            Log.d(TAG, str);
        }
    }

    public static void warn(String str) {
        if (ej.contains(str)) {
            return;
        }
        Log.w(TAG, str);
        ej.add(str);
    }

    public static void l(boolean z) {
        if (el == z) {
            return;
        }
        el = z;
        if (el) {
            em = new String[20];
            en = new long[20];
        }
    }

    public static void beginSection(String str) {
        if (el) {
            if (eo == 20) {
                ep++;
                return;
            }
            em[eo] = str;
            en[eo] = System.nanoTime();
            TraceCompat.beginSection(str);
            eo++;
        }
    }

    public static float n(String str) {
        if (ep > 0) {
            ep--;
            return 0.0f;
        }
        if (!el) {
            return 0.0f;
        }
        eo--;
        if (eo == -1) {
            throw new IllegalStateException("Can't end trace section. There are none.");
        }
        if (!str.equals(em[eo])) {
            throw new IllegalStateException("Unbalanced trace call " + str + ". Expected " + em[eo] + ".");
        }
        TraceCompat.endSection();
        return (System.nanoTime() - en[eo]) / 1000000.0f;
    }
}
