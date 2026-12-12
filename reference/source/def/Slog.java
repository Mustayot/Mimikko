/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cmq
 * 原始类名 : Slog
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cmq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.Log;

/* compiled from: Slog.java */
/* loaded from: classes3.dex */
public class Slog {
    public static boolean DEBUG = false;
    private static final String TAG = "skin-support";

    public static void i(String str) {
        if (DEBUG) {
            Log.i(TAG, str);
        }
    }

    public static void i(String str, String str2) {
        if (DEBUG) {
            Log.i(TAG, str + ": " + str2);
        }
    }

    public static void qs(String str) {
        Log.i(TAG, str);
    }

    public static void aZ(String str, String str2) {
        Log.i(TAG, str + ": " + str2);
    }
}
