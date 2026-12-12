package com.android.launcher3;

import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.Pair;
import def.bfi;
import java.io.File;

/* compiled from: Partner.java */
/* loaded from: classes.dex */
public class au {
    private static final String Ha = "com.android.launcher3.action.PARTNER_CUSTOMIZATION";
    public static final String Hb = "partner_folder";
    public static final String Hc = "partner_wallpapers";
    public static final String Hd = "partner_default_layout";
    public static final String He = "default_wallpapper_hidden";
    public static final String Hf = "system_wallpaper_directory";
    public static final String Hg = "requires_first_run_flow";
    public static final String Hh = "grid_num_rows";
    public static final String Hi = "grid_num_columns";
    public static final String Hj = "grid_icon_size_dp";
    private static boolean Hk = false;
    private static au Hl = null;
    static final String TAG = "Launcher.Partner";
    private final String mPackageName;
    private final Resources mResources;

    public static synchronized au b(PackageManager packageManager) {
        au auVar;
        synchronized (au.class) {
            if (!Hk) {
                Pair<String, Resources> a = bf.a(Ha, packageManager);
                if (a != null) {
                    Hl = new au((String) a.first, (Resources) a.second);
                }
                Hk = true;
            }
            auVar = Hl;
        }
        return auVar;
    }

    private au(String str, Resources resources) {
        this.mPackageName = str;
        this.mResources = resources;
    }

    public String getPackageName() {
        return this.mPackageName;
    }

    public Resources getResources() {
        return this.mResources;
    }

    public boolean md() {
        return getResources().getIdentifier(Hd, bfi.cRr, getPackageName()) != 0;
    }

    public boolean me() {
        return getResources().getIdentifier(Hb, bfi.cRr, getPackageName()) != 0;
    }

    public boolean mf() {
        int identifier = getResources().getIdentifier(He, "bool", getPackageName());
        return identifier != 0 && getResources().getBoolean(identifier);
    }

    public File mg() {
        int identifier = getResources().getIdentifier(Hf, "string", getPackageName());
        if (identifier != 0) {
            return new File(getResources().getString(identifier));
        }
        return null;
    }

    public boolean mh() {
        int identifier = getResources().getIdentifier(Hg, "bool", getPackageName());
        return identifier != 0 && getResources().getBoolean(identifier);
    }

    public void a(y yVar, DisplayMetrics displayMetrics) {
        try {
            int identifier = getResources().getIdentifier(Hh, "integer", getPackageName());
            int integer = identifier > 0 ? getResources().getInteger(identifier) : -1;
            int identifier2 = getResources().getIdentifier(Hi, "integer", getPackageName());
            int integer2 = identifier2 > 0 ? getResources().getInteger(identifier2) : -1;
            int identifier3 = getResources().getIdentifier(Hj, "dimen", getPackageName());
            float a = identifier3 > 0 ? bf.a(getResources().getDimensionPixelSize(identifier3), displayMetrics) : -1.0f;
            if (integer > 0 && integer2 > 0) {
                yVar.numRows = integer;
                yVar.numColumns = integer2;
            }
            if (a > 0.0f) {
                yVar.yO = a;
            }
        } catch (Resources.NotFoundException e) {
            Log.e(TAG, "Invalid Partner grid resource!", e);
        }
    }
}
