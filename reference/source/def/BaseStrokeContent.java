/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.l
 * 原始类名 : BaseStrokeContent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/l.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.DashPathEffect;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.RectF;
import android.support.annotation.CallSuper;
import android.support.annotation.Nullable;
import com.airbnb.lottie.model.content.ShapeTrimPath;
import def.BaseKeyframeAnimation;
import java.util.ArrayList;
import java.util.List;

/* compiled from: BaseStrokeContent.java */
/* loaded from: classes3.dex */
public abstract class BaseStrokeContent implements BaseKeyframeAnimation.a, o, u {
    private final com.airbnb.lottie.h es;
    private final List<af<?, Float>> gA;

    @Nullable
    private final af<?, Float> gB;

    @Nullable
    private af<ColorFilter, ColorFilter> gC;
    private final com.airbnb.lottie.model.layer.a gv;
    private final float[] gx;
    private final af<?, Float> gy;
    private final af<?, Integer> gz;
    private final PathMeasure gs = new PathMeasure();
    private final Path path = new Path();
    private final Path gt = new Path();
    private final RectF gu = new RectF();
    private final List<a> gw = new ArrayList();
    final Paint paint = new Paint(1);

    l(com.airbnb.lottie.h hVar, com.airbnb.lottie.model.layer.a aVar, Paint.Cap cap, Paint.Join join, float f, bl blVar, bj bjVar, List<bj> list, bj bjVar2) {
        this.es = hVar;
        this.gv = aVar;
        this.paint.setStyle(Paint.Style.STROKE);
        this.paint.setStrokeCap(cap);
        this.paint.setStrokeJoin(join);
        this.paint.setStrokeMiter(f);
        this.gz = blVar.cB();
        this.gy = bjVar.cB();
        if (bjVar2 == null) {
            this.gB = null;
        } else {
            this.gB = bjVar2.cB();
        }
        this.gA = new ArrayList(list.size());
        this.gx = new float[list.size()];
        for (int i = 0; i < list.size(); i++) {
            this.gA.add(list.get(i).cB());
        }
        aVar.a(this.gz);
        aVar.a(this.gy);
        for (int i2 = 0; i2 < this.gA.size(); i2++) {
            aVar.a(this.gA.get(i2));
        }
        if (this.gB != null) {
            aVar.a(this.gB);
        }
        this.gz.b(this);
        this.gy.b(this);
        for (int i3 = 0; i3 < list.size(); i3++) {
            this.gA.get(i3).b(this);
        }
        if (this.gB != null) {
            this.gB.b(this);
        }
    }

    @Override // def.af.a
    public void bP() {
        this.es.invalidateSelf();
    }

    @Override // def.m
    public void b(List<m> list, List<m> list2) {
        ad adVar = null;
        for (int size = list.size() - 1; size >= 0; size--) {
            m mVar = list.get(size);
            if (mVar instanceof TrimPathContent) {
                ad adVar2 = (ad) mVar;
                if (adVar2.bY() == ShapeTrimPath.Type.Individually) {
                    adVar = adVar2;
                }
            }
        }
        if (adVar != null) {
            adVar.a(this);
        }
        a aVar = null;
        for (int size2 = list2.size() - 1; size2 >= 0; size2--) {
            m mVar2 = list2.get(size2);
            if (mVar2 instanceof TrimPathContent) {
                ad adVar3 = (ad) mVar2;
                if (adVar3.bY() == ShapeTrimPath.Type.Individually) {
                    if (aVar != null) {
                        this.gw.add(aVar);
                    }
                    aVar = new R(adVar3);
                    adVar3.a(this);
                }
            }
            if (mVar2 instanceof PathContent) {
                if (aVar == null) {
                    aVar = new R(adVar);
                }
                aVar.gD.add((x) mVar2);
            }
        }
        if (aVar != null) {
            this.gw.add(aVar);
        }
    }

    public void a(Canvas canvas, Matrix matrix, int i) {
        com.airbnb.lottie.e.beginSection("StrokeContent#draw");
        this.paint.setAlpha(dm.clamp((int) ((((i / 255.0f) * this.gz.getValue().intValue()) / 100.0f) * 255.0f), 0, 255));
        this.paint.setStrokeWidth(this.gy.getValue().floatValue() * dn.b(matrix));
        if (this.paint.getStrokeWidth() <= 0.0f) {
            com.airbnb.lottie.e.n("StrokeContent#draw");
            return;
        }
        a(matrix);
        if (this.gC != null) {
            this.paint.setColorFilter(this.gC.getValue());
        }
        for (int i2 = 0; i2 < this.gw.size(); i2++) {
            a aVar = this.gw.get(i2);
            if (aVar.gE != null) {
                a(canvas, aVar, matrix);
            } else {
                com.airbnb.lottie.e.beginSection("StrokeContent#buildPath");
                this.path.reset();
                for (int size = aVar.gD.size() - 1; size >= 0; size--) {
                    this.path.addPath(((x) aVar.gD.get(size)).getPath(), matrix);
                }
                com.airbnb.lottie.e.n("StrokeContent#buildPath");
                com.airbnb.lottie.e.beginSection("StrokeContent#drawPath");
                canvas.drawPath(this.path, this.paint);
                com.airbnb.lottie.e.n("StrokeContent#drawPath");
            }
        }
        com.airbnb.lottie.e.n("StrokeContent#draw");
    }

    private void a(Canvas canvas, a aVar, Matrix matrix) {
        com.airbnb.lottie.e.beginSection("StrokeContent#applyTrimPath");
        if (aVar.gE == null) {
            com.airbnb.lottie.e.n("StrokeContent#applyTrimPath");
            return;
        }
        this.path.reset();
        for (int size = aVar.gD.size() - 1; size >= 0; size--) {
            this.path.addPath(((x) aVar.gD.get(size)).getPath(), matrix);
        }
        this.gs.setPath(this.path, false);
        float length = this.gs.getLength();
        while (this.gs.nextContour()) {
            length += this.gs.getLength();
        }
        float floatValue = (aVar.gE.cb().getValue().floatValue() * length) / 360.0f;
        float floatValue2 = ((aVar.gE.bZ().getValue().floatValue() * length) / 100.0f) + floatValue;
        float floatValue3 = ((aVar.gE.ca().getValue().floatValue() * length) / 100.0f) + floatValue;
        float f = 0.0f;
        for (int size2 = aVar.gD.size() - 1; size2 >= 0; size2--) {
            this.gt.set(((x) aVar.gD.get(size2)).getPath());
            this.gt.transform(matrix);
            this.gs.setPath(this.gt, false);
            float length2 = this.gs.getLength();
            if (floatValue3 > length) {
                float f2 = floatValue3 - length;
                if (f2 < f + length2 && f < f2) {
                    dn.a(this.gt, floatValue2 > length ? (floatValue2 - length) / length2 : 0.0f, Math.min(f2 / length2, 1.0f), 0.0f);
                    canvas.drawPath(this.gt, this.paint);
                    f += length2;
                }
            }
            float f3 = f + length2;
            if (f3 >= floatValue2 && f <= floatValue3) {
                if (f3 <= floatValue3 && floatValue2 < f) {
                    canvas.drawPath(this.gt, this.paint);
                } else {
                    dn.a(this.gt, floatValue2 < f ? 0.0f : (floatValue2 - f) / length2, floatValue3 <= f3 ? (floatValue3 - f) / length2 : 1.0f, 0.0f);
                    canvas.drawPath(this.gt, this.paint);
                }
            }
            f += length2;
        }
        com.airbnb.lottie.e.n("StrokeContent#applyTrimPath");
    }

    @Override // def.o
    public void a(RectF rectF, Matrix matrix) {
        com.airbnb.lottie.e.beginSection("StrokeContent#getBounds");
        this.path.reset();
        for (int i = 0; i < this.gw.size(); i++) {
            a aVar = this.gw.get(i);
            for (int i2 = 0; i2 < aVar.gD.size(); i2++) {
                this.path.addPath(((x) aVar.gD.get(i2)).getPath(), matrix);
            }
        }
        this.path.computeBounds(this.gu, false);
        float floatValue = this.gy.getValue().floatValue() / 2.0f;
        this.gu.set(this.gu.left - floatValue, this.gu.top - floatValue, this.gu.right + floatValue, this.gu.bottom + floatValue);
        rectF.set(this.gu);
        rectF.set(rectF.left - 1.0f, rectF.top - 1.0f, rectF.right + 1.0f, rectF.bottom + 1.0f);
        com.airbnb.lottie.e.n("StrokeContent#getBounds");
    }

    private void a(Matrix matrix) {
        com.airbnb.lottie.e.beginSection("StrokeContent#applyDashPattern");
        if (this.gA.isEmpty()) {
            com.airbnb.lottie.e.n("StrokeContent#applyDashPattern");
            return;
        }
        float b = dn.b(matrix);
        for (int i = 0; i < this.gA.size(); i++) {
            this.gx[i] = this.gA.get(i).getValue().floatValue();
            if (i % 2 == 0) {
                if (this.gx[i] < 1.0f) {
                    this.gx[i] = 1.0f;
                }
            } else if (this.gx[i] < 0.1f) {
                this.gx[i] = 0.1f;
            }
            float[] fArr = this.gx;
            fArr[i] = fArr[i] * b;
        }
        this.paint.setPathEffect(new DashPathEffect(this.gx, this.gB == null ? 0.0f : this.gB.getValue().floatValue()));
        com.airbnb.lottie.e.n("StrokeContent#applyDashPattern");
    }

    @Override // def.bf
    public void a(be beVar, int i, List<be> list, be beVar2) {
        dm.a(beVar, i, list, beVar2, this);
    }

    @CallSuper
    public <T> void a(T t, @Nullable dy<T> dyVar) {
        if (t == com.airbnb.lottie.l.fG) {
            this.gz.a(dyVar);
            return;
        }
        if (t == com.airbnb.lottie.l.fN) {
            this.gy.a(dyVar);
            return;
        }
        if (t == com.airbnb.lottie.l.ga) {
            if (dyVar == null) {
                this.gC = null;
                return;
            }
            this.gC = new ValueCallbackKeyframeAnimation(dyVar);
            this.gC.b(this);
            this.gv.a(this.gC);
        }
    }

    /* compiled from: BaseStrokeContent.java */
    private static final class R {
        private final List<x> gD;

        @Nullable
        private final ad gE;

        private a(@Nullable ad adVar) {
            this.gD = new ArrayList();
            this.gE = adVar;
        }
    }
}
