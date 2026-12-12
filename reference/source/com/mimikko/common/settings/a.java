package com.mimikko.common.settings;

import android.content.ContentResolver;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcelable;
import def.bgp;

/* compiled from: MLauncherSettings.java */
/* loaded from: classes.dex */
public class a {
    public static final Uri CONTENT_URI = Uri.parse("content://" + bgp.APPLICATION_ID + ".settings/settings");
    public static final String Fa = "changed_hotseat_drawable";
    public static final String bKA = "method_reload_launcher";
    public static final String bKB = "profile_change";
    public static final String bKC = "parcelable_value";
    public static final String bKD = "method_reset_wallpaper_color_mode";
    public static final String bKE = "method_refresh_wallpaper_color_mode";
    public static final String bKz = "toggle_scroll_wallpaper";

    public static Bundle a(ContentResolver contentResolver, String str) {
        return a(contentResolver, str, (Bundle) null);
    }

    public static Bundle a(ContentResolver contentResolver, String str, Bundle bundle) {
        return contentResolver.call(CONTENT_URI, str, (String) null, bundle);
    }

    public static Bundle a(ContentResolver contentResolver, String str, Parcelable parcelable) {
        Bundle bundle = new Bundle();
        bundle.putParcelable(bKC, parcelable);
        return a(contentResolver, str, bundle);
    }

    public static Parcelable n(Bundle bundle) {
        if (bundle == null) {
            return null;
        }
        return bundle.getParcelable(bKC);
    }
}
