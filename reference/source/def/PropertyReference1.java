/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cam
 * 原始类名 : PropertyReference1
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cam.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import kotlin.reflect.m;

/* compiled from: PropertyReference1.java */
/* loaded from: classes3.dex */
public abstract class PropertyReference1 extends PropertyReference implements kotlin.reflect.m {
    public cam() {
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public cam(Object obj) {
        super(obj);
    }

    @Override // def.byz
    protected kotlin.reflect.b computeReflected() {
        return car.a(this);
    }

    @Override // def.bxp
    public Object invoke(Object obj) {
        return get(obj);
    }

    @Override // kotlin.reflect.k
    public m.a getGetter() {
        return ((kotlin.reflect.m) getReflected()).getGetter();
    }

    @Override // kotlin.reflect.m
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public Object getDelegate(Object obj) {
        return ((kotlin.reflect.m) getReflected()).getDelegate(obj);
    }
}
