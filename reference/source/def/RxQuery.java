/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cje
 * 原始类名 : RxQuery
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cje.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Callable;
import Preconditions.Observable;
import Preconditions.Scheduler;
import Preconditions.Subscriber;
import Preconditions.exceptions.Exceptions;

/* compiled from: RxQuery.java */
@cia
/* loaded from: classes3.dex */
public class RxQuery<T> extends RxBase {
    private final ciy<T> eeq;

    @Override // def.cjc
    @cia
    public /* bridge */ /* synthetic */ Scheduler aZm() {
        return super.aZm();
    }

    public cje(ciy<T> ciyVar) {
        this.eeq = ciyVar;
    }

    public cje(ciy<T> ciyVar, Scheduler scheduler) {
        super(scheduler);
        this.eeq = ciyVar;
    }

    @cia
    public Observable<List<T>> aZs() {
        return (Observable<List<T>>) e(new Callable<List<T>>() { // from class: def.cje.1
            @Override // java.util.concurrent.Callable
            public List<T> call() throws Exception {
                return cje.this.eeq.aYU().list();
            }
        });
    }

    @cia
    public Observable<T> aZt() {
        return (Observable<T>) e(new Callable<T>() { // from class: def.cje.2
            @Override // java.util.concurrent.Callable
            public T call() throws Exception {
                return cje.this.eeq.aYU().aYX();
            }
        });
    }

    public Observable<T> aZu() {
        return (Observable<T>) a(Observable.create(new Observable.OnSubscribe<T>() { // from class: def.cje.3
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void cD(Subscriber<? super T> subscriber) {
                try {
                    cix<T> aYW = cje.this.eeq.aYU().aYW();
                    try {
                        Iterator<T> it = aYW.iterator();
                        while (it.hasNext()) {
                            T next = it.next();
                            if (subscriber.isUnsubscribed()) {
                                break;
                            } else {
                                subscriber.onNext(next);
                            }
                        }
                        aYW.close();
                        if (subscriber.isUnsubscribed()) {
                            return;
                        }
                        subscriber.onCompleted();
                    } catch (Throwable th) {
                        aYW.close();
                        throw th;
                    }
                } catch (Throwable th2) {
                    Exceptions.throwIfFatal(th2);
                    subscriber.onError(th2);
                }
            }
        }));
    }
}
