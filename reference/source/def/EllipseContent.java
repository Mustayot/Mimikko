/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.p
 * 原始类名 : EllipseContent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/p.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Path;
import android.graphics.PointF;
import android.support.annotation.Nullable;
import com.airbnb.lottie.model.content.ShapeTrimPath;
import def.BaseKeyframeAnimation;
import java.util.List;

/* compiled from: EllipseContent.java */
/* loaded from: classes.dex */
public class EllipseContent implements BaseKeyframeAnimation.a, u, x {
    private static final float gI = 0.55228f;
    private final com.airbnb.lottie.h es;

    @Nullable
    private ad gE;
    private final af<?, PointF> gJ;
    private final af<?, PointF> gK;
    private final com.airbnb.lottie.model.content.a gL;
    private boolean gM;
    private final String name;
    private final Path path = new Path();

    public p(com.airbnb.lottie.h hVar, com.airbnb.lottie.model.layer.a aVar, com.airbnb.lottie.model.content.a aVar2) {
        this.name = aVar2.getName();
        this.es = hVar;
        this.gJ = aVar2.cL().cB();
        this.gK = aVar2.cE().cB();
        this.gL = aVar2;
        aVar.a(this.gJ);
        aVar.a(this.gK);
        this.gJ.b(this);
        this.gK.b(this);
    }

    @Override // def.af.a
    public void bP() {
        invalidate();
    }

    private void invalidate() {
        this.gM = false;
        this.es.invalidateSelf();
    }

    @Override // def.m
    public void b(List<m> list, List<m> list2) {
        for (int i = 0; i < list.size(); i++) {
            m mVar = list.get(i);
            if (mVar instanceof TrimPathContent) {
                ad adVar = (ad) mVar;
                if (adVar.bY() == ShapeTrimPath.Type.Simultaneously) {
                    this.gE = adVar;
                    this.gE.a(this);
                }
            }
        }
    }

    @Override // def.m
    public String getName() {
        return this.name;
    }

    @Override // def.x
    public Path getPath() {
        if (this.gM) {
            return this.path;
        }
        this.path.reset();
        PointF value = this.gJ.getValue();
        float f = value.x / 2.0f;
        float f2 = value.y / 2.0f;
        float f3 = f * gI;
        float f4 = gI * f2;
        this.path.reset();
        if (this.gL.cM()) {
            float f5 = -f2;
            this.path.moveTo(0.0f, f5);
            float f6 = 0.0f - f3;
            float f7 = -f;
            float f8 = 0.0f - f4;
            this.path.cubicTo(f6, f5, f7, f8, f7, 0.0f);
            float f9 = f4 + 0.0f;
            this.path.cubicTo(f7, f9, f6, f2, 0.0f, f2);
            float f10 = f3 + 0.0f;
            this.path.cubicTo(f10, f2, f, f9, f, 0.0f);
            this.path.cubicTo(f, f8, f10, f5, 0.0f, f5);
        } else {
            float f11 = -f2;
            this.path.moveTo(0.0f, f11);
            float f12 = f3 + 0.0f;
            float f13 = 0.0f - f4;
            this.path.cubicTo(f12, f11, f, f13, f, 0.0f);
            float f14 = f4 + 0.0f;
            this.path.cubicTo(f, f14, f12, f2, 0.0f, f2);
            float f15 = 0.0f - f3;
            float f16 = -f;
            this.path.cubicTo(f15, f2, f16, f14, f16, 0.0f);
            this.path.cubicTo(f16, f13, f15, f11, 0.0f, f11);
        }
        PointF value2 = this.gK.getValue();
        this.path.offset(value2.x, value2.y);
        this.path.close();
        dn.a(this.path, this.gE);
        this.gM = true;
        return this.path;
    }

    @Override // def.bf
    public void a(be beVar, int i, List<be> list, be beVar2) {
        dm.a(beVar, i, list, beVar2, this);
    }

    @Override // def.bf
    public <T> void a(T t, @Nullable dy<T> dyVar) {
        if (t == com.airbnb.lottie.l.fJ) {
            this.gJ.a(dyVar);
        } else if (t == com.airbnb.lottie.l.fK) {
            this.gK.a(dyVar);
        }
    }
}
