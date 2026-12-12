/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.s
 * 原始类名 : GradientStrokeContent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/s.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.PointF;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.support.v4.util.LongSparseArray;
import com.airbnb.lottie.model.content.GradientType;

/* compiled from: GradientStrokeContent.java */
/* loaded from: classes.dex */
public class GradientStrokeContent extends BaseStrokeContent {
    private static final int gO = 32;
    private final af<com.airbnb.lottie.model.content.c, com.airbnb.lottie.model.content.c> gN;
    private final LongSparseArray<LinearGradient> gP;
    private final LongSparseArray<RadialGradient> gQ;
    private final RectF gS;
    private final GradientType gT;
    private final af<PointF, PointF> gU;
    private final af<PointF, PointF> gV;
    private final int gW;
    private final String name;

    public s(com.airbnb.lottie.h hVar, com.airbnb.lottie.model.layer.a aVar, com.airbnb.lottie.model.content.e eVar) {
        super(hVar, aVar, eVar.cV().toPaintCap(), eVar.cW().toPaintJoin(), eVar.cZ(), eVar.cH(), eVar.cU(), eVar.cX(), eVar.cY());
        this.gP = new LongSparseArray<>();
        this.gQ = new LongSparseArray<>();
        this.gS = new RectF();
        this.name = eVar.getName();
        this.gT = eVar.cO();
        this.gW = (int) (hVar.getComposition().bn() / 32.0f);
        this.gN = eVar.cP().cB();
        this.gN.b(this);
        aVar.a(this.gN);
        this.gU = eVar.cQ().cB();
        this.gU.b(this);
        aVar.a(this.gU);
        this.gV = eVar.cR().cB();
        this.gV.b(this);
        aVar.a(this.gV);
    }

    @Override // def.l, def.o
    public void a(Canvas canvas, Matrix matrix, int i) {
        a(this.gS, matrix);
        if (this.gT == GradientType.Linear) {
            this.paint.setShader(bS());
        } else {
            this.paint.setShader(bT());
        }
        super.a(canvas, matrix, i);
    }

    @Override // def.m
    public String getName() {
        return this.name;
    }

    private LinearGradient bS() {
        long bU = bU();
        LinearGradient linearGradient = this.gP.get(bU);
        if (linearGradient != null) {
            return linearGradient;
        }
        PointF value = this.gU.getValue();
        PointF value2 = this.gV.getValue();
        com.airbnb.lottie.model.content.c value3 = this.gN.getValue();
        LinearGradient linearGradient2 = new LinearGradient((int) (this.gS.left + (this.gS.width() / 2.0f) + value.x), (int) (this.gS.top + (this.gS.height() / 2.0f) + value.y), (int) (this.gS.left + (this.gS.width() / 2.0f) + value2.x), (int) (this.gS.top + (this.gS.height() / 2.0f) + value2.y), value3.getColors(), value3.cN(), Shader.TileMode.CLAMP);
        this.gP.put(bU, linearGradient2);
        return linearGradient2;
    }

    private RadialGradient bT() {
        long bU = bU();
        RadialGradient radialGradient = this.gQ.get(bU);
        if (radialGradient != null) {
            return radialGradient;
        }
        PointF value = this.gU.getValue();
        PointF value2 = this.gV.getValue();
        com.airbnb.lottie.model.content.c value3 = this.gN.getValue();
        int[] colors = value3.getColors();
        float[] cN = value3.cN();
        RadialGradient radialGradient2 = new RadialGradient((int) (this.gS.left + (this.gS.width() / 2.0f) + value.x), (int) (this.gS.top + (this.gS.height() / 2.0f) + value.y), (float) Math.hypot(((int) ((this.gS.left + (this.gS.width() / 2.0f)) + value2.x)) - r4, ((int) ((this.gS.top + (this.gS.height() / 2.0f)) + value2.y)) - r0), colors, cN, Shader.TileMode.CLAMP);
        this.gQ.put(bU, radialGradient2);
        return radialGradient2;
    }

    private int bU() {
        int round = Math.round(this.gU.getProgress() * this.gW);
        int round2 = Math.round(this.gV.getProgress() * this.gW);
        int round3 = Math.round(this.gN.getProgress() * this.gW);
        int i = round != 0 ? 527 * round : 17;
        if (round2 != 0) {
            i = i * 31 * round2;
        }
        return round3 != 0 ? i * 31 * round3 : i;
    }
}
