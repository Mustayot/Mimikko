/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bd
 * 原始类名 : FontCharacter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.RestrictTo;
import java.util.List;

/* compiled from: FontCharacter.java */
@RestrictTo({RestrictTo.Scope.LIBRARY})
/* loaded from: classes3.dex */
public class FontCharacter {
    private final String fontFamily;
    private final double ii;
    private final String is;
    private final List<com.airbnb.lottie.model.content.j> iu;
    private final char iw;
    private final double ix;

    public static int a(char c, String str, String str2) {
        return ((((0 + c) * 31) + str.hashCode()) * 31) + str2.hashCode();
    }

    public bd(List<com.airbnb.lottie.model.content.j> list, char c, double d, double d2, String str, String str2) {
        this.iu = list;
        this.iw = c;
        this.ii = d;
        this.ix = d2;
        this.is = str;
        this.fontFamily = str2;
    }

    public List<com.airbnb.lottie.model.content.j> cu() {
        return this.iu;
    }

    double cv() {
        return this.ii;
    }

    public double cw() {
        return this.ix;
    }

    String cs() {
        return this.is;
    }

    public int hashCode() {
        return a(this.iw, this.fontFamily, this.is);
    }
}
