/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.q
 * 原始类名 : FillContent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/q.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.support.annotation.Nullable;
import def.BaseKeyframeAnimation;
import java.util.ArrayList;
import java.util.List;

/* compiled from: FillContent.java */
/* loaded from: classes.dex */
public class FillContent implements BaseKeyframeAnimation.a, o, u {
    private final com.airbnb.lottie.h es;

    @Nullable
    private af<ColorFilter, ColorFilter> gC;
    private final af<Integer, Integer> gN;
    private final com.airbnb.lottie.model.layer.a gv;
    private final af<Integer, Integer> gz;
    private final String name;
    private final Path path = new Path();
    private final Paint paint = new Paint(1);
    private final List<x> gD = new ArrayList();

    public q(com.airbnb.lottie.h hVar, com.airbnb.lottie.model.layer.a aVar, com.airbnb.lottie.model.content.i iVar) {
        this.gv = aVar;
        this.name = iVar.getName();
        this.es = hVar;
        if (iVar.dp() == null || iVar.cH() == null) {
            this.gN = null;
            this.gz = null;
            return;
        }
        this.path.setFillType(iVar.getFillType());
        this.gN = iVar.dp().cB();
        this.gN.b(this);
        aVar.a(this.gN);
        this.gz = iVar.cH().cB();
        this.gz.b(this);
        aVar.a(this.gz);
    }

    @Override // def.af.a
    public void bP() {
        this.es.invalidateSelf();
    }

    @Override // def.m
    public void b(List<m> list, List<m> list2) {
        for (int i = 0; i < list2.size(); i++) {
            m mVar = list2.get(i);
            if (mVar instanceof PathContent) {
                this.gD.add((x) mVar);
            }
        }
    }

    @Override // def.m
    public String getName() {
        return this.name;
    }

    @Override // def.o
    public void a(Canvas canvas, Matrix matrix, int i) {
        com.airbnb.lottie.e.beginSection("FillContent#draw");
        this.paint.setColor(this.gN.getValue().intValue());
        this.paint.setAlpha(dm.clamp((int) ((((i / 255.0f) * this.gz.getValue().intValue()) / 100.0f) * 255.0f), 0, 255));
        if (this.gC != null) {
            this.paint.setColorFilter(this.gC.getValue());
        }
        this.path.reset();
        for (int i2 = 0; i2 < this.gD.size(); i2++) {
            this.path.addPath(this.gD.get(i2).getPath(), matrix);
        }
        canvas.drawPath(this.path, this.paint);
        com.airbnb.lottie.e.n("FillContent#draw");
    }

    @Override // def.o
    public void a(RectF rectF, Matrix matrix) {
        this.path.reset();
        for (int i = 0; i < this.gD.size(); i++) {
            this.path.addPath(this.gD.get(i).getPath(), matrix);
        }
        this.path.computeBounds(rectF, false);
        rectF.set(rectF.left - 1.0f, rectF.top - 1.0f, rectF.right + 1.0f, rectF.bottom + 1.0f);
    }

    @Override // def.bf
    public void a(be beVar, int i, List<be> list, be beVar2) {
        dm.a(beVar, i, list, beVar2, this);
    }

    @Override // def.bf
    public <T> void a(T t, @Nullable dy<T> dyVar) {
        if (t == com.airbnb.lottie.l.fD) {
            this.gN.a(dyVar);
            return;
        }
        if (t == com.airbnb.lottie.l.fG) {
            this.gz.a(dyVar);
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
}
