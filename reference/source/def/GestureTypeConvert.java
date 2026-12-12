/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayj
 * 原始类名 : GestureTypeConvert
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ayj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.view.GravityCompat;

/* compiled from: GestureTypeConvert.java */
/* loaded from: classes3.dex */
public class GestureTypeConvert {
    public static int ls(int i) {
        switch (i) {
            case 0:
            default:
                return GravityCompat.START;
            case 1:
                return GravityCompat.END;
        }
    }

    public static int lt(int i) {
        switch (i) {
            case 2:
            default:
                return 0;
            case 3:
                return 1;
        }
    }

    public static int lu(int i) {
        switch (i) {
            case 2:
                return 3;
            case 3:
                return 2;
            default:
                return i;
        }
    }
}
