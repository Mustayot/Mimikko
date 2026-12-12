/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hv
 * 原始类名 : Optional
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.Predicate;
import java.util.NoSuchElementException;

/* compiled from: Optional.java */
/* loaded from: classes3.dex */
public class Optional<T> {
    private static final hv<?> aqA = new Optional<>();
    private final T value;

    public static <T> hv<T> t(T t) {
        return new Optional<>(t);
    }

    public static <T> hv<T> u(T t) {
        return t == null ? uK() : t(t);
    }

    public static <T> hv<T> uK() {
        return (hv<T>) aqA;
    }

    private hv() {
        this.value = null;
    }

    private hv(T t) {
        this.value = (T) hu.requireNonNull(t);
    }

    public T get() {
        if (this.value == null) {
            throw new NoSuchElementException("No value present");
        }
        return this.value;
    }

    public boolean isPresent() {
        return this.value != null;
    }

    public void c(ij<? super T> ijVar) {
        if (this.value != null) {
            ijVar.accept(this.value);
        }
    }

    public void a(ij<? super T> ijVar, Runnable runnable) {
        if (this.value != null) {
            ijVar.accept(this.value);
        } else {
            runnable.run();
        }
    }

    public hv<T> d(ij<? super T> ijVar) {
        c(ijVar);
        return this;
    }

    public hv<T> m(Runnable runnable) {
        if (this.value == null) {
            runnable.run();
        }
        return this;
    }

    public <R> R f(is<hv<T>, R> isVar) {
        hu.requireNonNull(isVar);
        return isVar.apply(this);
    }

    public hv<T> b(jr<? super T> jrVar) {
        if (isPresent() && !jrVar.test(this.value)) {
            return uK();
        }
        return this;
    }

    public hv<T> c(jr<? super T> jrVar) {
        return b(jr.a.m(jrVar));
    }

    public <U> hv<U> h(is<? super T, ? extends U> isVar) {
        return !isPresent() ? uK() : u(isVar.apply(this.value));
    }

    public hy e(kk<? super T> kkVar) {
        return !isPresent() ? hy.uP() : hy.bS(kkVar.applyAsInt(this.value));
    }

    public hz e(kl<? super T> klVar) {
        return !isPresent() ? hz.uR() : hz.L(klVar.applyAsLong(this.value));
    }

    public hx e(kj<? super T> kjVar) {
        return !isPresent() ? hx.uN() : hx.f(kjVar.applyAsDouble(this.value));
    }

    public <U> hv<U> i(is<? super T, hv<U>> isVar) {
        return !isPresent() ? uK() : (hv) hu.requireNonNull(isVar.apply(this.value));
    }

    public ib<T> uL() {
        return !isPresent() ? ib.uX() : ib.b(this.value);
    }

    public <R> hv<R> o(Class<R> cls) {
        hu.requireNonNull(cls);
        if (isPresent()) {
            return u(cls.isInstance(this.value) ? this.value : null);
        }
        return uK();
    }

    public hv<T> d(js<hv<T>> jsVar) {
        if (isPresent()) {
            return this;
        }
        hu.requireNonNull(jsVar);
        return (hv) hu.requireNonNull(jsVar.get());
    }

    public T orElse(T t) {
        return this.value != null ? this.value : t;
    }

    public T e(js<? extends T> jsVar) {
        return this.value != null ? this.value : jsVar.get();
    }

    public <X extends Throwable> T f(js<? extends X> jsVar) throws Throwable {
        if (this.value != null) {
            return this.value;
        }
        throw jsVar.get();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof Optional) {
            return hu.equals(this.value, ((hv) obj).value);
        }
        return false;
    }

    public int hashCode() {
        return hu.hashCode(this.value);
    }

    public String toString() {
        return this.value != null ? String.format("Optional[%s]", this.value) : "Optional.empty";
    }
}
