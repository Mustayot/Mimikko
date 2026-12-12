/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bhq
 * 原始类名 : ThrottleHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bhq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.SystemClock;

/* compiled from: ThrottleHelper.java */
/* loaded from: classes3.dex */
public class ThrottleHelper {
    private static long cTH;
    private static long cTI;

    public static boolean auf() {
        long auh = auh();
        if (auh - cTH < 500) {
            cTH = auh;
            return true;
        }
        cTH = auh;
        return false;
    }

    public static boolean aug() {
        long auh = auh();
        if (auh - cTI < 500) {
            return true;
        }
        cTI = auh;
        return false;
    }

    public static boolean cD(long j) {
        long auh = auh();
        if (auh - cTI < j) {
            return true;
        }
        cTI = auh;
        return false;
    }

    public static boolean cE(long j) {
        long auh = auh();
        if (auh - cTH < j) {
            cTH = auh;
            return true;
        }
        cTH = auh;
        return false;
    }

    public static long auh() {
        return SystemClock.elapsedRealtime();
    }
}
