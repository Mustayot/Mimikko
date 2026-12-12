/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hx
 * 原始类名 : OptionalDouble
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.DoublePredicate;
import java.util.NoSuchElementException;

/* compiled from: OptionalDouble.java */
/* loaded from: classes3.dex */
public final class OptionalDouble {
    private static final hx aqF = new OptionalDouble();
    private final boolean aqE;
    private final double value;

    public static hx uN() {
        return aqF;
    }

    public static hx f(double d) {
        return new OptionalDouble(d);
    }

    private hx() {
        this.aqE = false;
        this.value = 0.0d;
    }

    private hx(double d) {
        this.aqE = true;
        this.value = d;
    }

    public double getAsDouble() {
        if (!this.aqE) {
            throw new NoSuchElementException("No value present");
        }
        return this.value;
    }

    public boolean isPresent() {
        return this.aqE;
    }

    public void c(il ilVar) {
        if (this.aqE) {
            ilVar.accept(this.value);
        }
    }

    public void a(il ilVar, Runnable runnable) {
        if (this.aqE) {
            ilVar.accept(this.value);
        } else {
            runnable.run();
        }
    }

    public hx d(il ilVar) {
        c(ilVar);
        return this;
    }

    public hx o(Runnable runnable) {
        if (!isPresent()) {
            runnable.run();
        }
        return this;
    }

    public <R> R f(is<hx, R> isVar) {
        hu.requireNonNull(isVar);
        return isVar.apply(this);
    }

    public hx i(in inVar) {
        if (isPresent() && !inVar.test(this.value)) {
            return uN();
        }
        return this;
    }

    public hx j(in inVar) {
        return i(in.a.k(inVar));
    }

    public hx b(ir irVar) {
        if (!isPresent()) {
            return uN();
        }
        hu.requireNonNull(irVar);
        return f(irVar.applyAsDouble(this.value));
    }

    public <U> hv<U> c(im<U> imVar) {
        if (!isPresent()) {
            return hv.uK();
        }
        hu.requireNonNull(imVar);
        return hv.u(imVar.apply(this.value));
    }

    public hy b(ip ipVar) {
        if (!isPresent()) {
            return hy.uP();
        }
        hu.requireNonNull(ipVar);
        return hy.bS(ipVar.applyAsInt(this.value));
    }

    public hz b(iq iqVar) {
        if (!isPresent()) {
            return hz.uR();
        }
        hu.requireNonNull(iqVar);
        return hz.L(iqVar.applyAsLong(this.value));
    }

    public hp uO() {
        if (!isPresent()) {
            return hp.ub();
        }
        return hp.e(this.value);
    }

    public hx i(js<hx> jsVar) {
        if (isPresent()) {
            return this;
        }
        hu.requireNonNull(jsVar);
        return (hx) hu.requireNonNull(jsVar.get());
    }

    public double orElse(double d) {
        return this.aqE ? this.value : d;
    }

    public double b(io ioVar) {
        return this.aqE ? this.value : ioVar.getAsDouble();
    }

    public <X extends Throwable> double j(js<X> jsVar) throws Throwable {
        if (this.aqE) {
            return this.value;
        }
        throw jsVar.get();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof OptionalDouble)) {
            return false;
        }
        hx hxVar = (hx) obj;
        if (this.aqE && hxVar.aqE) {
            if (Double.compare(this.value, hxVar.value) == 0) {
                return true;
            }
        } else if (this.aqE == hxVar.aqE) {
            return true;
        }
        return false;
    }

    public int hashCode() {
        if (this.aqE) {
            return hu.hashCode(Double.valueOf(this.value));
        }
        return 0;
    }

    public String toString() {
        return this.aqE ? String.format("OptionalDouble[%s]", Double.valueOf(this.value)) : "OptionalDouble.empty";
    }
}
