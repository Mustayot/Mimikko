/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bml
 * 原始类名 : UpdateSP
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bml.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import java.io.File;
import java.util.Map;

/* compiled from: UpdateSP.java */
/* loaded from: classes3.dex */
public class UpdateSP {
    private static final String TAG = "UpdateSP";
    private static final String cYb = "mimikko_wallpaper";
    private static final String dxP = "weekly_wallpaper_state";
    private static final String dxQ = "mimikko_wallpaper_info";
    private static final String dxR = "mimikko_wallpaper_search_history";
    private static String dxS = null;
    static boolean dxT = false;
    static boolean dxU = false;
    static boolean dxV = false;
    static boolean dxW = false;

    /* JADX WARN: Code restructure failed: missing block: B:42:0x0023, code lost:
    
        if (r3.isEmpty() != false) goto L14;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static boolean hu(Context context) {
        Map<String, ?> map;
        SharedPreferences sharedPreferences;
        if (dxT) {
            return false;
        }
        if (dxU) {
            return true;
        }
        try {
            SharedPreferences sharedPreferences2 = context.getSharedPreferences(dxQ, 0);
            sharedPreferences = context.getSharedPreferences("mimikko_wallpaper", 0);
            try {
                map = sharedPreferences2.getAll();
                if (map != null) {
                    try {
                    } catch (Exception unused) {
                        bjm.e(TAG, "oldWallpaperInfoSP.getAll()");
                        dxU = true;
                        SharedPreferences.Editor edit = bjo.gO(context).edit();
                        if (map != null) {
                            for (Map.Entry<String, ?> entry : map.entrySet()) {
                                String key = entry.getKey();
                                String str = (String) entry.getValue();
                                int gQ = gQ(key);
                                if (gQ > 0) {
                                    String as = as(context, str);
                                    bjm.d(TAG, "checkOldWeekWallpaper scale" + as);
                                    StringBuilder sb = new StringBuilder();
                                    sb.append("put new dateweekly_");
                                    int i = gQ + (-1);
                                    sb.append(i);
                                    bjm.d(TAG, sb.toString());
                                    edit.putString(bjn.cYy + i, as);
                                }
                                edit.apply();
                            }
                        }
                        bjm.d(TAG, "delete " + dxS + File.separator + dxQ + ".xml");
                        bgw.deleteFile(com.umeng.analytics.pro.c.a + context.getPackageName() + "/shared_prefs/" + dxQ + ".xml");
                        try {
                            boolean z = sharedPreferences.getBoolean("weekly_wallpaper_state", false);
                            bjm.d(TAG, "put new week wallpaper state  " + z);
                            edit.putBoolean("weekly_wallpaper_state", z);
                        } catch (Exception e) {
                            e.printStackTrace();
                            dxT = true;
                            dxU = false;
                        }
                        dxU = false;
                        dxT = true;
                        return false;
                    }
                }
                bjm.d(TAG, "checkOldWeekWallpaper old date is empty");
                dxT = true;
                dxU = false;
                return false;
            } catch (Exception unused2) {
                map = null;
            }
        } catch (Exception unused3) {
            map = null;
            sharedPreferences = null;
        }
    }

    public static boolean hv(Context context) {
        if (dxV) {
            return false;
        }
        if (dxW) {
            return true;
        }
        dxS = com.umeng.analytics.pro.c.a + context.getPackageName() + "/shared_prefs";
        SharedPreferences.Editor edit = bjo.gO(context).edit();
        SharedPreferences sharedPreferences = context.getApplicationContext().getSharedPreferences(dxR, 0);
        String str = dxS + File.separator + dxR + ".xml";
        dxW = true;
        if (bgw.ii(str)) {
            for (int i = 0; i < 8; i++) {
                String string = sharedPreferences.getString("" + i, null);
                if (string != null) {
                    bjm.d(TAG, "put new date search_history_" + i + "----" + string);
                    StringBuilder sb = new StringBuilder();
                    sb.append(bjn.cYz);
                    sb.append(i);
                    edit.putString(sb.toString(), string);
                }
            }
            edit.apply();
            bgw.deleteFile(com.umeng.analytics.pro.c.a + context.getPackageName() + "/shared_prefs/" + dxR + ".xml");
        }
        dxU = false;
        dxT = true;
        return false;
    }

    private static String as(Context context, String str) {
        try {
            String str2 = bgw.hw(bgw.getName(str)) + ".webp";
            if (bgw.ii(bgw.ga(context) + atp.bKk + ati.bJE + atp.bKk + str2)) {
                return "";
            }
            return bgw.a(bgq.b(BitmapFactory.decodeFile(str), bhk.gl(context), bhk.gm(context)), bgw.ga(context) + atp.bKk + ati.bJE, str2, Bitmap.CompressFormat.WEBP);
        } catch (Exception e) {
            bjm.e(TAG, "createBitmap exception");
            e.printStackTrace();
            return "";
        }
    }

    public static int gQ(String str) {
        try {
            return Integer.parseInt(str);
        } catch (NumberFormatException unused) {
            return 0;
        }
    }
}
