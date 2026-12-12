package com.trello.rxlifecycle2.components;

import android.app.Activity;
import android.os.Bundle;
import android.support.annotation.CallSuper;
import android.support.annotation.CheckResult;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import com.trello.rxlifecycle2.android.ActivityEvent;
import com.trello.rxlifecycle2.android.c;
import def.bnt;
import def.bnu;
import def.bnw;
import io.reactivex.Observable;
import io.reactivex.subjects.BehaviorSubject;

/* loaded from: classes2.dex */
public abstract class RxActivity extends Activity implements bnt<ActivityEvent> {
    private final BehaviorSubject<ActivityEvent> cfp = BehaviorSubject.create();

    @Override // def.bnt
    @CheckResult
    @NonNull
    public final Observable<ActivityEvent> agK() {
        return this.cfp.hide();
    }

    @Override // def.bnt
    @CheckResult
    @NonNull
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public final <T> bnu<T> az(@NonNull ActivityEvent activityEvent) {
        return bnw.a(this.cfp, activityEvent);
    }

    @Override // def.bnt
    @CheckResult
    @NonNull
    public final <T> bnu<T> agL() {
        return c.h(this.cfp);
    }

    @Override // android.app.Activity
    @CallSuper
    protected void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
        this.cfp.onNext(ActivityEvent.CREATE);
    }

    @Override // android.app.Activity
    @CallSuper
    protected void onStart() {
        super.onStart();
        this.cfp.onNext(ActivityEvent.START);
    }

    @Override // android.app.Activity
    @CallSuper
    protected void onResume() {
        super.onResume();
        this.cfp.onNext(ActivityEvent.RESUME);
    }

    @Override // android.app.Activity
    @CallSuper
    protected void onPause() {
        this.cfp.onNext(ActivityEvent.PAUSE);
        super.onPause();
    }

    @Override // android.app.Activity
    @CallSuper
    protected void onStop() {
        this.cfp.onNext(ActivityEvent.STOP);
        super.onStop();
    }

    @Override // android.app.Activity
    @CallSuper
    protected void onDestroy() {
        this.cfp.onNext(ActivityEvent.DESTROY);
        super.onDestroy();
    }
}
