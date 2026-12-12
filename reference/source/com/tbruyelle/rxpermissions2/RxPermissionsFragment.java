package com.tbruyelle.rxpermissions2;

import android.annotation.TargetApi;
import android.app.Fragment;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.util.Log;
import io.reactivex.subjects.PublishSubject;
import java.util.HashMap;
import java.util.Map;

/* loaded from: classes2.dex */
public class RxPermissionsFragment extends Fragment {
    private static final int dAb = 42;
    private Map<String, PublishSubject<a>> dAc = new HashMap();
    private boolean dAd;

    @Override // android.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setRetainInstance(true);
    }

    @TargetApi(23)
    void v(@NonNull String[] strArr) {
        requestPermissions(strArr, 42);
    }

    @Override // android.app.Fragment
    @TargetApi(23)
    public void onRequestPermissionsResult(int i, @NonNull String[] strArr, @NonNull int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i != 42) {
            return;
        }
        boolean[] zArr = new boolean[strArr.length];
        for (int i2 = 0; i2 < strArr.length; i2++) {
            zArr[i2] = shouldShowRequestPermissionRationale(strArr[i2]);
        }
        a(strArr, iArr, zArr);
    }

    void a(String[] strArr, int[] iArr, boolean[] zArr) {
        int length = strArr.length;
        for (int i = 0; i < length; i++) {
            log("onRequestPermissionsResult  " + strArr[i]);
            PublishSubject<a> publishSubject = this.dAc.get(strArr[i]);
            if (publishSubject == null) {
                Log.e("RxPermissions", "RxPermissions.onRequestPermissionsResult invoked but didn't find the corresponding permission request.");
                return;
            }
            this.dAc.remove(strArr[i]);
            publishSubject.onNext(new a(strArr[i], iArr[i] == 0, zArr[i]));
            publishSubject.onComplete();
        }
    }

    @TargetApi(23)
    boolean ma(String str) {
        return getActivity().checkSelfPermission(str) == 0;
    }

    @TargetApi(23)
    boolean mb(String str) {
        return getActivity().getPackageManager().isPermissionRevokedByPolicy(str, getActivity().getPackageName());
    }

    public void fR(boolean z) {
        this.dAd = z;
    }

    public PublishSubject<a> mc(@NonNull String str) {
        return this.dAc.get(str);
    }

    public boolean md(@NonNull String str) {
        return this.dAc.containsKey(str);
    }

    public PublishSubject<a> a(@NonNull String str, @NonNull PublishSubject<a> publishSubject) {
        return this.dAc.put(str, publishSubject);
    }

    void log(String str) {
        if (this.dAd) {
            Log.d("RxPermissions", str);
        }
    }
}
