package com.mimikko.common.network;

import android.content.Context;
import com.mimikko.common.network.ErrorCode;
import def.bgl;
import io.reactivex.Observer;
import io.reactivex.annotations.Nullable;
import io.reactivex.disposables.Disposable;
import java.net.ConnectException;
import java.net.HttpRetryException;
import java.net.SocketTimeoutException;
import java.net.UnknownHostException;
import retrofit2.HttpException;

/* compiled from: BaseObserver.java */
/* loaded from: classes.dex */
public abstract class c<T> implements Observer<com.mimikko.common.bean.d<T>> {
    private static final String TAG = "BaseObserver";
    private static final String bJT = ConnectException.class.getName();
    private static final String bJU = SocketTimeoutException.class.getName();
    private static final String bJV = UnknownHostException.class.getName();
    private static final String bJW = "android.system.GaiException";
    private static final int bJX = 403;
    private static final int bJY = 6;
    private Disposable disposable;

    public void cE(boolean z) {
    }

    @Override // io.reactivex.Observer
    public void onComplete() {
    }

    public void onStart() {
    }

    public abstract void onSuccess(T t);

    public c(Context context) {
    }

    public c() {
    }

    public void aG(boolean z) {
        if (this.disposable != null && !this.disposable.isDisposed()) {
            this.disposable.dispose();
        }
        if (z) {
            return;
        }
        a(false, null);
    }

    public void a(ErrorCode.Error error) {
        a(false, error);
    }

    public void a(boolean z, @Nullable ErrorCode.Error error) {
        cE(z);
    }

    @Override // io.reactivex.Observer
    public void onSubscribe(Disposable disposable) {
        this.disposable = disposable;
        onStart();
    }

    @Override // io.reactivex.Observer
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onNext(com.mimikko.common.bean.d<T> dVar) {
        int code = dVar.getCode();
        if (code == 0) {
            onSuccess(dVar.XB());
            a(true, null);
            return;
        }
        if (code == 403 || code == 6) {
            if (a.bJR != null) {
                a.bJR.onCalled();
            }
            bgl.d(TAG, "onNext, error AUTH, code=" + code + ", msg=" + dVar.getMsg());
            r(code, dVar.getMsg());
            a(ErrorCode.jk(code));
            return;
        }
        bgl.d(TAG, "onNext, error server, code=" + code + ", msg=" + dVar.getMsg());
        r(code, dVar.getMsg());
        a(ErrorCode.jk(code));
    }

    @Override // io.reactivex.Observer
    public void onError(Throwable th) {
        while (th.getCause() != null) {
            th = th.getCause();
        }
        bgl.e(TAG, "onError, msg=" + th.getMessage() + "");
        if (th instanceof HttpException) {
            jj(((HttpException) th).code());
        } else if (th instanceof HttpRetryException) {
            jj(((HttpRetryException) th).responseCode());
        } else {
            ey(th.getClass().getName());
        }
        a(false, null);
    }

    protected void jj(int i) {
        r(i, null);
    }

    protected void r(int i, @Nullable String str) {
        ErrorCode.n(a.sContext, i);
    }

    private static void ey(String str) {
        ErrorCode.n(a.sContext, ez(str));
    }

    private static int ez(String str) {
        if (bJT.equals(str) || bJV.equals(str) || bJW.equals(str)) {
            return 900;
        }
        if (bJU.equals(str)) {
            return ErrorCode.ERROR_TIMEOUT;
        }
        return 1000;
    }

    public Disposable XI() {
        return this.disposable;
    }
}
