/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aa
 * 原始类名 : RepeaterContent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.RectF;
import android.support.annotation.Nullable;
import def.BaseKeyframeAnimation;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.ListIterator;

/* compiled from: RepeaterContent.java */
/* loaded from: classes3.dex */
public class RepeaterContent implements BaseKeyframeAnimation.a, o, t, u, x {
    private final com.airbnb.lottie.h es;
    private final com.airbnb.lottie.model.layer.a gv;
    private final af<Float, Float> hm;
    private final af<Float, Float> hn;
    private final at ho;
    private n hp;
    private final String name;
    private final Matrix matrix = new Matrix();
    private final Path path = new Path();

    public aa(com.airbnb.lottie.h hVar, com.airbnb.lottie.model.layer.a aVar, com.airbnb.lottie.model.content.g gVar) {
        this.es = hVar;
        this.gv = aVar;
        this.name = gVar.getName();
        this.hm = gVar.dk().cB();
        aVar.a(this.hm);
        this.hm.b(this);
        this.hn = gVar.dl().cB();
        aVar.a(this.hn);
        this.hn.b(this);
        this.ho = gVar.dm().cK();
        this.ho.a(aVar);
        this.ho.a(this);
    }

    @Override // def.t
    public void a(ListIterator<m> listIterator) {
        if (this.hp != null) {
            return;
        }
        while (listIterator.hasPrevious() && listIterator.previous() != this) {
        }
        ArrayList arrayList = new ArrayList();
        while (listIterator.hasPrevious()) {
            arrayList.add(listIterator.previous());
            listIterator.remove();
        }
        Collections.reverse(arrayList);
        this.hp = new ContentGroup(this.es, this.gv, "Repeater", arrayList, null);
    }

    @Override // def.m
    public String getName() {
        return this.name;
    }

    @Override // def.m
    public void b(List<m> list, List<m> list2) {
        this.hp.b(list, list2);
    }

    @Override // def.x
    public Path getPath() {
        Path path = this.hp.getPath();
        this.path.reset();
        float floatValue = this.hm.getValue().floatValue();
        float floatValue2 = this.hn.getValue().floatValue();
        for (int i = ((int) floatValue) - 1; i >= 0; i--) {
            this.matrix.set(this.ho.c(i + floatValue2));
            this.path.addPath(path, this.matrix);
        }
        return this.path;
    }

    @Override // def.o
    public void a(Canvas canvas, Matrix matrix, int i) {
        float floatValue = this.hm.getValue().floatValue();
        float floatValue2 = this.hn.getValue().floatValue();
        float floatValue3 = this.ho.cn().getValue().floatValue() / 100.0f;
        float floatValue4 = this.ho.co().getValue().floatValue() / 100.0f;
        for (int i2 = ((int) floatValue) - 1; i2 >= 0; i2--) {
            this.matrix.set(matrix);
            float f = i2;
            this.matrix.preConcat(this.ho.c(f + floatValue2));
            this.hp.a(canvas, this.matrix, (int) (i * dm.lerp(floatValue3, floatValue4, f / floatValue)));
        }
    }

    @Override // def.o
    public void a(RectF rectF, Matrix matrix) {
        this.hp.a(rectF, matrix);
    }

    @Override // def.af.a
    public void bP() {
        this.es.invalidateSelf();
    }

    @Override // def.bf
    public void a(be beVar, int i, List<be> list, be beVar2) {
        dm.a(beVar, i, list, beVar2, this);
    }

    @Override // def.bf
    public <T> void a(T t, @Nullable dy<T> dyVar) {
        if (this.ho.b(t, dyVar)) {
            return;
        }
        if (t == com.airbnb.lottie.l.fP) {
            this.hm.a(dyVar);
        } else if (t == com.airbnb.lottie.l.fQ) {
            this.hn.a(dyVar);
        }
    }
}
