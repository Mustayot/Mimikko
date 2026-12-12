package com.mimikko.common.utils.eventbus;

import android.support.annotation.NonNull;
import def.ate;
import def.bjm;
import def.ckf;
import io.reactivex.Flowable;
import io.reactivex.Observable;
import io.reactivex.disposables.CompositeDisposable;
import io.reactivex.disposables.Disposable;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.functions.Predicate;
import io.reactivex.subjects.PublishSubject;
import io.reactivex.subjects.Subject;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.Map;

/* compiled from: RxBus.java */
/* loaded from: classes.dex */
public class a {
    protected static volatile a bMo = null;
    public static final int bMp = -1000;
    public static final int bMq = -1010;
    public static final int bMr = -1020;
    public static final int bMs = -1030;
    public static final int bMt = -1090;
    protected static Map<Class, Integer> bMu = new HashMap();
    protected Map<Object, CompositeDisposable> bMw = new HashMap();
    protected final Subject bMv = PublishSubject.create().toSerialized();

    public static a XT() {
        if (bMo == null) {
            synchronized (a.class) {
                if (bMo == null) {
                    bMo = new a();
                }
            }
        }
        return bMo;
    }

    public void an(@NonNull Object obj) {
        h(-1000, obj);
    }

    public void h(@NonNull int i, @NonNull Object obj) {
        this.bMv.onNext(new ate(i, obj));
    }

    public Observable<Object> XU() {
        return X(Object.class);
    }

    public <T> Observable<T> X(Class<T> cls) {
        return h(-1000, (Class) cls);
    }

    public <T> Observable h(final int i, Class<T> cls) {
        return this.bMv.ofType(ate.class).filter(new Predicate<ate>() { // from class: com.mimikko.common.utils.eventbus.a.6
            @Override // io.reactivex.functions.Predicate
            /* renamed from: b, reason: merged with bridge method [inline-methods] */
            public boolean test(ate ateVar) throws Exception {
                return ateVar.code == i;
            }
        }).map(new Function<ate, Object>() { // from class: com.mimikko.common.utils.eventbus.a.1
            @Override // io.reactivex.functions.Function
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public Object apply(ate ateVar) throws Exception {
                return ateVar.object;
            }
        }).cast(cls);
    }

    public void ao(@NonNull final Object obj) {
        Flowable.just(obj).map(new Function<Object, Object>() { // from class: com.mimikko.common.utils.eventbus.a.10
            @Override // io.reactivex.functions.Function
            public Object apply(Object obj2) throws Exception {
                return obj2.getClass().getAnnotation(c.class);
            }
        }).filter(new Predicate<Object>() { // from class: com.mimikko.common.utils.eventbus.a.9
            @Override // io.reactivex.functions.Predicate
            public boolean test(Object obj2) throws Exception {
                return obj2 != null;
            }
        }).subscribe(new Consumer<Object>() { // from class: com.mimikko.common.utils.eventbus.a.7
            @Override // io.reactivex.functions.Consumer
            public void accept(Object obj2) throws Exception {
                a.this.ap(obj);
            }
        }, new Consumer<Throwable>() { // from class: com.mimikko.common.utils.eventbus.a.8
            @Override // io.reactivex.functions.Consumer
            public void accept(Throwable th) throws Exception {
                th.printStackTrace();
            }
        });
    }

    public void ap(@NonNull final Object obj) {
        Flowable.just(obj).filter(new Predicate<Object>() { // from class: com.mimikko.common.utils.eventbus.a.3
            @Override // io.reactivex.functions.Predicate
            public boolean test(Object obj2) throws Exception {
                return a.this.bMw.get(obj2) == null;
            }
        }).flatMap(new Function<Object, ckf<Method>>() { // from class: com.mimikko.common.utils.eventbus.a.2
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // io.reactivex.functions.Function
            public ckf<Method> apply(Object obj2) throws Exception {
                return Flowable.fromArray(obj2.getClass().getDeclaredMethods());
            }
        }).map(new Function<Method, Method>() { // from class: com.mimikko.common.utils.eventbus.a.13
            @Override // io.reactivex.functions.Function
            /* renamed from: c, reason: merged with bridge method [inline-methods] */
            public Method apply(Method method) throws Exception {
                method.setAccessible(true);
                return method;
            }
        }).filter(new Predicate<Method>() { // from class: com.mimikko.common.utils.eventbus.a.12
            @Override // io.reactivex.functions.Predicate
            /* renamed from: b, reason: merged with bridge method [inline-methods] */
            public boolean test(Method method) throws Exception {
                return method.isAnnotationPresent(b.class);
            }
        }).subscribe(new Consumer<Method>() { // from class: com.mimikko.common.utils.eventbus.a.11
            @Override // io.reactivex.functions.Consumer
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void accept(Method method) throws Exception {
                a.this.a(method, obj);
                bjm.d("RxBus register accept " + obj + ", method=" + method.getName());
            }
        });
    }

    protected void a(final Method method, final Object obj) {
        Class<?>[] parameterTypes = method.getParameterTypes();
        Class<?> cls = Object.class;
        if (parameterTypes.length > 1) {
            cls = parameterTypes[0];
        }
        b bVar = (b) method.getAnnotation(b.class);
        a(obj, h(bVar.XV(), (Class) cls).observeOn(EventThread.getScheduler(bVar.XW())).subscribe(new Consumer() { // from class: com.mimikko.common.utils.eventbus.a.4
            @Override // io.reactivex.functions.Consumer
            public void accept(Object obj2) throws Exception {
                try {
                    method.invoke(obj, obj2);
                } catch (IllegalAccessException | InvocationTargetException e) {
                    e.printStackTrace();
                }
            }
        }, new Consumer<Throwable>() { // from class: com.mimikko.common.utils.eventbus.a.5
            @Override // io.reactivex.functions.Consumer
            public void accept(Throwable th) throws Exception {
                th.printStackTrace();
                System.out.println("this object is not invoke");
            }
        }));
    }

    protected void a(Object obj, Disposable disposable) {
        CompositeDisposable compositeDisposable = this.bMw.get(obj);
        if (compositeDisposable == null) {
            compositeDisposable = new CompositeDisposable();
        }
        compositeDisposable.add(disposable);
        this.bMw.put(obj, compositeDisposable);
    }

    public void aq(Object obj) {
        CompositeDisposable compositeDisposable;
        if (obj == null || (compositeDisposable = this.bMw.get(obj)) == null) {
            return;
        }
        bjm.d("RxBus unRegister start subscriber " + obj + ", compose" + this.bMw.get(obj));
        compositeDisposable.dispose();
        this.bMw.remove(obj);
    }
}
