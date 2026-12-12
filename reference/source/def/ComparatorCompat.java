/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ho
 * 原始类名 : ComparatorCompat
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ho.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Collections;
import java.util.Comparator;

/* compiled from: ComparatorCompat.java */
/* loaded from: classes3.dex */
public final class ComparatorCompat<T> implements Comparator<T> {
    private static final ho<Comparable<Object>> apZ = new ComparatorCompat<>(new Comparator<Comparable<Object>>() { // from class: def.ho.1
        @Override // java.util.Comparator
        /* renamed from: b, reason: merged with bridge method [inline-methods] */
        public int compare(Comparable<Object> comparable, Comparable<Object> comparable2) {
            return comparable.compareTo(comparable2);
        }
    });
    private static final ho<Comparable<Object>> aqa = new ComparatorCompat<>(Collections.reverseOrder());
    private final Comparator<? super T> comparator;

    public static <T extends Comparable<? super T>> ho<T> tW() {
        return (ho<T>) apZ;
    }

    public static <T extends Comparable<? super T>> ho<T> tX() {
        return (ho<T>) aqa;
    }

    public static <T> Comparator<T> a(Comparator<T> comparator) {
        return Collections.reverseOrder(comparator);
    }

    public static <T> Comparator<T> a(final Comparator<? super T> comparator, final Comparator<? super T> comparator2) {
        hu.requireNonNull(comparator);
        hu.requireNonNull(comparator2);
        return new Comparator<T>() { // from class: def.ho.2
            @Override // java.util.Comparator
            public int compare(T t, T t2) {
                int compare = comparator.compare(t, t2);
                return compare != 0 ? compare : comparator2.compare(t, t2);
            }
        };
    }

    public static <T, U> ho<T> a(final is<? super T, ? extends U> isVar, final Comparator<? super U> comparator) {
        hu.requireNonNull(isVar);
        hu.requireNonNull(comparator);
        return new ComparatorCompat<>(new Comparator<T>() { // from class: def.ho.3
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public int compare(T t, T t2) {
                return comparator.compare(is.this.apply(t), is.this.apply(t2));
            }
        });
    }

    public static <T, U extends Comparable<? super U>> ho<T> d(final is<? super T, ? extends U> isVar) {
        hu.requireNonNull(isVar);
        return new ComparatorCompat<>(new Comparator<T>() { // from class: def.ho.4
            @Override // java.util.Comparator
            public int compare(T t, T t2) {
                return ((Comparable) is.this.apply(t)).compareTo((Comparable) is.this.apply(t2));
            }
        });
    }

    public static <T> ho<T> c(final kk<? super T> kkVar) {
        hu.requireNonNull(kkVar);
        return new ComparatorCompat<>(new Comparator<T>() { // from class: def.ho.5
            @Override // java.util.Comparator
            public int compare(T t, T t2) {
                return hu.ad(kk.this.applyAsInt(t), kk.this.applyAsInt(t2));
            }
        });
    }

    public static <T> ho<T> c(final kl<? super T> klVar) {
        hu.requireNonNull(klVar);
        return new ComparatorCompat<>(new Comparator<T>() { // from class: def.ho.6
            @Override // java.util.Comparator
            public int compare(T t, T t2) {
                return hu.g(kl.this.applyAsLong(t), kl.this.applyAsLong(t2));
            }
        });
    }

    public static <T> ho<T> c(final kj<? super T> kjVar) {
        hu.requireNonNull(kjVar);
        return new ComparatorCompat<>(new Comparator<T>() { // from class: def.ho.7
            @Override // java.util.Comparator
            public int compare(T t, T t2) {
                return Double.compare(kj.this.applyAsDouble(t), kj.this.applyAsDouble(t2));
            }
        });
    }

    public static <T> ho<T> tY() {
        return a(true, (Comparator) null);
    }

    public static <T> ho<T> b(Comparator<? super T> comparator) {
        return a(true, (Comparator) comparator);
    }

    public static <T> ho<T> tZ() {
        return a(false, (Comparator) null);
    }

    public static <T> ho<T> c(Comparator<? super T> comparator) {
        return a(false, (Comparator) comparator);
    }

    private static <T> ho<T> a(final boolean z, final Comparator<? super T> comparator) {
        return new ComparatorCompat<>(new Comparator<T>() { // from class: def.ho.8
            @Override // java.util.Comparator
            public int compare(T t, T t2) {
                if (t == null) {
                    if (t2 == null) {
                        return 0;
                    }
                    return z ? -1 : 1;
                }
                if (t2 == null) {
                    return z ? 1 : -1;
                }
                if (comparator == null) {
                    return 0;
                }
                return comparator.compare(t, t2);
            }
        });
    }

    public static <T> ho<T> d(Comparator<T> comparator) {
        return new ComparatorCompat<>(comparator);
    }

    public ho(Comparator<? super T> comparator) {
        this.comparator = comparator;
    }

    @Override // java.util.Comparator
    /* renamed from: ua, reason: merged with bridge method [inline-methods] */
    public ho<T> reversed() {
        return new ComparatorCompat<>(Collections.reverseOrder(this.comparator));
    }

    @Override // java.util.Comparator
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public ho<T> thenComparing(final Comparator<? super T> comparator) {
        hu.requireNonNull(comparator);
        return new ComparatorCompat<>(new Comparator<T>() { // from class: def.ho.9
            @Override // java.util.Comparator
            public int compare(T t, T t2) {
                int compare = ho.this.comparator.compare(t, t2);
                return compare != 0 ? compare : comparator.compare(t, t2);
            }
        });
    }

    public <U> ho<T> b(is<? super T, ? extends U> isVar, Comparator<? super U> comparator) {
        return thenComparing(a(isVar, comparator));
    }

    public <U extends Comparable<? super U>> ho<T> e(is<? super T, ? extends U> isVar) {
        return thenComparing(d(isVar));
    }

    public ho<T> d(kk<? super T> kkVar) {
        return thenComparing(c(kkVar));
    }

    public ho<T> d(kl<? super T> klVar) {
        return thenComparing(c(klVar));
    }

    public ho<T> d(kj<? super T> kjVar) {
        return thenComparing(c(kjVar));
    }

    public Comparator<T> comparator() {
        return this.comparator;
    }

    @Override // java.util.Comparator
    public int compare(T t, T t2) {
        return this.comparator.compare(t, t2);
    }
}
