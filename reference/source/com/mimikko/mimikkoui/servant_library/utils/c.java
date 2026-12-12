package com.mimikko.mimikkoui.servant_library.utils;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.support.annotation.NonNull;
import def.bep;
import def.bgl;
import java.util.Arrays;

/* compiled from: ServantResolver.java */
/* loaded from: classes2.dex */
public class c {
    public static Uri CONTENT_URI = null;
    public static final String EXTRA_INDEX = "index";
    public static final String EZ = "value";
    private static final String TAG = "ServantResolver";
    public static final String cOB = "has_servant";
    public static final String cOC = "servant_id";
    public static final String cOD = "get_view_matrix";
    public static final String cOE = "save_view_matrix";
    public static final String cOF = "generate_view_id";
    public static final String cOG = "sp_get_string";
    public static final String cOH = "sp_get_boolean";

    public static void init(@NonNull Context context) {
        CONTENT_URI = Uri.parse("content://" + context.getPackageName() + ".servant");
        b.ez("com.mimikko.mimikkoui.servant_app".equals(context.getPackageName()));
    }

    private static Bundle a(@NonNull Context context, String str, String str2, Bundle bundle) {
        return context.getContentResolver().call(CONTENT_URI, str, str2, bundle);
    }

    private static Bundle a(@NonNull Context context, String str, Bundle bundle) {
        return a(context, str, null, bundle);
    }

    private static Bundle R(@NonNull Context context, String str) {
        return a(context, str, (Bundle) null);
    }

    public static boolean fC(@NonNull Context context) {
        Bundle R = R(context, cOB);
        if (R != null) {
            return R.getBoolean("value", false);
        }
        return false;
    }

    @NonNull
    static String fy(@NonNull Context context) {
        Bundle R = R(context, cOC);
        return R != null ? R.getString("value", bep.cNf) : bep.cNf;
    }

    @NonNull
    public static float[] B(@NonNull Context context, int i) {
        Bundle bundle = new Bundle();
        bundle.putInt("index", i);
        Bundle a = a(context, cOD, bundle);
        float[] floatArray = a != null ? a.getFloatArray("value") : null;
        if (floatArray != null && floatArray.length == 16) {
            return floatArray;
        }
        bgl.e(TAG, "getServantViewMatrix not found, matrixArr=" + floatArray);
        return bep.cOs;
    }

    public static void a(@NonNull Context context, int i, @NonNull float[] fArr) {
        Bundle bundle = new Bundle();
        bundle.putInt("index", i);
        bundle.putFloatArray("value", Arrays.copyOf(fArr, fArr.length));
        a(context, cOE, bundle);
    }

    public static int fD(@NonNull Context context) {
        Bundle R = R(context, cOF);
        if (R != null) {
            return R.getInt("value", 0);
        }
        return 0;
    }

    static boolean e(@NonNull Context context, @NonNull String str, @NonNull boolean z) {
        Bundle bundle = new Bundle();
        bundle.putBoolean("value", z);
        Bundle a = a(context, cOH, str, bundle);
        if (a != null) {
            return a.getBoolean("value", false);
        }
        return false;
    }

    static String j(@NonNull Context context, @NonNull String str, @NonNull String str2) {
        Bundle bundle = new Bundle();
        bundle.putString("value", str2);
        Bundle a = a(context, cOG, str, bundle);
        if (a != null) {
            return a.getString("value", null);
        }
        return null;
    }
}
