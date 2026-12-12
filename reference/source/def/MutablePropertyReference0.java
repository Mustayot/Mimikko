/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cab
 * 原始类名 : MutablePropertyReference0
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cab.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import kotlin.reflect.h;
import kotlin.reflect.l;

/* compiled from: MutablePropertyReference0.java */
/* loaded from: classes3.dex */
public abstract class MutablePropertyReference0 extends MutablePropertyReference implements kotlin.reflect.h {
    public cab() {
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public cab(Object obj) {
        super(obj);
    }

    @Override // def.byz
    protected kotlin.reflect.b computeReflected() {
        return car.a(this);
    }

    @Override // def.bxo
    public Object invoke() {
        return get();
    }

    /* JADX WARN: Type inference failed for: r0v2, types: [kotlin.reflect.l$a] */
    @Override // kotlin.reflect.k
    public l.a getGetter() {
        return ((kotlin.reflect.h) getReflected()).getGetter();
    }

    @Override // kotlin.reflect.g
    public h.a getSetter() {
        return ((kotlin.reflect.h) getReflected()).getSetter();
    }

    @Override // kotlin.reflect.l
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public Object getDelegate() {
        return ((kotlin.reflect.h) getReflected()).getDelegate();
    }
}
