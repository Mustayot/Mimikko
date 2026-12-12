/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.an
 * 原始类名 : PathKeyframeAnimation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/an.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.PointF;
import java.util.List;

/* compiled from: PathKeyframeAnimation.java */
/* loaded from: classes3.dex */
public class PathKeyframeAnimation extends KeyframeAnimation<PointF> {
    private final PointF hD;
    private final float[] hE;
    private am hF;
    private PathMeasure hG;

    public an(List<? extends Keyframe<PointF>> list) {
        super(list);
        this.hD = new PointF();
        this.hE = new float[2];
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // def.af
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public PointF a(dp<PointF> dpVar, float f) {
        PointF pointF;
        am amVar = (am) dpVar;
        Path path = amVar.getPath();
        if (path == null) {
            return dpVar.ln;
        }
        if (this.hx != null && (pointF = (PointF) this.hx.b(amVar.eO, amVar.lq.floatValue(), amVar.ln, amVar.lo, ce(), f, getProgress())) != null) {
            return pointF;
        }
        if (this.hF != amVar) {
            this.hG = new PathMeasure(path, false);
            this.hF = amVar;
        }
        this.hG.getPosTan(f * this.hG.getLength(), this.hE, null);
        this.hD.set(this.hE[0], this.hE[1]);
        return this.hD;
    }
}
