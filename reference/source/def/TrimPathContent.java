/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ad
 * 原始类名 : TrimPathContent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ad.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.airbnb.lottie.model.content.ShapeTrimPath;
import def.BaseKeyframeAnimation;
import java.util.ArrayList;
import java.util.List;

/* compiled from: TrimPathContent.java */
/* loaded from: classes3.dex */
public class TrimPathContent implements BaseKeyframeAnimation.a, m {
    private final ShapeTrimPath.Type hr;
    private final af<?, Float> hs;
    private final af<?, Float> ht;
    private final af<?, Float> hu;
    private final List<af.a> listeners = new ArrayList();
    private final String name;

    @Override // def.m
    public void b(List<m> list, List<m> list2) {
    }

    public ad(com.airbnb.lottie.model.layer.a aVar, ShapeTrimPath shapeTrimPath) {
        this.name = shapeTrimPath.getName();
        this.hr = shapeTrimPath.bY();
        this.hs = shapeTrimPath.ds().cB();
        this.ht = shapeTrimPath.dr().cB();
        this.hu = shapeTrimPath.dl().cB();
        aVar.a(this.hs);
        aVar.a(this.ht);
        aVar.a(this.hu);
        this.hs.b(this);
        this.ht.b(this);
        this.hu.b(this);
    }

    @Override // def.af.a
    public void bP() {
        for (int i = 0; i < this.listeners.size(); i++) {
            this.listeners.get(i).bP();
        }
    }

    @Override // def.m
    public String getName() {
        return this.name;
    }

    void a(af.a aVar) {
        this.listeners.add(aVar);
    }

    ShapeTrimPath.Type bY() {
        return this.hr;
    }

    public af<?, Float> bZ() {
        return this.hs;
    }

    public af<?, Float> ca() {
        return this.ht;
    }

    public af<?, Float> cb() {
        return this.hu;
    }
}
