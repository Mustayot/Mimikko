/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bc
 * 原始类名 : Font
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.RestrictTo;

/* compiled from: Font.java */
@RestrictTo({RestrictTo.Scope.LIBRARY})
/* loaded from: classes3.dex */
public class Font {
    private final float ascent;
    private final String ir;
    private final String is;
    private final String name;

    public bc(String str, String str2, String str3, float f) {
        this.ir = str;
        this.name = str2;
        this.is = str3;
        this.ascent = f;
    }

    public String getFamily() {
        return this.ir;
    }

    public String getName() {
        return this.name;
    }

    public String cs() {
        return this.is;
    }

    float ct() {
        return this.ascent;
    }
}
