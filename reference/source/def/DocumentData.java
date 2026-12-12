/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bb
 * 原始类名 : DocumentData
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.ColorInt;
import android.support.annotation.RestrictTo;

/* compiled from: DocumentData.java */
@RestrictTo({RestrictTo.Scope.LIBRARY})
/* loaded from: classes3.dex */
public class DocumentData {

    @ColorInt
    public final int color;
    public final String ih;
    public final double ii;
    final int ij;
    public final int ik;
    final double il;
    public final double im;

    /* renamed from: io, reason: collision with root package name */
    public final double f9io;
    public final boolean iq;

    @ColorInt
    public final int strokeColor;
    public final String text;

    public bb(String str, String str2, double d, int i, int i2, double d2, double d3, @ColorInt int i3, @ColorInt int i4, double d4, boolean z) {
        this.text = str;
        this.ih = str2;
        this.ii = d;
        this.ij = i;
        this.ik = i2;
        this.il = d2;
        this.im = d3;
        this.color = i3;
        this.strokeColor = i4;
        this.f9io = d4;
        this.iq = z;
    }

    public int hashCode() {
        double hashCode = ((this.text.hashCode() * 31) + this.ih.hashCode()) * 31;
        double d = this.ii;
        Double.isNaN(hashCode);
        int i = (((((int) (hashCode + d)) * 31) + this.ij) * 31) + this.ik;
        long doubleToLongBits = Double.doubleToLongBits(this.il);
        return (((i * 31) + ((int) (doubleToLongBits ^ (doubleToLongBits >>> 32)))) * 31) + this.color;
    }
}
