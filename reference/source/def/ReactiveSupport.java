/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bre
 * 原始类名 : ReactiveSupport
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bre.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.functions.Function;
import DoubleSupplier.reactivex.functions.Predicate;
import java.util.Collections;
import java.util.Set;

/* compiled from: ReactiveSupport.java */
/* loaded from: classes3.dex */
public final class ReactiveSupport {
    private static final brf dHj = new TransactionListenerSupplier();

    private bre() {
    }

    public static <S> bra<S> a(io.requery.a<S> aVar) {
        return new WrappedEntityStore(aVar);
    }

    static <T> Observable<brc<T>> a(final brc<T> brcVar) {
        final io.requery.query.element.k aIz = brcVar.aIz();
        brcVar.a(dHj);
        return dHj.aJp().filter(new Predicate<Set<io.requery.meta.r<?>>>() { // from class: def.bre.2
            @Override // io.reactivex.functions.Predicate
            /* renamed from: j, reason: merged with bridge method [inline-methods] */
            public boolean test(Set<io.requery.meta.r<?>> set) {
                return !Collections.disjoint(io.requery.query.element.k.this.aIW(), set) || io.requery.meta.u.b(io.requery.query.element.k.this.aIW(), set);
            }
        }).map(new Function<Set<io.requery.meta.r<?>>, brc<T>>() { // from class: def.bre.1
            @Override // io.reactivex.functions.Function
            /* renamed from: i, reason: merged with bridge method [inline-methods] */
            public brc<T> apply(Set<io.requery.meta.r<?>> set) {
                return brc.this;
            }
        }).startWith((Observable<R>) brcVar);
    }
}
