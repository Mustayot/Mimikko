package com.mimikko.mimikkoui.photo_process.album;

import android.app.Activity;
import android.app.Fragment;
import android.content.Context;
import android.content.Intent;
import android.support.annotation.NonNull;
import def.bbh;
import def.bbi;
import def.bbo;
import def.bbp;
import def.bbq;
import def.bbr;
import def.bbs;
import def.bbt;
import def.bbu;
import def.bbv;
import def.bbw;
import def.bbx;
import def.bby;
import def.bbz;
import def.bca;
import def.bcb;
import def.bcc;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.reflect.Method;
import java.util.ArrayList;

/* compiled from: Album.java */
/* loaded from: classes2.dex */
public final class b {
    public static final int DEFAULT_REQUEST_CODE = 4396;
    public static final String cDA = "KEY_INPUT_CAMERA_DURATION";
    public static final String cDB = "KEY_INPUT_CAMERA_BYTES";
    public static final String cDC = "KEY_INPUT_FILTER_VISIBILITY";
    public static final String cDD = "KEY_INPUT_FILTER_LIST";
    public static final String cDE = "ALBUM_KEY_CHOOSE_RESULT_DATA_LIST";
    public static final String cDF = "ALBUM_KEY_CAMERA_RESULT_DATA";
    private static com.mimikko.mimikkoui.photo_process.album.c cDG = null;
    public static final String cDg = "KEY_INPUT_REQUEST_CODE";
    public static final String cDh = "KEY_INPUT_WIDGET";
    public static final String cDi = "KEY_INPUT_CHECKED_LIST";
    public static final String cDj = "KEY_INPUT_FUNCTION";
    public static final int cDk = 0;
    public static final int cDl = 1;
    public static final int cDm = 2;
    public static final int cDn = 0;
    public static final int cDo = 1;
    public static final String cDp = "KEY_INPUT_CHOICE_MODE";
    public static final int cDq = 1;
    public static final int cDr = 2;
    public static final String cDs = "KEY_INPUT_COLUMN_COUNT";
    public static final String cDt = "KEY_INPUT_ALLOW_CAMERA";
    public static final String cDu = "KEY_INPUT_LIMIT_COUNT";
    public static final String cDv = "KEY_INPUT_CURRENT_POSITION";
    public static final String cDw = "KEY_INPUT_GALLERY_CHECKABLE";
    public static final String cDx = "KEY_INPUT_NAVIGATION_ALPHA";
    public static final String cDy = "KEY_INPUT_FILE_PATH";
    public static final String cDz = "KEY_INPUT_CAMERA_QUALITY";

    /* compiled from: Album.java */
    @Retention(RetentionPolicy.SOURCE)
    /* loaded from: classes.dex */
    public @interface a {
    }

    /* compiled from: Album.java */
    @Retention(RetentionPolicy.SOURCE)
    /* renamed from: com.mimikko.mimikkoui.photo_process.album.b$b, reason: collision with other inner class name */
    /* loaded from: classes.dex */
    public @interface InterfaceC0069b {
    }

    /* compiled from: Album.java */
    @Retention(RetentionPolicy.SOURCE)
    /* loaded from: classes.dex */
    public @interface c {
    }

    public static void a(com.mimikko.mimikkoui.photo_process.album.c cVar) {
        if (cDG == null) {
            cDG = cVar;
        }
    }

    public static com.mimikko.mimikkoui.photo_process.album.c apT() {
        if (cDG == null) {
            cDG = com.mimikko.mimikkoui.photo_process.album.c.fg(null).apV();
        }
        return cDG;
    }

    public static bby<bbr, bbu> fa(Context context) {
        return new bbx(context);
    }

    public static bca<bbs, bbt> fb(Context context) {
        return new bcb(context);
    }

    public static bca<bbv, bbw> fc(Context context) {
        return new bcc(context);
    }

    public static bca<bbh, bbi> fd(Context context) {
        return new bbz(context);
    }

    public static bbq fe(Context context) {
        return new bbq(context);
    }

    public static bbp ff(Context context) {
        return new bbp(context);
    }

    public static bby<bbr, bbu> N(Activity activity) {
        return new bbx(activity);
    }

    public static bca<bbs, bbt> O(Activity activity) {
        return new bcb(activity);
    }

    public static bca<bbv, bbw> P(Activity activity) {
        return new bcc(activity);
    }

    public static bca<bbh, bbi> Q(Activity activity) {
        return new bbz(activity);
    }

    public static bbo<bbq, String, String, String> R(Activity activity) {
        return new bbq(activity);
    }

    public static bbo<bbp, AlbumFile, String, AlbumFile> S(Activity activity) {
        return new bbp(activity);
    }

    public static bby<bbr, bbu> e(Fragment fragment) {
        return new bbx(fragment);
    }

    public static bca<bbs, bbt> f(Fragment fragment) {
        return new bcb(fragment);
    }

    public static bca<bbv, bbw> g(Fragment fragment) {
        return new bcc(fragment);
    }

    public static bca<bbh, bbi> h(Fragment fragment) {
        return new bbz(fragment);
    }

    public static bbo<bbq, String, String, String> i(Fragment fragment) {
        return new bbq(fragment);
    }

    public static bbo<bbp, AlbumFile, String, AlbumFile> j(Fragment fragment) {
        return new bbp(fragment);
    }

    public static bby<bbr, bbu> e(android.support.v4.app.Fragment fragment) {
        return new bbx(fragment);
    }

    public static bca<bbs, bbt> f(android.support.v4.app.Fragment fragment) {
        return new bcb(fragment);
    }

    public static bca<bbv, bbw> g(android.support.v4.app.Fragment fragment) {
        return new bcc(fragment);
    }

    public static bca<bbh, bbi> h(android.support.v4.app.Fragment fragment) {
        return new bbz(fragment);
    }

    public static bbo<bbq, String, String, String> i(android.support.v4.app.Fragment fragment) {
        return new bbq(fragment);
    }

    public static bbo<bbp, AlbumFile, String, AlbumFile> j(android.support.v4.app.Fragment fragment) {
        return new bbp(fragment);
    }

    public static ArrayList<AlbumFile> k(Intent intent) {
        if (intent == null) {
            return null;
        }
        return intent.getParcelableArrayListExtra(cDE);
    }

    public static String l(Intent intent) {
        if (intent == null) {
            return null;
        }
        return intent.getStringExtra(cDF);
    }

    @NonNull
    public static Context aM(Object obj) {
        if (obj instanceof Activity) {
            return (Context) obj;
        }
        if (obj instanceof android.support.v4.app.Fragment) {
            return ((android.support.v4.app.Fragment) obj).getContext();
        }
        if (obj instanceof Fragment) {
            ((Fragment) obj).getActivity();
        }
        throw new IllegalArgumentException(obj.getClass() + " is not supported.");
    }

    public static void a(Object obj, Intent intent, int i) {
        try {
            Method method = obj.getClass().getMethod("startActivityForResult", Intent.class, Integer.TYPE);
            if (!method.isAccessible()) {
                method.setAccessible(true);
            }
            method.invoke(obj, intent, Integer.valueOf(i));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
