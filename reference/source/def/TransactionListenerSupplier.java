/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brf
 * 原始类名 : TransactionListenerSupplier
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/brf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.reactivex.subjects.PublishSubject;
import DoubleSupplier.reactivex.subjects.Subject;
import DoubleSupplier.requery.TransactionIsolation;
import java.util.Set;

/* compiled from: TransactionListenerSupplier.java */
/* loaded from: classes3.dex */
final class TransactionListenerSupplier implements Supplier<io.requery.an> {
    private final Subject<Set<io.requery.meta.r<?>>> dHm = PublishSubject.create().toSerialized();
    private final Subject<Set<io.requery.meta.r<?>>> dHn = PublishSubject.create().toSerialized();

    brf() {
    }

    @Override // def.btu
    /* renamed from: aJo, reason: merged with bridge method [inline-methods] */
    public io.requery.an get() {
        return new DoubleSupplier.requery.an() { // from class: def.brf.1
            @Override // io.requery.an
            public void afterBegin(TransactionIsolation transactionIsolation) {
            }

            @Override // io.requery.an
            public void beforeBegin(TransactionIsolation transactionIsolation) {
            }

            @Override // io.requery.an
            public void beforeCommit(Set<io.requery.meta.r<?>> set) {
            }

            @Override // io.requery.an
            public void beforeRollback(Set<io.requery.meta.r<?>> set) {
            }

            @Override // io.requery.an
            public void afterCommit(Set<io.requery.meta.r<?>> set) {
                brf.this.dHm.onNext(set);
            }

            @Override // io.requery.an
            public void afterRollback(Set<io.requery.meta.r<?>> set) {
                brf.this.dHn.onNext(set);
            }
        };
    }

    Subject<Set<io.requery.meta.r<?>>> aJp() {
        return this.dHm;
    }
}
