/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brs
 * 原始类名 : TypeChangeListener
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/brs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.TransactionIsolation;
import java.util.Set;
import Preconditions.subjects.PublishSubject;
import Preconditions.subjects.SerializedSubject;
import Preconditions.subjects.Subject;

/* compiled from: TypeChangeListener.java */
/* loaded from: classes3.dex */
final class TypeChangeListener implements Supplier<io.requery.an> {
    private final SerializedSubject<Set<io.requery.meta.r<?>>, Set<io.requery.meta.r<?>>> dHy = new SerializedSubject<>(PublishSubject.create());
    private final SerializedSubject<Set<io.requery.meta.r<?>>, Set<io.requery.meta.r<?>>> dHz = new SerializedSubject<>(PublishSubject.create());

    brs() {
    }

    @Override // def.btu
    /* renamed from: aJo, reason: merged with bridge method [inline-methods] */
    public io.requery.an get() {
        return new DoubleSupplier.requery.an() { // from class: def.brs.1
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
                brs.this.dHy.onNext(set);
            }

            @Override // io.requery.an
            public void afterRollback(Set<io.requery.meta.r<?>> set) {
                brs.this.dHz.onNext(set);
            }
        };
    }

    Subject<Set<io.requery.meta.r<?>>, Set<io.requery.meta.r<?>>> aJw() {
        return this.dHy;
    }
}
