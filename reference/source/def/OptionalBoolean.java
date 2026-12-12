/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hw
 * 原始类名 : OptionalBoolean
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.BooleanPredicate;
import java.util.NoSuchElementException;

/* compiled from: OptionalBoolean.java */
/* loaded from: classes3.dex */
public final class OptionalBoolean {
    private static final hw aqB = new OptionalBoolean();
    private static final hw aqC = new OptionalBoolean(true);
    private static final hw aqD = new OptionalBoolean(false);
    private final boolean aqE;
    private final boolean value;

    public static hw uM() {
        return aqB;
    }

    public static hw aX(boolean z) {
        return z ? aqC : aqD;
    }

    private hw() {
        this.aqE = false;
        this.value = false;
    }

    private hw(boolean z) {
        this.aqE = true;
        this.value = z;
    }

    public boolean getAsBoolean() {
        if (!this.aqE) {
            throw new NoSuchElementException("No value present");
        }
        return this.value;
    }

    public boolean isPresent() {
        return this.aqE;
    }

    public void a(InterfaceC0164if interfaceC0164if) {
        if (this.aqE) {
            interfaceC0164if.aZ(this.value);
        }
    }

    public void a(InterfaceC0164if interfaceC0164if, Runnable runnable) {
        if (this.aqE) {
            interfaceC0164if.aZ(this.value);
        } else {
            runnable.run();
        }
    }

    public hw b(InterfaceC0164if interfaceC0164if) {
        a(interfaceC0164if);
        return this;
    }

    public hw n(Runnable runnable) {
        if (!isPresent()) {
            runnable.run();
        }
        return this;
    }

    public <R> R f(is<hw, R> isVar) {
        hu.requireNonNull(isVar);
        return isVar.apply(this);
    }

    public hw a(ih ihVar) {
        if (isPresent() && !ihVar.bb(this.value)) {
            return uM();
        }
        return this;
    }

    public hw b(ih ihVar) {
        return a(ih.a.d(ihVar));
    }

    public hw c(ih ihVar) {
        if (!isPresent()) {
            return uM();
        }
        hu.requireNonNull(ihVar);
        return aX(ihVar.bb(this.value));
    }

    public <U> hv<U> a(ig<U> igVar) {
        if (!isPresent()) {
            return hv.uK();
        }
        hu.requireNonNull(igVar);
        return hv.u(igVar.ba(this.value));
    }

    public hw g(js<hw> jsVar) {
        if (isPresent()) {
            return this;
        }
        hu.requireNonNull(jsVar);
        return (hw) hu.requireNonNull(jsVar.get());
    }

    public boolean aY(boolean z) {
        return this.aqE ? this.value : z;
    }

    public boolean a(ii iiVar) {
        return this.aqE ? this.value : iiVar.getAsBoolean();
    }

    public <X extends Throwable> boolean h(js<X> jsVar) throws Throwable {
        if (this.aqE) {
            return this.value;
        }
        throw jsVar.get();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof OptionalBoolean)) {
            return false;
        }
        hw hwVar = (hw) obj;
        if (this.aqE && hwVar.aqE) {
            if (this.value == hwVar.value) {
                return true;
            }
        } else if (this.aqE == hwVar.aqE) {
            return true;
        }
        return false;
    }

    public int hashCode() {
        if (this.aqE) {
            return this.value ? 1231 : 1237;
        }
        return 0;
    }

    public String toString() {
        return this.aqE ? this.value ? "OptionalBoolean[true]" : "OptionalBoolean[false]" : "OptionalBoolean.empty";
    }
}
