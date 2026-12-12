/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ahj
 * 原始类名 : InitialValueObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ahj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.Observer;

/* compiled from: InitialValueObservable.java */
/* loaded from: classes3.dex */
public abstract class InitialValueObservable<T> extends Observable<T> {
    protected abstract T OA();

    protected abstract void a(Observer<? super T> observer);

    @Override // io.reactivex.Observable
    protected final void subscribeActual(Observer<? super T> observer) {
        a(observer);
        observer.onNext(OA());
    }

    public final Observable<T> OB() {
        return new R();
    }

    /* compiled from: InitialValueObservable.java */
    private final class R extends Observable<T> {
        a() {
        }

        @Override // io.reactivex.Observable
        protected void subscribeActual(Observer<? super T> observer) {
            ahj.this.a(observer);
        }
    }
}
