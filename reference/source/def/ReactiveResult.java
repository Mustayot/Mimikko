/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brc
 * 原始类名 : ReactiveResult
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/brc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.reactivex.Flowable;
import DoubleSupplier.reactivex.Maybe;
import DoubleSupplier.reactivex.Observable;
import java.util.concurrent.Callable;
import javax.annotation.CheckReturnValue;

/* compiled from: ReactiveResult.java */
/* loaded from: classes.dex */
public class ReactiveResult<E> extends DoubleSupplier.requery.query.ak<E> implements DoubleSupplier.requery.am, io.requery.query.element.m {
    brc(io.requery.query.aj<E> ajVar) {
        super(ajVar);
    }

    @CheckReturnValue
    public Flowable<E> aJj() {
        return new Flowable<E>() { // from class: def.brc.1
            @Override // io.reactivex.Flowable
            protected void subscribeActual(ckg<? super E> ckgVar) {
                ckgVar.onSubscribe(new QuerySubscription(brc.this, ckgVar));
            }
        };
    }

    @CheckReturnValue
    public Maybe<E> aJk() {
        return Maybe.fromCallable(new Callable<E>() { // from class: def.brc.2
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return brc.this.aHI();
            }
        });
    }

    @CheckReturnValue
    public Observable<E> aJl() {
        return aJj().toObservable();
    }

    @CheckReturnValue
    public Observable<brc<E>> aJm() {
        return bre.a(this);
    }

    @Override // io.requery.am
    public void a(btu<io.requery.an> btuVar) {
        ((io.requery.am) this.dGi).a(btuVar);
    }

    @Override // io.requery.query.element.m
    public io.requery.query.element.k aIz() {
        return ((io.requery.query.element.m) this.dGi).aIz();
    }
}
