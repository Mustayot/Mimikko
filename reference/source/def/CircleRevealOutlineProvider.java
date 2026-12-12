/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.gm
 * 原始类名 : CircleRevealOutlineProvider
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/gm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: CircleRevealOutlineProvider.java */
/* loaded from: classes3.dex */
public class CircleRevealOutlineProvider extends RevealOutlineAnimation {
    private int Ra;
    private int Rb;
    private float Rc;
    private float Rd;

    @Override // def.gp
    public boolean oB() {
        return true;
    }

    public gm(int i, int i2, float f, float f2) {
        this.Ra = i;
        this.Rb = i2;
        this.Rc = f;
        this.Rd = f2;
    }

    @Override // def.gp
    public void setProgress(float f) {
        this.Ri = ((1.0f - f) * this.Rc) + (f * this.Rd);
        this.Rh.left = (int) (this.Ra - this.Ri);
        this.Rh.top = (int) (this.Rb - this.Ri);
        this.Rh.right = (int) (this.Ra + this.Ri);
        this.Rh.bottom = (int) (this.Rb + this.Ri);
    }
}
