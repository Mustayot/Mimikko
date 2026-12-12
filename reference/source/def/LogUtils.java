/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bgl
 * 原始类名 : LogUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bgl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.util.Log;

/* compiled from: LogUtils.java */
/* loaded from: classes3.dex */
public class LogUtils {
    private static bgk cSL = new R();

    public static void a(@NonNull bgk bgkVar) {
        cSL = bgkVar;
    }

    public static boolean aB(String str) {
        return Log.isLoggable(str, 2);
    }

    public static void v(String str, String str2) {
        cSL.v(str, str2);
    }

    public static void d(String str, String str2) {
        cSL.d(str, str2);
    }

    public static void i(String str, String str2) {
        cSL.i(str, str2);
    }

    public static void w(String str, String str2) {
        cSL.w(str, str2);
    }

    public static void e(String str, String str2) {
        cSL.e(str, str2);
    }

    public static void e(String str, String str2, Throwable th) {
        cSL.e(str, str2, th);
    }

    /* compiled from: LogUtils.java */
    public static class R implements ILog {
        @Override // def.bgk
        public void v(String str, String str2) {
            Log.v(str, str2);
        }

        @Override // def.bgk
        public void d(String str, String str2) {
            Log.d(str, str2);
        }

        @Override // def.bgk
        public void i(String str, String str2) {
            Log.i(str, str2);
        }

        @Override // def.bgk
        public void w(String str, String str2) {
            Log.w(str, str2);
        }

        @Override // def.bgk
        public void e(String str, String str2) {
            Log.e(str, str2);
        }

        @Override // def.bgk
        public void e(String str, String str2, Throwable th) {
            Log.e(str, str2, th);
        }
    }
}
