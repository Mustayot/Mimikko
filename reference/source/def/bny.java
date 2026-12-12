/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bny
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：IClickAnim.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bny.smali
 * ========================================================================= */
package def;

import android.graphics.Canvas;

/* compiled from: IClickAnim.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0002\bf\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J(\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\b2\u0006\u0010\n\u001a\u00020\b2\u0006\u0010\u000b\u001a\u00020\bH&J\u0010\u0010\f\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u000eH&J\u0018\u0010\u000f\u001a\u00020\u00032\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0011H&¨\u0006\u0013"}, aMD = {"Lcom/uchia/patternview/anims/IClickAnim;", "", "draw", "", "canvas", "Landroid/graphics/Canvas;", "setClickBounds", "left", "", "top", "right", "bottom", "setClickState", "state", "", "setHotspot", "x", "", "y", "patternview_release"}, k = 1)
/* loaded from: classes3.dex */
public interface bny {
    void draw(@cka Canvas canvas);

    void fT(boolean z);

    void setHotspot(float f, float f2);

    void u(int i, int i2, int i3, int i4);
}
