/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.am
 * 原始类名 : PathKeyframe
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/am.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Path;
import android.graphics.PointF;
import android.support.annotation.Nullable;

/* compiled from: PathKeyframe.java */
/* loaded from: classes3.dex */
public class PathKeyframe extends Keyframe<PointF> {

    @Nullable
    private Path path;

    /* JADX WARN: Multi-variable type inference failed */
    public am(com.airbnb.lottie.f fVar, dp<PointF> dpVar) {
        super(fVar, dpVar.ln, dpVar.lo, dpVar.lp, dpVar.eO, dpVar.lq);
        boolean z = (this.lo == 0 || this.ln == 0 || !((PointF) this.ln).equals(((PointF) this.lo).x, ((PointF) this.lo).y)) ? false : true;
        if (this.lo == 0 || z) {
            return;
        }
        this.path = dn.a((PointF) this.ln, (PointF) this.lo, dpVar.lt, dpVar.lu);
    }

    @Nullable
    Path getPath() {
        return this.path;
    }
}
