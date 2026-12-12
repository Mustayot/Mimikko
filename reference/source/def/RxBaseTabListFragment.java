/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bjr
 * 原始类名 : RxBaseTabListFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/bjr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.os.Bundle;
import android.support.annotation.CheckResult;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.view.View;
import com.trello.rxlifecycle2.android.FragmentEvent;
import def.BaseTabListFragment;
import def.BaseTabListFragment.b;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.subjects.BehaviorSubject;

/* compiled from: RxBaseTabListFragment.java */
/* loaded from: classes.dex */
public abstract class RxBaseTabListFragment<T extends BaseTabListFragment.b> extends BaseTabListFragment<T> implements LifecycleProvider<FragmentEvent> {
    private final BehaviorSubject<FragmentEvent> cfp = BehaviorSubject.create();

    @Override // def.bnt
    @CheckResult
    @NonNull
    public final Observable<FragmentEvent> agK() {
        return this.cfp.hide();
    }

    @Override // def.bnt
    @CheckResult
    @NonNull
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public final <T> bnu<T> az(@NonNull FragmentEvent fragmentEvent) {
        return bnw.a(this.cfp, fragmentEvent);
    }

    @Override // def.bnt
    @CheckResult
    @NonNull
    public final <T> bnu<T> agL() {
        return com.trello.rxlifecycle2.android.c.i(this.cfp);
    }

    @Override // def.bfv, android.support.v4.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
        this.cfp.onNext(FragmentEvent.ATTACH);
    }

    @Override // def.bfw, android.support.v4.app.Fragment
    public void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
        this.cfp.onNext(FragmentEvent.CREATE);
    }

    @Override // def.bfw, android.support.v4.app.Fragment
    public void onViewCreated(View view, @Nullable Bundle bundle) {
        super.onViewCreated(view, bundle);
        this.cfp.onNext(FragmentEvent.CREATE_VIEW);
    }

    @Override // android.support.v4.app.Fragment
    public void onStart() {
        super.onStart();
        this.cfp.onNext(FragmentEvent.START);
    }

    @Override // android.support.v4.app.Fragment
    public void onResume() {
        super.onResume();
        this.cfp.onNext(FragmentEvent.RESUME);
    }

    @Override // android.support.v4.app.Fragment
    public void onPause() {
        this.cfp.onNext(FragmentEvent.PAUSE);
        super.onPause();
    }

    @Override // android.support.v4.app.Fragment
    public void onStop() {
        this.cfp.onNext(FragmentEvent.STOP);
        super.onStop();
    }

    @Override // def.bfw, android.support.v4.app.Fragment
    public void onDestroyView() {
        this.cfp.onNext(FragmentEvent.DESTROY_VIEW);
        super.onDestroyView();
    }

    @Override // android.support.v4.app.Fragment
    public void onDestroy() {
        this.cfp.onNext(FragmentEvent.DESTROY);
        super.onDestroy();
    }

    @Override // android.support.v4.app.Fragment
    public void onDetach() {
        this.cfp.onNext(FragmentEvent.DETACH);
        super.onDetach();
    }
}
