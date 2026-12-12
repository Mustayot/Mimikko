/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cas
 * 原始类名 : ReflectionFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cas.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: ReflectionFactory.java */
/* loaded from: classes3.dex */
public class ReflectionFactory {
    private static final String dPG = "kotlin.jvm.functions.";

    public kotlin.reflect.f a(bzn bznVar) {
        return bznVar;
    }

    public kotlin.reflect.h a(cab cabVar) {
        return cabVar;
    }

    public kotlin.reflect.i a(cad cadVar) {
        return cadVar;
    }

    public kotlin.reflect.j a(caf cafVar) {
        return cafVar;
    }

    public kotlin.reflect.l a(cak cakVar) {
        return cakVar;
    }

    public kotlin.reflect.m a(cam camVar) {
        return camVar;
    }

    public kotlin.reflect.n a(cao caoVar) {
        return caoVar;
    }

    public kotlin.reflect.c aF(Class cls) {
        return new bzd(cls);
    }

    public kotlin.reflect.c k(Class cls, String str) {
        return new bzd(cls);
    }

    public kotlin.reflect.e l(Class cls, String str) {
        return new cah(cls, str);
    }

    public kotlin.reflect.c aG(Class cls) {
        return new bzd(cls);
    }

    public kotlin.reflect.c m(Class cls, String str) {
        return new bzd(cls);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public String a(bzt bztVar) {
        String obj = bztVar.getClass().getGenericInterfaces()[0].toString();
        return obj.startsWith(dPG) ? obj.substring(dPG.length()) : obj;
    }
}
