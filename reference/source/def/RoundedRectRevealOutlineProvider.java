/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.gq
 * 原始类名 : RoundedRectRevealOutlineProvider
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/gq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Rect;

/* compiled from: RoundedRectRevealOutlineProvider.java */
/* loaded from: classes3.dex */
public class RoundedRectRevealOutlineProvider extends RevealOutlineAnimation {
    private final float Rm;
    private final float Rn;
    private final Rect Ro;
    private final Rect Rp;
    private final int Rq;

    public boolean oB() {
        return false;
    }

    public gq(float f, float f2, Rect rect, Rect rect2) {
        this(f, f2, rect, rect2, 3);
    }

    public gq(float f, float f2, Rect rect, Rect rect2, int i) {
        this.Rm = f;
        this.Rn = f2;
        this.Ro = rect;
        this.Rp = rect2;
        this.Rq = i;
    }

    @Override // def.gp
    public void setProgress(float f) {
        float f2 = 1.0f - f;
        this.Ri = (this.Rm * f2) + (this.Rn * f);
        this.Rh.left = (int) ((this.Ro.left * f2) + (this.Rp.left * f));
        this.Rh.top = (int) ((this.Ro.top * f2) + (this.Rp.top * f));
        if ((this.Rq & 1) == 0) {
            this.Rh.top = (int) (r1.top - this.Ri);
        }
        this.Rh.right = (int) ((this.Ro.right * f2) + (this.Rp.right * f));
        this.Rh.bottom = (int) ((f2 * this.Ro.bottom) + (f * this.Rp.bottom));
        if ((this.Rq & 2) == 0) {
            this.Rh.bottom = (int) (r5.bottom + this.Ri);
        }
    }
}
