/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.y
 * 原始类名 : PolystarContent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/y.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Path;
import android.graphics.PointF;
import android.support.annotation.Nullable;
import com.airbnb.lottie.model.content.PolystarShape;
import com.airbnb.lottie.model.content.ShapeTrimPath;
import def.BaseKeyframeAnimation;
import java.util.List;

/* compiled from: PolystarContent.java */
/* loaded from: classes.dex */
public class PolystarContent implements BaseKeyframeAnimation.a, u, x {
    private static final float hb = 0.47829f;
    private static final float hc = 0.25f;
    private final com.airbnb.lottie.h es;

    @Nullable
    private ad gE;
    private final af<?, PointF> gK;
    private boolean gM;
    private final PolystarShape.Type hd;
    private final af<?, Float> he;
    private final af<?, Float> hf;

    @Nullable
    private final af<?, Float> hg;
    private final af<?, Float> hh;

    @Nullable
    private final af<?, Float> hi;
    private final af<?, Float> hj;
    private final String name;
    private final Path path = new Path();

    public y(com.airbnb.lottie.h hVar, com.airbnb.lottie.model.layer.a aVar, PolystarShape polystarShape) {
        this.es = hVar;
        this.name = polystarShape.getName();
        this.hd = polystarShape.dd();
        this.he = polystarShape.de().cB();
        this.gK = polystarShape.cE().cB();
        this.hf = polystarShape.cG().cB();
        this.hh = polystarShape.dg().cB();
        this.hj = polystarShape.di().cB();
        if (this.hd == PolystarShape.Type.Star) {
            this.hg = polystarShape.df().cB();
            this.hi = polystarShape.dh().cB();
        } else {
            this.hg = null;
            this.hi = null;
        }
        aVar.a(this.he);
        aVar.a(this.gK);
        aVar.a(this.hf);
        aVar.a(this.hh);
        aVar.a(this.hj);
        if (this.hd == PolystarShape.Type.Star) {
            aVar.a(this.hg);
            aVar.a(this.hi);
        }
        this.he.b(this);
        this.gK.b(this);
        this.hf.b(this);
        this.hh.b(this);
        this.hj.b(this);
        if (this.hd == PolystarShape.Type.Star) {
            this.hg.b(this);
            this.hi.b(this);
        }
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
        switch (this.hd) {
            case Star:
                bW();
                break;
            case Polygon:
                bX();
                break;
        }
        this.path.close();
        dn.a(this.path, this.gE);
        this.gM = true;
        return this.path;
    }

    @Override // def.m
    public String getName() {
        return this.name;
    }

    private void bW() {
        double d;
        float f;
        double d2;
        float f2;
        float f3;
        float f4;
        float f5;
        float f6;
        float f7;
        float f8;
        float f9;
        float floatValue = this.he.getValue().floatValue();
        double radians = Math.toRadians((this.hf == null ? 0.0d : this.hf.getValue().floatValue()) - 90.0d);
        double d3 = floatValue;
        Double.isNaN(d3);
        float f10 = (float) (6.283185307179586d / d3);
        float f11 = f10 / 2.0f;
        float f12 = floatValue - ((int) floatValue);
        if (f12 != 0.0f) {
            double d4 = (1.0f - f12) * f11;
            Double.isNaN(d4);
            radians += d4;
        }
        float floatValue2 = this.hh.getValue().floatValue();
        float floatValue3 = this.hg.getValue().floatValue();
        float floatValue4 = this.hi != null ? this.hi.getValue().floatValue() / 100.0f : 0.0f;
        float floatValue5 = this.hj != null ? this.hj.getValue().floatValue() / 100.0f : 0.0f;
        if (f12 != 0.0f) {
            f4 = ((floatValue2 - floatValue3) * f12) + floatValue3;
            double d5 = f4;
            double cos = Math.cos(radians);
            Double.isNaN(d5);
            d = d3;
            f2 = (float) (d5 * cos);
            double sin = Math.sin(radians);
            Double.isNaN(d5);
            f3 = (float) (d5 * sin);
            this.path.moveTo(f2, f3);
            double d6 = (f10 * f12) / 2.0f;
            Double.isNaN(d6);
            d2 = radians + d6;
            f = floatValue2;
        } else {
            d = d3;
            double d7 = floatValue2;
            double cos2 = Math.cos(radians);
            Double.isNaN(d7);
            float f13 = (float) (cos2 * d7);
            double sin2 = Math.sin(radians);
            Double.isNaN(d7);
            float f14 = (float) (d7 * sin2);
            this.path.moveTo(f13, f14);
            f = floatValue2;
            double d8 = f11;
            Double.isNaN(d8);
            d2 = radians + d8;
            f2 = f13;
            f3 = f14;
            f4 = 0.0f;
        }
        double ceil = Math.ceil(d) * 2.0d;
        int i = 0;
        double d9 = d2;
        float f15 = f2;
        float f16 = f3;
        boolean z = false;
        while (true) {
            double d10 = i;
            if (d10 < ceil) {
                float f17 = z ? f : floatValue3;
                float f18 = (f4 == 0.0f || d10 != ceil - 2.0d) ? f11 : (f10 * f12) / 2.0f;
                if (f4 == 0.0f || d10 != ceil - 1.0d) {
                    f5 = f10;
                } else {
                    f5 = f10;
                    f17 = f4;
                }
                double d11 = f17;
                double cos3 = Math.cos(d9);
                Double.isNaN(d11);
                float f19 = f4;
                float f20 = f18;
                float f21 = (float) (d11 * cos3);
                double sin3 = Math.sin(d9);
                Double.isNaN(d11);
                float f22 = (float) (d11 * sin3);
                if (floatValue4 == 0.0f && floatValue5 == 0.0f) {
                    this.path.lineTo(f21, f22);
                    f6 = floatValue3;
                    f7 = floatValue4;
                    f8 = floatValue5;
                    f9 = f20;
                } else {
                    float f23 = f16;
                    f6 = floatValue3;
                    f7 = floatValue4;
                    float f24 = f15;
                    double atan2 = (float) (Math.atan2(f23, f24) - 1.5707963267948966d);
                    float cos4 = (float) Math.cos(atan2);
                    float sin4 = (float) Math.sin(atan2);
                    f8 = floatValue5;
                    double atan22 = (float) (Math.atan2(f22, f21) - 1.5707963267948966d);
                    float cos5 = (float) Math.cos(atan22);
                    float sin5 = (float) Math.sin(atan22);
                    float f25 = z ? f7 : f8;
                    float f26 = z ? f8 : f7;
                    float f27 = z ? f6 : f;
                    float f28 = z ? f : f6;
                    float f29 = f27 * f25 * hb;
                    float f30 = cos4 * f29;
                    float f31 = f29 * sin4;
                    float f32 = f28 * f26 * hb;
                    float f33 = cos5 * f32;
                    float f34 = f32 * sin5;
                    if (f12 != 0.0f) {
                        if (i == 0) {
                            f30 *= f12;
                            f31 *= f12;
                        } else if (d10 == ceil - 1.0d) {
                            f33 *= f12;
                            f34 *= f12;
                        }
                    }
                    this.path.cubicTo(f24 - f30, f23 - f31, f21 + f33, f22 + f34, f21, f22);
                    f9 = f20;
                }
                double d12 = f9;
                Double.isNaN(d12);
                d9 += d12;
                z = !z;
                i++;
                f16 = f22;
                f15 = f21;
                f10 = f5;
                f4 = f19;
                floatValue3 = f6;
                floatValue4 = f7;
                floatValue5 = f8;
            } else {
                PointF value = this.gK.getValue();
                this.path.offset(value.x, value.y);
                this.path.close();
                return;
            }
        }
    }

    private void bX() {
        int i;
        double d;
        double d2;
        double d3;
        int floor = (int) Math.floor(this.he.getValue().floatValue());
        double radians = Math.toRadians((this.hf == null ? 0.0d : this.hf.getValue().floatValue()) - 90.0d);
        double d4 = floor;
        Double.isNaN(d4);
        float floatValue = this.hj.getValue().floatValue() / 100.0f;
        float floatValue2 = this.hh.getValue().floatValue();
        double d5 = floatValue2;
        double cos = Math.cos(radians);
        Double.isNaN(d5);
        float f = (float) (cos * d5);
        double sin = Math.sin(radians);
        Double.isNaN(d5);
        float f2 = (float) (sin * d5);
        this.path.moveTo(f, f2);
        double d6 = (float) (6.283185307179586d / d4);
        Double.isNaN(d6);
        double d7 = radians + d6;
        double ceil = Math.ceil(d4);
        int i2 = 0;
        while (i2 < ceil) {
            double cos2 = Math.cos(d7);
            Double.isNaN(d5);
            float f3 = (float) (cos2 * d5);
            double sin2 = Math.sin(d7);
            Double.isNaN(d5);
            double d8 = ceil;
            float f4 = (float) (d5 * sin2);
            if (floatValue != 0.0f) {
                d2 = d5;
                i = i2;
                d = d7;
                double atan2 = (float) (Math.atan2(f2, f) - 1.5707963267948966d);
                float cos3 = (float) Math.cos(atan2);
                float sin3 = (float) Math.sin(atan2);
                d3 = d6;
                double atan22 = (float) (Math.atan2(f4, f3) - 1.5707963267948966d);
                float f5 = floatValue2 * floatValue * 0.25f;
                this.path.cubicTo(f - (cos3 * f5), f2 - (sin3 * f5), f3 + (((float) Math.cos(atan22)) * f5), f4 + (f5 * ((float) Math.sin(atan22))), f3, f4);
            } else {
                i = i2;
                d = d7;
                d2 = d5;
                d3 = d6;
                this.path.lineTo(f3, f4);
            }
            Double.isNaN(d3);
            d7 = d + d3;
            i2 = i + 1;
            f2 = f4;
            f = f3;
            ceil = d8;
            d5 = d2;
            d6 = d3;
        }
        PointF value = this.gK.getValue();
        this.path.offset(value.x, value.y);
        this.path.close();
    }

    @Override // def.bf
    public void a(be beVar, int i, List<be> list, be beVar2) {
        dm.a(beVar, i, list, beVar2, this);
    }

    @Override // def.bf
    public <T> void a(T t, @Nullable dy<T> dyVar) {
        if (t == com.airbnb.lottie.l.fR) {
            this.he.a(dyVar);
            return;
        }
        if (t == com.airbnb.lottie.l.fS) {
            this.hf.a(dyVar);
            return;
        }
        if (t == com.airbnb.lottie.l.fK) {
            this.gK.a(dyVar);
            return;
        }
        if (t == com.airbnb.lottie.l.fT && this.hg != null) {
            this.hg.a(dyVar);
            return;
        }
        if (t == com.airbnb.lottie.l.fU) {
            this.hh.a(dyVar);
            return;
        }
        if (t == com.airbnb.lottie.l.fV && this.hi != null) {
            this.hi.a(dyVar);
        } else if (t == com.airbnb.lottie.l.fW) {
            this.hj.a(dyVar);
        }
    }
}
