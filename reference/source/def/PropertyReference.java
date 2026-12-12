/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.caj
 * 原始类名 : PropertyReference
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/caj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: PropertyReference.java */
/* loaded from: classes3.dex */
public abstract class PropertyReference extends CallableReference implements kotlin.reflect.k {
    public caj() {
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public caj(Object obj) {
        super(obj);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.byz
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public kotlin.reflect.k getReflected() {
        return (kotlin.reflect.k) super.getReflected();
    }

    @Override // kotlin.reflect.k
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public boolean isLateinit() {
        return getReflected().isLateinit();
    }

    @Override // kotlin.reflect.k
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public boolean isConst() {
        return getReflected().isConst();
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof PropertyReference) {
            caj cajVar = (caj) obj;
            return getOwner().equals(cajVar.getOwner()) && getName().equals(cajVar.getName()) && getSignature().equals(cajVar.getSignature()) && bzs.n(getBoundReceiver(), cajVar.getBoundReceiver());
        }
        if (obj instanceof kotlin.reflect.k) {
            return obj.equals(compute());
        }
        return false;
    }

    public int hashCode() {
        return (((getOwner().hashCode() * 31) + getName().hashCode()) * 31) + getSignature().hashCode();
    }

    public String toString() {
        kotlin.reflect.b compute = compute();
        if (compute != this) {
            return compute.toString();
        }
        return "property " + getName() + " (Kotlin reflection is not available)";
    }
}
