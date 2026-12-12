/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hz
 * 原始类名 : OptionalLong
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.LongPredicate;
import java.util.NoSuchElementException;

/* compiled from: OptionalLong.java */
/* loaded from: classes3.dex */
public final class OptionalLong {
    private static final hz aqH = new OptionalLong();
    private final boolean aqE;
    private final long value;

    public static hz uR() {
        return aqH;
    }

    public static hz L(long j) {
        return new OptionalLong(j);
    }

    private hz() {
        this.aqE = false;
        this.value = 0L;
    }

    private hz(long j) {
        this.aqE = true;
        this.value = j;
    }

    public long getAsLong() {
        if (!this.aqE) {
            throw new NoSuchElementException("No value present");
        }
        return this.value;
    }

    public boolean isPresent() {
        return this.aqE;
    }

    public void c(jh jhVar) {
        if (this.aqE) {
            jhVar.accept(this.value);
        }
    }

    public void a(jh jhVar, Runnable runnable) {
        if (this.aqE) {
            jhVar.accept(this.value);
        } else {
            runnable.run();
        }
    }

    public hz d(jh jhVar) {
        c(jhVar);
        return this;
    }

    public hz q(Runnable runnable) {
        if (!isPresent()) {
            runnable.run();
        }
        return this;
    }

    public <R> R f(is<hz, R> isVar) {
        hu.requireNonNull(isVar);
        return isVar.apply(this);
    }

    public hz i(jj jjVar) {
        if (isPresent() && !jjVar.test(this.value)) {
            return uR();
        }
        return this;
    }

    public hz j(jj jjVar) {
        return i(jj.a.k(jjVar));
    }

    public hz b(jn jnVar) {
        if (!isPresent()) {
            return uR();
        }
        hu.requireNonNull(jnVar);
        return L(jnVar.applyAsLong(this.value));
    }

    public <U> hv<U> c(ji<U> jiVar) {
        if (!isPresent()) {
            return hv.uK();
        }
        hu.requireNonNull(jiVar);
        return hv.u(jiVar.apply(this.value));
    }

    public hy b(jm jmVar) {
        if (!isPresent()) {
            return hy.uP();
        }
        hu.requireNonNull(jmVar);
        return hy.bS(jmVar.applyAsInt(this.value));
    }

    public ht uS() {
        if (!isPresent()) {
            return ht.uA();
        }
        return ht.I(this.value);
    }

    public hz m(js<hz> jsVar) {
        if (isPresent()) {
            return this;
        }
        hu.requireNonNull(jsVar);
        return (hz) hu.requireNonNull(jsVar.get());
    }

    public long orElse(long j) {
        return this.aqE ? this.value : j;
    }

    public long b(jk jkVar) {
        return this.aqE ? this.value : jkVar.getAsLong();
    }

    public <X extends Throwable> long n(js<X> jsVar) throws Throwable {
        if (this.aqE) {
            return this.value;
        }
        throw jsVar.get();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof OptionalLong)) {
            return false;
        }
        hz hzVar = (hz) obj;
        if (this.aqE && hzVar.aqE) {
            if (this.value == hzVar.value) {
                return true;
            }
        } else if (this.aqE == hzVar.aqE) {
            return true;
        }
        return false;
    }

    public int hashCode() {
        if (this.aqE) {
            return hu.hashCode(Long.valueOf(this.value));
        }
        return 0;
    }

    public String toString() {
        return this.aqE ? String.format("OptionalLong[%s]", Long.valueOf(this.value)) : "OptionalLong.empty";
    }
}
