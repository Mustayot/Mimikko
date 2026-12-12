package com.tbruyelle.rxpermissions2;

import android.annotation.TargetApi;
import android.app.Activity;
import android.app.FragmentManager;
import android.os.Build;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import io.reactivex.Observable;
import io.reactivex.ObservableSource;
import io.reactivex.ObservableTransformer;
import io.reactivex.functions.Function;
import io.reactivex.subjects.PublishSubject;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: RxPermissions.java */
/* loaded from: classes2.dex */
public class b {
    static final String TAG = "RxPermissions";
    static final Object dzX = new Object();
    RxPermissionsFragment dzY;

    public b(@NonNull Activity activity) {
        this.dzY = aw(activity);
    }

    private RxPermissionsFragment aw(Activity activity) {
        RxPermissionsFragment ax = ax(activity);
        if (!(ax == null)) {
            return ax;
        }
        RxPermissionsFragment rxPermissionsFragment = new RxPermissionsFragment();
        FragmentManager fragmentManager = activity.getFragmentManager();
        fragmentManager.beginTransaction().add(rxPermissionsFragment, TAG).commitAllowingStateLoss();
        fragmentManager.executePendingTransactions();
        return rxPermissionsFragment;
    }

    private RxPermissionsFragment ax(Activity activity) {
        return (RxPermissionsFragment) activity.getFragmentManager().findFragmentByTag(TAG);
    }

    public void fR(boolean z) {
        this.dzY.fR(z);
    }

    public <T> ObservableTransformer<T, Boolean> o(final String... strArr) {
        return new ObservableTransformer<T, Boolean>() { // from class: com.tbruyelle.rxpermissions2.b.1
            @Override // io.reactivex.ObservableTransformer
            public ObservableSource<Boolean> apply(Observable<T> observable) {
                return b.this.a((Observable<?>) observable, strArr).buffer(strArr.length).flatMap(new Function<List<a>, ObservableSource<Boolean>>() { // from class: com.tbruyelle.rxpermissions2.b.1.1
                    @Override // io.reactivex.functions.Function
                    public ObservableSource<Boolean> apply(List<a> list) throws Exception {
                        if (list.isEmpty()) {
                            return Observable.empty();
                        }
                        Iterator<a> it = list.iterator();
                        while (it.hasNext()) {
                            if (!it.next().dzV) {
                                return Observable.just(false);
                            }
                        }
                        return Observable.just(true);
                    }
                });
            }
        };
    }

    public <T> ObservableTransformer<T, a> p(final String... strArr) {
        return new ObservableTransformer<T, a>() { // from class: com.tbruyelle.rxpermissions2.b.2
            @Override // io.reactivex.ObservableTransformer
            public ObservableSource<a> apply(Observable<T> observable) {
                return b.this.a((Observable<?>) observable, strArr);
            }
        };
    }

    public Observable<Boolean> q(String... strArr) {
        return Observable.just(dzX).compose(o(strArr));
    }

    public Observable<a> r(String... strArr) {
        return Observable.just(dzX).compose(p(strArr));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Observable<a> a(Observable<?> observable, final String... strArr) {
        if (strArr == null || strArr.length == 0) {
            throw new IllegalArgumentException("RxPermissions.request/requestEach requires at least one input permission");
        }
        return a(observable, s(strArr)).flatMap(new Function<Object, Observable<a>>() { // from class: com.tbruyelle.rxpermissions2.b.3
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // io.reactivex.functions.Function
            public Observable<a> apply(Object obj) throws Exception {
                return b.this.t(strArr);
            }
        });
    }

    private Observable<?> s(String... strArr) {
        for (String str : strArr) {
            if (!this.dzY.md(str)) {
                return Observable.empty();
            }
        }
        return Observable.just(dzX);
    }

    private Observable<?> a(Observable<?> observable, Observable<?> observable2) {
        if (observable == null) {
            return Observable.just(dzX);
        }
        return Observable.merge(observable, observable2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    @TargetApi(23)
    public Observable<a> t(String... strArr) {
        ArrayList arrayList = new ArrayList(strArr.length);
        ArrayList arrayList2 = new ArrayList();
        for (String str : strArr) {
            this.dzY.log("Requesting permission " + str);
            if (ma(str)) {
                arrayList.add(Observable.just(new a(str, true, false)));
            } else if (mb(str)) {
                arrayList.add(Observable.just(new a(str, false, false)));
            } else {
                PublishSubject<a> mc = this.dzY.mc(str);
                if (mc == null) {
                    arrayList2.add(str);
                    mc = PublishSubject.create();
                    this.dzY.a(str, mc);
                }
                arrayList.add(mc);
            }
        }
        if (!arrayList2.isEmpty()) {
            u((String[]) arrayList2.toArray(new String[arrayList2.size()]));
        }
        return Observable.concat(Observable.fromIterable(arrayList));
    }

    public Observable<Boolean> a(Activity activity, String... strArr) {
        if (!aEN()) {
            return Observable.just(false);
        }
        return Observable.just(Boolean.valueOf(b(activity, strArr)));
    }

    @TargetApi(23)
    private boolean b(Activity activity, String... strArr) {
        for (String str : strArr) {
            if (!ma(str) && !activity.shouldShowRequestPermissionRationale(str)) {
                return false;
            }
        }
        return true;
    }

    @TargetApi(23)
    void u(String[] strArr) {
        this.dzY.log("requestPermissionsFromFragment " + TextUtils.join(", ", strArr));
        this.dzY.v(strArr);
    }

    public boolean ma(String str) {
        return !aEN() || this.dzY.ma(str);
    }

    public boolean mb(String str) {
        return aEN() && this.dzY.mb(str);
    }

    boolean aEN() {
        return Build.VERSION.SDK_INT >= 23;
    }

    void a(String[] strArr, int[] iArr) {
        this.dzY.a(strArr, iArr, new boolean[strArr.length]);
    }
}
