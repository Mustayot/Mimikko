/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ie
 * 原始类名 : BinaryOperator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ie.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Comparator;

/* compiled from: BinaryOperator.java */
@it
/* loaded from: classes3.dex */
public interface BinaryOperator<T> extends BiFunction<T, T, T> {

    /* compiled from: BinaryOperator.java */
    public static class R {
        private a() {
        }

        public static <T> ie<T> l(final Comparator<? super T> comparator) {
            hu.requireNonNull(comparator);
            return new BinaryOperator<T>() { // from class: def.ie.a.1
                @Override // def.id
                public T apply(T t, T t2) {
                    return comparator.compare(t, t2) <= 0 ? t : t2;
                }
            };
        }

        public static <T> ie<T> m(final Comparator<? super T> comparator) {
            hu.requireNonNull(comparator);
            return new BinaryOperator<T>() { // from class: def.ie.a.2
                @Override // def.id
                public T apply(T t, T t2) {
                    return comparator.compare(t, t2) >= 0 ? t : t2;
                }
            };
        }
    }
}
