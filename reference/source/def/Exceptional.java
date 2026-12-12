/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hq
 * 原始类名 : Exceptional
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Exceptional.java */
/* loaded from: classes3.dex */
public class Exceptional<T> {
    private final Throwable throwable;
    private final T value;

    public static <T> hq<T> a(ki<T, Throwable> kiVar) {
        try {
            return new Exceptional<>(kiVar.get(), null);
        } catch (Throwable th) {
            return k(th);
        }
    }

    public static <T> hq<T> k(Throwable th) {
        return new Exceptional<>(null, th);
    }

    private hq(T t, Throwable th) {
        this.value = t;
        this.throwable = th;
    }

    public T get() {
        return this.value;
    }

    public boolean isPresent() {
        return this.throwable == null;
    }

    public T s(T t) {
        return this.throwable == null ? this.value : t;
    }

    public T b(js<? extends T> jsVar) {
        return this.throwable == null ? this.value : jsVar.get();
    }

    public hv<T> un() {
        return hv.u(this.value);
    }

    public Throwable getException() {
        return this.throwable;
    }

    public T uo() throws Throwable {
        if (this.throwable != null) {
            throw this.throwable;
        }
        return this.value;
    }

    public T up() throws RuntimeException {
        if (this.throwable != null) {
            throw new RuntimeException(this.throwable);
        }
        return this.value;
    }

    public <E extends Throwable> T l(E e) throws Throwable {
        if (this.throwable != null) {
            e.initCause(this.throwable);
            throw e;
        }
        return this.value;
    }

    public hq<T> c(js<hq<T>> jsVar) {
        if (this.throwable == null) {
            return this;
        }
        hu.requireNonNull(jsVar);
        return (hq) hu.requireNonNull(jsVar.get());
    }

    public <R> R f(is<hq<T>, R> isVar) {
        hu.requireNonNull(isVar);
        return isVar.apply(this);
    }

    public <U> hq<U> a(jy<? super T, ? extends U, Throwable> jyVar) {
        if (this.throwable != null) {
            return k(this.throwable);
        }
        hu.requireNonNull(jyVar);
        try {
            return new Exceptional<>(jyVar.apply(this.value), null);
        } catch (Throwable th) {
            return k(th);
        }
    }

    public hq<T> a(ij<? super T> ijVar) {
        if (this.throwable == null) {
            ijVar.accept(this.value);
        }
        return this;
    }

    public hq<T> b(ij<Throwable> ijVar) {
        if (this.throwable != null) {
            ijVar.accept(this.throwable);
        }
        return this;
    }

    public <E extends Throwable> hq<T> a(Class<E> cls, ij<? super E> ijVar) {
        if (this.throwable != null && cls.isAssignableFrom(this.throwable.getClass())) {
            ijVar.accept(this.throwable);
        }
        return this;
    }

    public hq<T> b(jy<Throwable, ? extends T, Throwable> jyVar) {
        if (this.throwable == null) {
            return this;
        }
        hu.requireNonNull(jyVar);
        try {
            return new Exceptional<>(jyVar.apply(this.throwable), null);
        } catch (Throwable th) {
            return k(th);
        }
    }

    public hq<T> g(is<Throwable, ? extends Exceptional<T>> isVar) {
        if (this.throwable == null) {
            return this;
        }
        hu.requireNonNull(isVar);
        return (hq) hu.requireNonNull(isVar.apply(this.throwable));
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof Exceptional)) {
            return false;
        }
        hq hqVar = (hq) obj;
        return hu.equals(this.value, hqVar.value) && hu.equals(this.throwable, hqVar.throwable);
    }

    public int hashCode() {
        return hu.hash(this.value, this.throwable);
    }

    public String toString() {
        if (this.throwable == null) {
            return String.format("Exceptional value %s", this.value);
        }
        return String.format("Exceptional throwable %s", this.throwable);
    }
}
