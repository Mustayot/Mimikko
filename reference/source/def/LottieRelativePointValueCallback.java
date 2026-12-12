/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.dx
 * 原始类名 : LottieRelativePointValueCallback
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/dx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;
import android.support.annotation.NonNull;

/* compiled from: LottieRelativePointValueCallback.java */
/* loaded from: classes3.dex */
public class LottieRelativePointValueCallback extends LottieValueCallback<PointF> {
    private final PointF hD;

    public dx() {
        this.hD = new PointF();
    }

    public dx(@NonNull PointF pointF) {
        super(pointF);
        this.hD = new PointF();
    }

    @Override // def.dy
    /* renamed from: f, reason: merged with bridge method [inline-methods] */
    public final PointF a(dq<PointF> dqVar) {
        this.hD.set(dm.lerp(dqVar.ed().x, dqVar.ee().x, dqVar.eg()), dm.lerp(dqVar.ed().y, dqVar.ee().y, dqVar.eg()));
        PointF g = g(dqVar);
        this.hD.offset(g.x, g.y);
        return this.hD;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public PointF g(dq<PointF> dqVar) {
        if (this.value == 0) {
            throw new IllegalArgumentException("You must provide a static value in the constructor , call setValue, or override getValue.");
        }
        return (PointF) this.value;
    }
}
