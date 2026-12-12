/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ab
 * 原始类名 : ShapeContent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ab.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Path;
import android.support.annotation.Nullable;
import com.airbnb.lottie.model.content.ShapeTrimPath;
import def.BaseKeyframeAnimation;
import java.util.List;

/* compiled from: ShapeContent.java */
/* loaded from: classes3.dex */
public class ShapeContent implements BaseKeyframeAnimation.a, x {
    private final com.airbnb.lottie.h es;

    @Nullable
    private ad gE;
    private boolean gM;
    private final af<?, Path> hq;
    private final String name;
    private final Path path = new Path();

    public ab(com.airbnb.lottie.h hVar, com.airbnb.lottie.model.layer.a aVar, com.airbnb.lottie.model.content.k kVar) {
        this.name = kVar.getName();
        this.es = hVar;
        this.hq = kVar.dq().cB();
        aVar.a(this.hq);
        this.hq.b(this);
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
        this.path.set(this.hq.getValue());
        this.path.setFillType(Path.FillType.EVEN_ODD);
        dn.a(this.path, this.gE);
        this.gM = true;
        return this.path;
    }

    @Override // def.m
    public String getName() {
        return this.name;
    }
}
