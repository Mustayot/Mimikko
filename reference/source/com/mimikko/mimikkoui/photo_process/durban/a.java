package com.mimikko.mimikkoui.photo_process.durban;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.support.annotation.ColorInt;
import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import android.support.v4.app.Fragment;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Locale;

/* compiled from: Durban.java */
/* loaded from: classes2.dex */
public class a {
    static final String cHA = "AlbumCrop.KEY_INPUT_COMPRESS_FORMAT";
    static final String cHB = "AlbumCrop.KEY_INPUT_COMPRESS_QUALITY";
    static final String cHC = "AlbumCrop.KEY_INPUT_DIRECTORY";
    static final String cHD = "AlbumCrop.KEY_INPUT_PATH_ARRAY";
    static final String cHE = "AlbumCrop.KEY_INPUT_CONTROLLER";
    static final String cHF = "AlbumCrop.KEY_OUTPUT_IMAGE_LIST";
    public static final int cHG = 0;
    public static final int cHH = 1;
    public static final int cHI = 2;
    public static final int cHJ = 3;
    public static final int cHK = 0;
    public static final int cHL = 1;
    private static com.mimikko.mimikkoui.photo_process.durban.b cHM = null;
    private static final String cHs = "AlbumCrop";
    static final String cHt = "AlbumCrop.KEY_INPUT_STATUS_COLOR";
    static final String cHu = "AlbumCrop.KEY_INPUT_TOOLBAR_COLOR";
    static final String cHv = "AlbumCrop.KEY_INPUT_NAVIGATION_COLOR";
    static final String cHw = "AlbumCrop.KEY_INPUT_TITLE";
    static final String cHx = "AlbumCrop.KEY_INPUT_GESTURE";
    static final String cHy = "AlbumCrop.KEY_INPUT_ASPECT_RATIO";
    static final String cHz = "AlbumCrop.KEY_INPUT_MAX_WIDTH_HEIGHT";
    private Intent cHN;
    private Object o;

    /* compiled from: Durban.java */
    @Retention(RetentionPolicy.SOURCE)
    /* renamed from: com.mimikko.mimikkoui.photo_process.durban.a$a, reason: collision with other inner class name */
    /* loaded from: classes.dex */
    public @interface InterfaceC0071a {
    }

    /* compiled from: Durban.java */
    @Retention(RetentionPolicy.SOURCE)
    /* loaded from: classes.dex */
    public @interface b {
    }

    public static void a(com.mimikko.mimikkoui.photo_process.durban.b bVar) {
        cHM = bVar;
    }

    public static com.mimikko.mimikkoui.photo_process.durban.b arq() {
        if (cHM == null) {
            a(com.mimikko.mimikkoui.photo_process.durban.b.fr(null).b(Locale.getDefault()).arC());
        }
        return cHM;
    }

    public static a Y(Activity activity) {
        return new a(activity);
    }

    public static a k(Fragment fragment) {
        return new a(fragment);
    }

    public static a k(android.app.Fragment fragment) {
        return new a(fragment);
    }

    private a(Object obj) {
        this.o = obj;
        this.cHN = new Intent(aM(obj), (Class<?>) DurbanActivity.class);
    }

    public a mV(@ColorInt int i) {
        this.cHN.putExtra(cHt, i);
        return this;
    }

    public a mW(@ColorInt int i) {
        this.cHN.putExtra(cHu, i);
        return this;
    }

    public a mX(@ColorInt int i) {
        this.cHN.putExtra(cHv, i);
        return this;
    }

    public a hD(String str) {
        this.cHN.putExtra(cHw, str);
        return this;
    }

    public a mY(int i) {
        this.cHN.putExtra(cHx, i);
        return this;
    }

    public a E(float f, float f2) {
        this.cHN.putExtra(cHy, new float[]{f, f2});
        return this;
    }

    public a arr() {
        return E(0.0f, 0.0f);
    }

    public a bI(@IntRange(from = 100) int i, @IntRange(from = 100) int i2) {
        this.cHN.putExtra(cHz, new int[]{i, i2});
        return this;
    }

    public a mZ(int i) {
        this.cHN.putExtra(cHA, i);
        return this;
    }

    public a na(int i) {
        this.cHN.putExtra(cHB, i);
        return this;
    }

    public a hE(String str) {
        this.cHN.putExtra(cHC, str);
        return this;
    }

    public a i(String... strArr) {
        ArrayList<String> arrayList = new ArrayList<>();
        Collections.addAll(arrayList, strArr);
        this.cHN.putStringArrayListExtra(cHD, arrayList);
        return this;
    }

    public a C(ArrayList<String> arrayList) {
        this.cHN.putStringArrayListExtra(cHD, arrayList);
        return this;
    }

    public a a(Controller controller) {
        this.cHN.putExtra(cHE, controller);
        return this;
    }

    public a nb(int i) {
        this.cHN.putExtra("requestCode", i);
        return this;
    }

    public void start() {
        try {
            Method method = this.o.getClass().getMethod("startActivityForResult", Intent.class, Integer.TYPE);
            if (!method.isAccessible()) {
                method.setAccessible(true);
            }
            method.invoke(this.o, this.cHN, Integer.valueOf(this.cHN.getIntExtra("requestCode", 1)));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static ArrayList<String> n(@NonNull Intent intent) {
        return intent.getStringArrayListExtra(cHF);
    }

    @NonNull
    protected static Context aM(Object obj) {
        if (obj instanceof Activity) {
            return (Context) obj;
        }
        if (obj instanceof Fragment) {
            return ((Fragment) obj).getContext();
        }
        if (obj instanceof android.app.Fragment) {
            ((android.app.Fragment) obj).getActivity();
        }
        throw new IllegalArgumentException(obj.getClass() + " is not supported.");
    }
}
