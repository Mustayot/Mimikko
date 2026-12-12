/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bjm
 * 原始类名 : MLog
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bjm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.Log;

/* compiled from: MLog.java */
/* loaded from: classes3.dex */
public class MLog {
    public static final String TAG = "MimikkoUI";
    private static final boolean cXW = aB(TAG);
    private static boolean cXX = cXW;

    public static boolean aB(String str) {
        return Log.isLoggable(str, 2);
    }

    public static void setDebug(boolean z) {
        cXX = z;
    }

    public static boolean avn() {
        return cXX;
    }

    public static void avo() {
        cXX = cXW;
    }

    public static void m(String[] strArr) {
        if (cXW || strArr == null || strArr.length == 0) {
            return;
        }
        if (strArr[0].contains("open")) {
            cXX = true;
        } else if (strArr[0].contains("close")) {
            avo();
        }
    }

    public static void v(String str, String str2) {
        if (cXX) {
            Log.v(TAG, str + " " + str2);
        }
    }

    public static void i(String str) {
        if (cXX) {
            Log.i(TAG, str);
        }
    }

    public static void i(String str, String str2) {
        Log.i(TAG, str + " " + str2);
    }

    public static void d(String str) {
        if (cXX) {
            Log.d(TAG, str);
        }
    }

    public static void d(String str, String str2) {
        if (cXX) {
            Log.d(TAG, str + " " + str2);
        }
    }

    public static void w(String str) {
        Log.w(TAG, str);
    }

    public static void w(String str, String str2) {
        w(str + " " + str2);
    }

    public static void e(String str) {
        Log.e(TAG, str);
    }

    public static void e(String str, String str2) {
        e(str + " " + str2);
    }

    public static void e(String str, String str2, Throwable th) {
        e(str + " " + str2, th);
    }

    public static void e(String str, Throwable th) {
        Log.e(TAG, str, th);
    }

    public static Throwable avp() {
        StackTraceElement[] stackTrace = new Throwable().getStackTrace();
        Throwable th = new Throwable();
        th.setStackTrace(stackTrace);
        return th;
    }
}
