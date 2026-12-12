/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hy
 * 原始类名 : OptionalInt
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.IntPredicate;
import java.util.NoSuchElementException;

/* compiled from: OptionalInt.java */
/* loaded from: classes3.dex */
public final class OptionalInt {
    private static final hy aqG = new OptionalInt();
    private final boolean aqE;
    private final int value;

    private hy() {
        this.aqE = false;
        this.value = 0;
    }

    public static hy uP() {
        return aqG;
    }

    private hy(int i) {
        this.aqE = true;
        this.value = i;
    }

    public static hy bS(int i) {
        return new OptionalInt(i);
    }

    public int getAsInt() {
        if (!this.aqE) {
            throw new NoSuchElementException("No value present");
        }
        return this.value;
    }

    public boolean isPresent() {
        return this.aqE;
    }

    public void c(iz izVar) {
        if (this.aqE) {
            izVar.accept(this.value);
        }
    }

    public void a(iz izVar, Runnable runnable) {
        if (this.aqE) {
            izVar.accept(this.value);
        } else {
            runnable.run();
        }
    }

    public hy d(iz izVar) {
        c(izVar);
        return this;
    }

    public hy p(Runnable runnable) {
        if (!isPresent()) {
            runnable.run();
        }
        return this;
    }

    public <R> R f(is<hy, R> isVar) {
        hu.requireNonNull(isVar);
        return isVar.apply(this);
    }

    public hy i(jb jbVar) {
        if (isPresent() && !jbVar.test(this.value)) {
            return uP();
        }
        return this;
    }

    public hy j(jb jbVar) {
        return i(jb.a.k(jbVar));
    }

    public hy b(jf jfVar) {
        return !isPresent() ? uP() : bS(jfVar.applyAsInt(this.value));
    }

    public <U> hv<U> c(ja<U> jaVar) {
        return !isPresent() ? hv.uK() : hv.u(jaVar.apply(this.value));
    }

    public hz b(je jeVar) {
        return !isPresent() ? hz.uR() : hz.L(jeVar.applyAsLong(this.value));
    }

    public hx b(jd jdVar) {
        return !isPresent() ? hx.uN() : hx.f(jdVar.applyAsDouble(this.value));
    }

    public hs uQ() {
        return !isPresent() ? hs.uq() : hs.bP(this.value);
    }

    public hy k(js<hy> jsVar) {
        if (isPresent()) {
            return this;
        }
        hu.requireNonNull(jsVar);
        return (hy) hu.requireNonNull(jsVar.get());
    }

    public int orElse(int i) {
        return this.aqE ? this.value : i;
    }

    public int b(jc jcVar) {
        return this.aqE ? this.value : jcVar.getAsInt();
    }

    public <X extends Throwable> int l(js<X> jsVar) throws Throwable {
        if (this.aqE) {
            return this.value;
        }
        throw jsVar.get();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof OptionalInt)) {
            return false;
        }
        hy hyVar = (hy) obj;
        if (this.aqE && hyVar.aqE) {
            if (this.value == hyVar.value) {
                return true;
            }
        } else if (this.aqE == hyVar.aqE) {
            return true;
        }
        return false;
    }

    public int hashCode() {
        if (this.aqE) {
            return this.value;
        }
        return 0;
    }

    public String toString() {
        return this.aqE ? String.format("OptionalInt[%s]", Integer.valueOf(this.value)) : "OptionalInt.empty";
    }
}
