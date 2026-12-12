/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chu
 * 原始类名 : DaoLog
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.Log;

/* compiled from: DaoLog.java */
/* loaded from: classes3.dex */
public class DaoLog {
    public static final int ASSERT = 7;
    public static final int DEBUG = 3;
    public static final int ERROR = 6;
    public static final int INFO = 4;
    private static final String TAG = "greenDAO";
    public static final int VERBOSE = 2;
    public static final int WARN = 5;

    public static boolean sS(int i) {
        return Log.isLoggable(TAG, i);
    }

    public static String getStackTraceString(Throwable th) {
        return Log.getStackTraceString(th);
    }

    public static int F(int i, String str) {
        return Log.println(i, TAG, str);
    }

    public static int pt(String str) {
        return Log.v(TAG, str);
    }

    public static int g(String str, Throwable th) {
        return Log.v(TAG, str, th);
    }

    public static int d(String str) {
        return Log.d(TAG, str);
    }

    public static int h(String str, Throwable th) {
        return Log.d(TAG, str, th);
    }

    public static int pu(String str) {
        return Log.i(TAG, str);
    }

    public static int j(String str, Throwable th) {
        return Log.i(TAG, str, th);
    }

    public static int pv(String str) {
        return Log.w(TAG, str);
    }

    public static int w(String str, Throwable th) {
        return Log.w(TAG, str, th);
    }

    public static int S(Throwable th) {
        return Log.w(TAG, th);
    }

    public static int pw(String str) {
        return Log.w(TAG, str);
    }

    public static int k(String str, Throwable th) {
        return Log.e(TAG, str, th);
    }
}
