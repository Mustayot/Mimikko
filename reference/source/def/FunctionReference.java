/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bzn
 * 原始类名 : FunctionReference
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bzn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: FunctionReference.java */
/* loaded from: classes3.dex */
public class FunctionReference extends CallableReference implements FunctionBase, kotlin.reflect.f {
    private final int arity;

    public bzn(int i) {
        this.arity = i;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public bzn(int i, Object obj) {
        super(obj);
        this.arity = i;
    }

    @Override // def.bzl
    public int getArity() {
        return this.arity;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.byz
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public kotlin.reflect.f getReflected() {
        return (kotlin.reflect.f) super.getReflected();
    }

    @Override // def.byz
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    protected kotlin.reflect.b computeReflected() {
        return car.a(this);
    }

    @Override // kotlin.reflect.f
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public boolean isInline() {
        return getReflected().isInline();
    }

    @Override // kotlin.reflect.f
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public boolean isExternal() {
        return getReflected().isExternal();
    }

    @Override // kotlin.reflect.f
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public boolean isOperator() {
        return getReflected().isOperator();
    }

    @Override // kotlin.reflect.f
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public boolean isInfix() {
        return getReflected().isInfix();
    }

    @Override // kotlin.reflect.f
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public boolean isSuspend() {
        return getReflected().isSuspend();
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof FunctionReference) {
            bzn bznVar = (bzn) obj;
            if (getOwner() != null ? getOwner().equals(bznVar.getOwner()) : bznVar.getOwner() == null) {
                if (getName().equals(bznVar.getName()) && getSignature().equals(bznVar.getSignature()) && bzs.n(getBoundReceiver(), bznVar.getBoundReceiver())) {
                    return true;
                }
            }
            return false;
        }
        if (obj instanceof kotlin.reflect.f) {
            return obj.equals(compute());
        }
        return false;
    }

    public int hashCode() {
        return (((getOwner() == null ? 0 : getOwner().hashCode() * 31) + getName().hashCode()) * 31) + getSignature().hashCode();
    }

    public String toString() {
        kotlin.reflect.b compute = compute();
        if (compute != this) {
            return compute.toString();
        }
        if ("<init>".equals(getName())) {
            return "constructor (Kotlin reflection is not available)";
        }
        return "function " + getName() + " (Kotlin reflection is not available)";
    }
}
