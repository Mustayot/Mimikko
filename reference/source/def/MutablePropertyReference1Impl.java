/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cae
 * 原始类名 : MutablePropertyReference1Impl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cae.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: MutablePropertyReference1Impl.java */
/* loaded from: classes3.dex */
public class MutablePropertyReference1Impl extends MutablePropertyReference1 {
    private final String name;
    private final kotlin.reflect.e owner;
    private final String signature;

    public cae(kotlin.reflect.e eVar, String str, String str2) {
        this.owner = eVar;
        this.name = str;
        this.signature = str2;
    }

    @Override // def.byz
    public kotlin.reflect.e getOwner() {
        return this.owner;
    }

    @Override // def.byz, kotlin.reflect.b
    public String getName() {
        return this.name;
    }

    @Override // def.byz
    public String getSignature() {
        return this.signature;
    }

    @Override // kotlin.reflect.m
    public Object get(Object obj) {
        return getGetter().call(obj);
    }

    @Override // kotlin.reflect.i
    public void set(Object obj, Object obj2) {
        getSetter().call(obj, obj2);
    }
}
