/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bns
 * 原始类名 : Functions
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bns.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.reactivex.Completable;
import DoubleSupplier.reactivex.exceptions.Exceptions;
import DoubleSupplier.reactivex.functions.Function;
import DoubleSupplier.reactivex.functions.Predicate;
import java.util.concurrent.CancellationException;

/* compiled from: Functions.java */
/* loaded from: classes3.dex */
final class Functions {
    static final Function<Throwable, Boolean> dAe = new Function<Throwable, Boolean>() { // from class: def.bns.1
        @Override // io.reactivex.functions.Function
        /* renamed from: L, reason: merged with bridge method [inline-methods] */
        public Boolean apply(Throwable th) throws Exception {
            if (th instanceof OutsideLifecycleException) {
                return true;
            }
            Exceptions.propagate(th);
            return false;
        }
    };
    static final Predicate<Boolean> dAf = new Predicate<Boolean>() { // from class: def.bns.2
        @Override // io.reactivex.functions.Predicate
        /* renamed from: n, reason: merged with bridge method [inline-methods] */
        public boolean test(Boolean bool) throws Exception {
            return bool.booleanValue();
        }
    };
    static final Function<Object, Completable> dAg = new Function<Object, Completable>() { // from class: def.bns.3
        @Override // io.reactivex.functions.Function
        /* renamed from: bn, reason: merged with bridge method [inline-methods] */
        public Completable apply(Object obj) throws Exception {
            return Completable.error(new CancellationException());
        }
    };

    private bns() {
        throw new AssertionError("No instances!");
    }
}
