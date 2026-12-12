/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bai
 * 原始类名 : Range
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bai.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import java.lang.Comparable;

/* compiled from: Range.java */
/* loaded from: classes3.dex */
public final class Range<T extends Comparable<? super T>> {
    private final T cuB;
    private final T cuC;

    public bai(T t, T t2) {
        this.cuB = (T) checkNotNull(t, "lower must not be null");
        this.cuC = (T) checkNotNull(t2, "upper must not be null");
        if (t.compareTo(t2) > 0) {
            throw new IllegalArgumentException("lower must be less than or equal to upper");
        }
    }

    public static <T extends Comparable<? super T>> bai<T> c(T t, T t2) {
        return new Range<>(t, t2);
    }

    public T getLower() {
        return this.cuB;
    }

    public T getUpper() {
        return this.cuC;
    }

    public boolean contains(T t) {
        checkNotNull(t, "value must not be null");
        return (t.compareTo(this.cuB) >= 0) && (t.compareTo(this.cuC) <= 0);
    }

    public boolean a(bai<T> baiVar) {
        checkNotNull(baiVar, "value must not be null");
        return (baiVar.cuB.compareTo(this.cuB) >= 0) && (baiVar.cuC.compareTo(this.cuC) <= 0);
    }

    public boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof Range)) {
            return false;
        }
        bai baiVar = (bai) obj;
        return this.cuB.equals(baiVar.cuB) && this.cuC.equals(baiVar.cuC);
    }

    public T clamp(T t) {
        checkNotNull(t, "value must not be null");
        if (t.compareTo(this.cuB) < 0) {
            return this.cuB;
        }
        return t.compareTo(this.cuC) > 0 ? this.cuC : t;
    }

    public bai<T> b(bai<T> baiVar) {
        checkNotNull(baiVar, "range must not be null");
        int compareTo = baiVar.cuB.compareTo(this.cuB);
        int compareTo2 = baiVar.cuC.compareTo(this.cuC);
        if (compareTo <= 0 && compareTo2 >= 0) {
            return this;
        }
        if (compareTo < 0 || compareTo2 > 0) {
            return c(compareTo <= 0 ? this.cuB : baiVar.cuB, compareTo2 >= 0 ? this.cuC : baiVar.cuC);
        }
        return baiVar;
    }

    public bai<T> d(T t, T t2) {
        checkNotNull(t, "lower must not be null");
        checkNotNull(t2, "upper must not be null");
        int compareTo = t.compareTo(this.cuB);
        int compareTo2 = t2.compareTo(this.cuC);
        if (compareTo <= 0 && compareTo2 >= 0) {
            return this;
        }
        if (compareTo <= 0) {
            t = this.cuB;
        }
        if (compareTo2 >= 0) {
            t2 = this.cuC;
        }
        return c(t, t2);
    }

    public bai<T> c(bai<T> baiVar) {
        checkNotNull(baiVar, "range must not be null");
        int compareTo = baiVar.cuB.compareTo(this.cuB);
        int compareTo2 = baiVar.cuC.compareTo(this.cuC);
        if (compareTo <= 0 && compareTo2 >= 0) {
            return baiVar;
        }
        if (compareTo < 0 || compareTo2 > 0) {
            return c(compareTo >= 0 ? this.cuB : baiVar.cuB, compareTo2 <= 0 ? this.cuC : baiVar.cuC);
        }
        return this;
    }

    public bai<T> e(T t, T t2) {
        checkNotNull(t, "lower must not be null");
        checkNotNull(t2, "upper must not be null");
        int compareTo = t.compareTo(this.cuB);
        int compareTo2 = t2.compareTo(this.cuC);
        if (compareTo >= 0 && compareTo2 <= 0) {
            return this;
        }
        if (compareTo >= 0) {
            t = this.cuB;
        }
        if (compareTo2 <= 0) {
            t2 = this.cuC;
        }
        return c(t, t2);
    }

    public bai<T> a(T t) {
        checkNotNull(t, "value must not be null");
        return e(t, t);
    }

    public String toString() {
        return String.format("[%s, %s]", this.cuB, this.cuC);
    }

    public int hashCode() {
        return f(this.cuB, this.cuC);
    }

    @NonNull
    public static <T> T checkNotNull(T t, Object obj) {
        if (t != null) {
            return t;
        }
        throw new NullPointerException(String.valueOf(obj));
    }

    public static <T> int f(T... tArr) {
        if (tArr == null) {
            return 0;
        }
        int length = tArr.length;
        int i = 1;
        for (int i2 = 0; i2 < length; i2++) {
            T t = tArr[i2];
            i = ((i << 5) - i) ^ (t == null ? 0 : t.hashCode());
        }
        return i;
    }
}
