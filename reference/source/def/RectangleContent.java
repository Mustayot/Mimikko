/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.z
 * 原始类名 : RectangleContent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/z.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.RectF;
import android.support.annotation.Nullable;
import com.airbnb.lottie.model.content.ShapeTrimPath;
import def.BaseKeyframeAnimation;
import java.util.List;

/* compiled from: RectangleContent.java */
/* loaded from: classes.dex */
public class RectangleContent implements BaseKeyframeAnimation.a, u, x {
    private final com.airbnb.lottie.h es;

    @Nullable
    private ad gE;
    private final af<?, PointF> gJ;
    private final af<?, PointF> gK;
    private boolean gM;
    private final af<?, Float> hl;
    private final String name;
    private final Path path = new Path();
    private final RectF gu = new RectF();

    @Override // def.bf
    public <T> void a(T t, @Nullable dy<T> dyVar) {
    }

    public z(com.airbnb.lottie.h hVar, com.airbnb.lottie.model.layer.a aVar, com.airbnb.lottie.model.content.f fVar) {
        this.name = fVar.getName();
        this.es = hVar;
        this.gK = fVar.cE().cB();
        this.gJ = fVar.cL().cB();
        this.hl = fVar.dj().cB();
        aVar.a(this.gK);
        aVar.a(this.gJ);
        aVar.a(this.hl);
        this.gK.b(this);
        this.gJ.b(this);
        this.hl.b(this);
    }

    @Override // def.m
    public String getName() {
        return this.name;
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

    @Override // def.x
    public Path getPath() {
        if (this.gM) {
            return this.path;
        }
        this.path.reset();
        PointF value = this.gJ.getValue();
        float f = value.x / 2.0f;
        float f2 = value.y / 2.0f;
        float floatValue = this.hl == null ? 0.0f : this.hl.getValue().floatValue();
        float min = Math.min(f, f2);
        if (floatValue > min) {
            floatValue = min;
        }
        PointF value2 = this.gK.getValue();
        this.path.moveTo(value2.x + f, (value2.y - f2) + floatValue);
        this.path.lineTo(value2.x + f, (value2.y + f2) - floatValue);
        if (floatValue > 0.0f) {
            float f3 = floatValue * 2.0f;
            this.gu.set((value2.x + f) - f3, (value2.y + f2) - f3, value2.x + f, value2.y + f2);
            this.path.arcTo(this.gu, 0.0f, 90.0f, false);
        }
        this.path.lineTo((value2.x - f) + floatValue, value2.y + f2);
        if (floatValue > 0.0f) {
            float f4 = floatValue * 2.0f;
            this.gu.set(value2.x - f, (value2.y + f2) - f4, (value2.x - f) + f4, value2.y + f2);
            this.path.arcTo(this.gu, 90.0f, 90.0f, false);
        }
        this.path.lineTo(value2.x - f, (value2.y - f2) + floatValue);
        if (floatValue > 0.0f) {
            float f5 = floatValue * 2.0f;
            this.gu.set(value2.x - f, value2.y - f2, (value2.x - f) + f5, (value2.y - f2) + f5);
            this.path.arcTo(this.gu, 180.0f, 90.0f, false);
        }
        this.path.lineTo((value2.x + f) - floatValue, value2.y - f2);
        if (floatValue > 0.0f) {
            float f6 = floatValue * 2.0f;
            this.gu.set((value2.x + f) - f6, value2.y - f2, value2.x + f, (value2.y - f2) + f6);
            this.path.arcTo(this.gu, 270.0f, 90.0f, false);
        }
        this.path.close();
        dn.a(this.path, this.gE);
        this.gM = true;
        return this.path;
    }

    @Override // def.bf
    public void a(be beVar, int i, List<be> list, be beVar2) {
        dm.a(beVar, i, list, beVar2, this);
    }
}
