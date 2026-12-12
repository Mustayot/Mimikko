/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmo
 * 原始类名 : WallpaperUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.app.WallpaperManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.os.Build;
import android.os.Environment;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import com.mimikko.wallpaper.beans.Wallpaper;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.android.schedulers.AndroidSchedulers;
import DoubleSupplier.reactivex.functions.Action;
import DoubleSupplier.reactivex.functions.Consumer;
import DoubleSupplier.reactivex.functions.Function;
import DoubleSupplier.reactivex.functions.Predicate;
import DoubleSupplier.reactivex.schedulers.Schedulers;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;
import java.util.Map;
import java.util.TimeZone;

/* compiled from: WallpaperUtils.java */
/* loaded from: classes3.dex */
public class WallpaperUtils {
    private static final String TAG = "WallpaperUtils";
    public static final int dxX = 7;
    public static final int dxY = 7;
    private static boolean dxZ = false;
    public static boolean dxn = false;
    private static final String dya = ".jpeg";
    private static final String dyb = ".tmp";

    static {
        dxn = Build.VERSION.SDK_INT > 19;
        dxZ = false;
    }

    public static boolean hw(Context context) {
        return bjo.gO(context).getBoolean(bjn.cYu, true);
    }

    public static String hx(Context context) {
        return bjo.gO(context).getString(bjn.cYs, "");
    }

    public static void hy(final Context context) {
        bhp.execute(new Runnable() { // from class: def.-$$Lambda$bmo$ARgr-bjyYIhjw30nS6txTm7jmIM
            @Override // java.lang.Runnable
            public final void run() {
                bmo.hH(context);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void hH(Context context) {
        if (!bml.hu(context) && hA(context)) {
            String string = bjo.gO(context).getString(bjn.cYs, "");
            String Z = Z(context, getDay());
            if (TextUtils.isEmpty(Z) || string.equals(Z)) {
                return;
            }
            try {
                f(context, Z, true);
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    private static int gQ(String str) {
        try {
            return Integer.parseInt(str);
        } catch (NumberFormatException unused) {
            return 0;
        }
    }

    public static final SharedPreferences getPrefs(@NonNull Context context) {
        return bjo.gO(context);
    }

    @SuppressLint({"CheckResult"})
    public static void hz(Context context) {
        if (dxn) {
            final Context applicationContext = context.getApplicationContext();
            boolean hB = hB(applicationContext);
            bjm.d(TAG, "checkRandomWallpaper isOn=" + hB);
            if (hB) {
                if (dxZ) {
                    bjm.d(TAG, "last wallpaper changing, return");
                } else {
                    Observable.just("").subscribeOn(AndroidSchedulers.mainThread()).observeOn(Schedulers.io()).map(new Function() { // from class: def.-$$Lambda$bmo$svBMu2AdVpbT9X4Mkf38zh9ooKI
                        @Override // io.reactivex.functions.Function
                        public final Object apply(Object obj) {
                            String ax;
                            ax = bmo.ax(applicationContext, (String) obj);
                            return ax;
                        }
                    }).filter(new Predicate() { // from class: def.-$$Lambda$bmo$nuP7EQ977sOs-YXI2IGdcBAGtHk
                        @Override // io.reactivex.functions.Predicate
                        public final boolean test(Object obj) {
                            boolean lR;
                            lR = bmo.lR((String) obj);
                            return lR;
                        }
                    }).map(new Function() { // from class: def.-$$Lambda$bmo$YZ0rasGIIOi-CJ3VIVhaXh-wU7k
                        @Override // io.reactivex.functions.Function
                        public final Object apply(Object obj) {
                            Boolean aw;
                            aw = bmo.aw(applicationContext, (String) obj);
                            return aw;
                        }
                    }).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: def.-$$Lambda$bmo$o62HKZ3E2N5zzoCm6I2UOynA4_w
                        @Override // io.reactivex.functions.Consumer
                        public final void accept(Object obj) {
                            bmo.m((Boolean) obj);
                        }
                    }, $$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY.INSTANCE, new Action() { // from class: def.-$$Lambda$bmo$H7mw2iENzI9ZhOxk_8XIn089DIk
                        @Override // io.reactivex.functions.Action
                        public final void run() {
                            bmo.aDo();
                        }
                    });
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ String ax(Context context, String str) throws Exception {
        return hG(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean lR(String str) throws Exception {
        return !TextUtils.isEmpty(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Boolean aw(Context context, String str) throws Exception {
        return Boolean.valueOf(f(context, str, true));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void m(Boolean bool) throws Exception {
        bjm.d(TAG, "checkRandomWallpaper result=" + bool);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void aDo() throws Exception {
        bjm.d(TAG, "checkRandomWallpaper end ");
        dxZ = false;
    }

    public static void r(Context context, boolean z) {
        SharedPreferences.Editor edit = bjo.gO(context).edit();
        edit.putBoolean(bjn.cYv, z);
        edit.apply();
        if (z) {
            hy(context);
        }
    }

    public static void s(Context context, boolean z) {
        SharedPreferences.Editor edit = bjo.gO(context).edit();
        edit.putBoolean(bjn.cYw, z);
        edit.apply();
        if (z) {
            hz(context);
        }
    }

    public static int getDay() {
        int i = Calendar.getInstance(TimeZone.getTimeZone("Asia/Shanghai")).get(7) - 2;
        if (i < 0) {
            return 6;
        }
        return i;
    }

    public static boolean hA(Context context) {
        return bjo.gO(context).getBoolean(bjn.cYv, false);
    }

    public static boolean hB(Context context) {
        if (dxn) {
            return bjo.gO(context).getBoolean(bjn.cYw, false);
        }
        return false;
    }

    public static void c(Context context, int i, String str) {
        SharedPreferences.Editor edit = bjo.gO(context).edit();
        edit.putString(bjn.cYy + i, str);
        edit.apply();
    }

    public static void d(Context context, int i, String str) {
        SharedPreferences.Editor edit = bjo.gO(context).edit();
        edit.putString(bjn.cYx + i, str);
        edit.apply();
    }

    public static void W(Context context, int i) {
        SharedPreferences.Editor edit = bjo.gO(context).edit();
        edit.remove(bjn.cYy + i);
        edit.apply();
    }

    public static void X(Context context, int i) {
        SharedPreferences.Editor edit = bjo.gO(context).edit();
        edit.remove(bjn.cYx + i);
        edit.apply();
    }

    public static List<String> hC(Context context) {
        SharedPreferences gO = bjo.gO(context);
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 7; i++) {
            arrayList.add(gO.getString(bjn.cYy + i, ""));
        }
        return arrayList;
    }

    public static boolean at(Context context, String str) {
        Map<String, ?> all = bjo.gO(context).getAll();
        for (String str2 : all.keySet()) {
            if (!bjn.cYs.equals(str2) && all.get(str2).equals(str)) {
                return true;
            }
        }
        return false;
    }

    public static List<String> hD(Context context) {
        SharedPreferences gO = bjo.gO(context);
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 7; i++) {
            arrayList.add(gO.getString(bjn.cYx + i, ""));
        }
        return arrayList;
    }

    public static void au(Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        SharedPreferences gO = bjo.gO(context);
        SharedPreferences.Editor edit = gO.edit();
        ArrayDeque arrayDeque = new ArrayDeque();
        for (int i = 0; i < 8; i++) {
            String string = gO.getString(bjn.cYz + i, null);
            if (!TextUtils.isEmpty(string)) {
                arrayDeque.add(string);
            }
        }
        if (arrayDeque.contains(str)) {
            arrayDeque.remove(str);
        }
        if (arrayDeque.size() == 8) {
            arrayDeque.remove();
            arrayDeque.add(str);
        } else {
            arrayDeque.add(str);
        }
        int size = arrayDeque.size();
        if (size == 0) {
            edit.putString("search_history_0", str);
        } else {
            for (int i2 = 0; i2 < size; i2++) {
                edit.putString(bjn.cYz + i2, (String) arrayDeque.remove());
            }
        }
        edit.apply();
    }

    public static List<String> hE(Context context) {
        ArrayList arrayList = new ArrayList();
        SharedPreferences gO = bjo.gO(context);
        for (int i = 7; i > -1; i--) {
            String string = gO.getString(bjn.cYz + i, null);
            if (!TextUtils.isEmpty(string)) {
                arrayList.add(string);
            }
        }
        return arrayList;
    }

    public static void hF(Context context) {
        SharedPreferences.Editor edit = bjo.gO(context).edit();
        edit.clear();
        edit.apply();
    }

    public static void Y(Context context, int i) {
        List<String> hE = hE(context);
        if (i < 0 || i > hE.size() - 1) {
            return;
        }
        hE.remove(i);
        SharedPreferences.Editor edit = bjo.gO(context).edit();
        edit.clear();
        edit.apply();
        if (hE.size() > 0) {
            int i2 = 0;
            int size = hE.size() - 1;
            while (size > -1) {
                edit.putString(bjn.cYz + i2, hE.get(size));
                size += -1;
                i2++;
            }
        }
        edit.apply();
    }

    private static String Z(Context context, int i) {
        return bjo.gO(context).getString(bjn.cYy + i, null);
    }

    @NonNull
    private static String hG(Context context) {
        SharedPreferences prefs = getPrefs(context);
        int i = (prefs.getInt(bjn.cYt, -1) + 1) % 7;
        for (int i2 = 0; i2 < 6; i2++) {
            String string = prefs.getString(bjn.cYx + i, "");
            if (!TextUtils.isEmpty(string) && bgw.ii(string)) {
                prefs.edit().putInt(bjn.cYt, i).apply();
                bjm.d(TAG, "getRandomWallpaperUri path=" + string);
                return string;
            }
            i = (i + 1) % 7;
        }
        return "";
    }

    public static String e(Wallpaper wallpaper) {
        return Environment.getExternalStorageDirectory().getAbsolutePath() + File.separator + ati.bJA + File.separator + wallpaper.getId() + dya;
    }

    private static String a(Context context, Bitmap bitmap, String str) {
        boolean z;
        File file = new File(Environment.getExternalStorageDirectory(), ati.bJA);
        if (!file.exists() && !file.mkdirs()) {
            return null;
        }
        File file2 = new File(lQ(str));
        File file3 = new File(lP(str));
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            bitmap.compress(Bitmap.CompressFormat.JPEG, 100, fileOutputStream);
            fileOutputStream.flush();
            fileOutputStream.close();
            z = file2.renameTo(file3);
        } catch (IOException | OutOfMemoryError e) {
            e.printStackTrace();
            z = false;
        }
        if (!z) {
            return null;
        }
        bgw.Y(context, file3.getAbsolutePath());
        return file3.getAbsolutePath();
    }

    public static String lP(String str) {
        File file = new File(Environment.getExternalStorageDirectory(), ati.bJA);
        return file.getAbsolutePath() + atp.bKk + (str + dya);
    }

    private static String lQ(String str) {
        File file = new File(Environment.getExternalStorageDirectory(), ati.bJA);
        return file.getAbsolutePath() + atp.bKk + (str + dyb);
    }

    public static boolean f(Context context, String str, boolean z) throws IOException {
        if (!bgw.ii(str)) {
            return false;
        }
        boolean av = av(context, str);
        if (av) {
            SharedPreferences.Editor edit = bjo.gO(context).edit();
            edit.putString(bjn.cYs, str);
            edit.putBoolean(bjn.cYu, z);
            edit.apply();
        }
        return av;
    }

    private static boolean av(Context context, String str) throws IOException {
        FileInputStream fileInputStream;
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        bhr.ix("WallpaperUtilssetWallpaperByStream");
        int gl = bhk.gl(context);
        int gm = bhk.gm(context);
        WallpaperManager wallpaperManager = WallpaperManager.getInstance(context);
        wallpaperManager.suggestDesiredDimensions(gl, gm);
        FileInputStream fileInputStream2 = null;
        try {
            try {
                fileInputStream = new FileInputStream(str);
            } catch (Exception e) {
                e = e;
            }
        } catch (Throwable th) {
            th = th;
        }
        try {
            if (Build.VERSION.SDK_INT >= 24) {
                wallpaperManager.setStream(fileInputStream, null, true, 1);
            } else {
                wallpaperManager.setStream(fileInputStream);
            }
            bgy.b(fileInputStream);
            bhr.end("WallpaperUtilssetWallpaperByStream");
            return true;
        } catch (Exception e2) {
            e = e2;
            fileInputStream2 = fileInputStream;
            bjm.e(TAG, "setWallpaperByStream", e);
            bgy.b(fileInputStream2);
            return false;
        } catch (Throwable th2) {
            th = th2;
            fileInputStream2 = fileInputStream;
            bgy.b(fileInputStream2);
            throw th;
        }
    }

    public static Observable<String> a(final Context context, final Wallpaper wallpaper) {
        return Observable.just(wallpaper).observeOn(Schedulers.io()).map(new Function() { // from class: def.-$$Lambda$bmo$63qcauhIt9jMJzgBugfMht03SqM
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                Bitmap b;
                b = bmo.b(context, (Wallpaper) obj);
                return b;
            }
        }).map(new Function() { // from class: def.-$$Lambda$bmo$MYUeLI7F0lNa9VqFJdWuzN9WuCg
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                String a;
                a = bmo.a(context, wallpaper, (Bitmap) obj);
                return a;
            }
        }).onErrorReturnItem("");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Bitmap b(Context context, Wallpaper wallpaper) throws Exception {
        return com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().af(context, wallpaper.getUrl());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ String a(Context context, Wallpaper wallpaper, Bitmap bitmap) throws Exception {
        return a(context, bitmap, wallpaper.getId());
    }
}
