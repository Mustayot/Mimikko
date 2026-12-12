/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cjd
 * 原始类名 : RxDao
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cjd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.List;
import java.util.concurrent.Callable;
import Preconditions.Observable;
import Preconditions.Scheduler;

/* compiled from: RxDao.java */
@cia
/* loaded from: classes3.dex */
public class RxDao<T, K> extends RxBase {
    private final chq<T, K> ecv;

    @Override // def.cjc
    @cia
    public /* bridge */ /* synthetic */ Scheduler aZm() {
        return super.aZm();
    }

    @cia
    public cjd(chq<T, K> chqVar) {
        this(chqVar, null);
    }

    @cia
    public cjd(chq<T, K> chqVar, Scheduler scheduler) {
        super(scheduler);
        this.ecv = chqVar;
    }

    @cia
    public Observable<List<T>> aZn() {
        return (Observable<List<T>>) e(new Callable<List<T>>() { // from class: def.cjd.1
            @Override // java.util.concurrent.Callable
            public List<T> call() throws Exception {
                return cjd.this.ecv.aXu();
            }
        });
    }

    @cia
    public Observable<T> et(final K k) {
        return (Observable<T>) e(new Callable<T>() { // from class: def.cjd.12
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            public T call() throws Exception {
                return (T) cjd.this.ecv.y(k);
            }
        });
    }

    @cia
    public Observable<T> eu(final T t) {
        return (Observable<T>) e(new Callable<T>() { // from class: def.cjd.17
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            public T call() throws Exception {
                cjd.this.ecv.ea(t);
                return (T) t;
            }
        });
    }

    @cia
    public Observable<T> ev(final T t) {
        return (Observable<T>) e(new Callable<T>() { // from class: def.cjd.18
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            public T call() throws Exception {
                cjd.this.ecv.dU(t);
                return (T) t;
            }
        });
    }

    @cia
    public Observable<Iterable<T>> aT(final Iterable<T> iterable) {
        return (Observable<Iterable<T>>) e(new Callable<Iterable<T>>() { // from class: def.cjd.19
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<T> call() throws Exception {
                cjd.this.ecv.aM(iterable);
                return iterable;
            }
        });
    }

    @cia
    public Observable<Object[]> at(final T... tArr) {
        return e(new Callable<Object[]>() { // from class: def.cjd.20
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            /* renamed from: aZq, reason: merged with bridge method [inline-methods] */
            public Object[] call() throws Exception {
                cjd.this.ecv.ak(tArr);
                return tArr;
            }
        });
    }

    @cia
    public Observable<T> ew(final T t) {
        return (Observable<T>) e(new Callable<T>() { // from class: def.cjd.21
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            public T call() throws Exception {
                cjd.this.ecv.dW(t);
                return (T) t;
            }
        });
    }

    @cia
    public Observable<Iterable<T>> aU(final Iterable<T> iterable) {
        return (Observable<Iterable<T>>) e(new Callable<Iterable<T>>() { // from class: def.cjd.22
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<T> call() throws Exception {
                cjd.this.ecv.aN(iterable);
                return iterable;
            }
        });
    }

    @cia
    public Observable<Object[]> au(final T... tArr) {
        return e(new Callable<Object[]>() { // from class: def.cjd.23
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            /* renamed from: aZq, reason: merged with bridge method [inline-methods] */
            public Object[] call() throws Exception {
                cjd.this.ecv.al(tArr);
                return tArr;
            }
        });
    }

    @cia
    public Observable<T> ex(final T t) {
        return (Observable<T>) e(new Callable<T>() { // from class: def.cjd.2
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            public T call() throws Exception {
                cjd.this.ecv.dX(t);
                return (T) t;
            }
        });
    }

    @cia
    public Observable<Iterable<T>> aV(final Iterable<T> iterable) {
        return (Observable<Iterable<T>>) e(new Callable<Iterable<T>>() { // from class: def.cjd.3
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<T> call() throws Exception {
                cjd.this.ecv.aO(iterable);
                return iterable;
            }
        });
    }

    @cia
    public Observable<Object[]> av(final T... tArr) {
        return e(new Callable<Object[]>() { // from class: def.cjd.4
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            /* renamed from: aZq, reason: merged with bridge method [inline-methods] */
            public Object[] call() throws Exception {
                cjd.this.ecv.am(tArr);
                return tArr;
            }
        });
    }

    @cia
    public Observable<T> ey(final T t) {
        return (Observable<T>) e(new Callable<T>() { // from class: def.cjd.5
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            public T call() throws Exception {
                cjd.this.ecv.eb(t);
                return (T) t;
            }
        });
    }

    @cia
    public Observable<Iterable<T>> aW(final Iterable<T> iterable) {
        return (Observable<Iterable<T>>) e(new Callable<Iterable<T>>() { // from class: def.cjd.6
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<T> call() throws Exception {
                cjd.this.ecv.aR(iterable);
                return iterable;
            }
        });
    }

    @cia
    public Observable<Object[]> aw(final T... tArr) {
        return e(new Callable<Object[]>() { // from class: def.cjd.7
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            /* renamed from: aZq, reason: merged with bridge method [inline-methods] */
            public Object[] call() throws Exception {
                cjd.this.ecv.ap(tArr);
                return tArr;
            }
        });
    }

    @cia
    public Observable<Void> ez(final T t) {
        return e(new Callable<Void>() { // from class: def.cjd.8
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            public Void call() throws Exception {
                cjd.this.ecv.dY(t);
                return null;
            }
        });
    }

    @cia
    public Observable<Void> eA(final K k) {
        return e(new Callable<Void>() { // from class: def.cjd.9
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            public Void call() throws Exception {
                cjd.this.ecv.dZ(k);
                return null;
            }
        });
    }

    @cia
    public Observable<Void> aZo() {
        return e(new Callable<Void>() { // from class: def.cjd.10
            @Override // java.util.concurrent.Callable
            public Void call() throws Exception {
                cjd.this.ecv.aXw();
                return null;
            }
        });
    }

    @cia
    public Observable<Void> aX(final Iterable<T> iterable) {
        return e(new Callable<Void>() { // from class: def.cjd.11
            @Override // java.util.concurrent.Callable
            public Void call() throws Exception {
                cjd.this.ecv.aP(iterable);
                return null;
            }
        });
    }

    @cia
    public Observable<Void> ax(final T... tArr) {
        return e(new Callable<Void>() { // from class: def.cjd.13
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            public Void call() throws Exception {
                cjd.this.ecv.an(tArr);
                return null;
            }
        });
    }

    @cia
    public Observable<Void> aY(final Iterable<K> iterable) {
        return e(new Callable<Void>() { // from class: def.cjd.14
            @Override // java.util.concurrent.Callable
            public Void call() throws Exception {
                cjd.this.ecv.aQ(iterable);
                return null;
            }
        });
    }

    @cia
    public Observable<Void> ay(final K... kArr) {
        return e(new Callable<Void>() { // from class: def.cjd.15
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            public Void call() throws Exception {
                cjd.this.ecv.ao(kArr);
                return null;
            }
        });
    }

    @cia
    public Observable<Long> aZp() {
        return e(new Callable<Long>() { // from class: def.cjd.16
            @Override // java.util.concurrent.Callable
            /* renamed from: aZr, reason: merged with bridge method [inline-methods] */
            public Long call() throws Exception {
                return Long.valueOf(cjd.this.ecv.count());
            }
        });
    }

    @cia
    public chq<T, K> aXH() {
        return this.ecv;
    }
}
