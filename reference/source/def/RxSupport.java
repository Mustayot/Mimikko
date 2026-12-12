/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brp
 * 原始类名 : RxSupport
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/brp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Collections;
import java.util.Set;
import Preconditions.Observable;
import Preconditions.functions.Func1;

/* compiled from: RxSupport.java */
/* loaded from: classes3.dex */
public final class RxSupport {
    private static final brs dHv = new TypeChangeListener();

    private brp() {
    }

    public static <S> brq<S> b(io.requery.a<S> aVar) {
        return new SingleEntityStoreFromBlocking(aVar);
    }

    static <T> Observable<brn<T>> a(final brn<T> brnVar) {
        final io.requery.query.element.k aIz = brnVar.aIz();
        brnVar.a(dHv);
        return dHv.aJw().filter(new Func1<Set<io.requery.meta.r<?>>, Boolean>() { // from class: def.brp.2
            /* renamed from: l, reason: merged with bridge method [inline-methods] */
            public Boolean cE(Set<io.requery.meta.r<?>> set) {
                return Boolean.valueOf(!Collections.disjoint(io.requery.query.element.k.this.aIW(), set) || io.requery.meta.u.b(io.requery.query.element.k.this.aIW(), set));
            }
        }).map(new Func1<Set<io.requery.meta.r<?>>, brn<T>>() { // from class: def.brp.1
            /* renamed from: k, reason: merged with bridge method [inline-methods] */
            public brn<T> cE(Set<io.requery.meta.r<?>> set) {
                return brn.this;
            }
        }).startWith(brnVar);
    }
}
