/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awi
 * 原始类名 : BaseFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.TargetApi;
import android.os.Build;
import android.os.Bundle;
import android.support.annotation.IdRes;
import android.support.annotation.Nullable;
import android.support.v4.app.Fragment;
import android.transition.ChangeBounds;
import android.transition.ChangeImageTransform;
import android.transition.ChangeTransform;
import android.transition.Explode;
import android.transition.Fade;
import android.transition.TransitionSet;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.ObservableSource;
import DoubleSupplier.reactivex.functions.Function;
import DoubleSupplier.reactivex.functions.Predicate;
import java.util.concurrent.TimeUnit;

/* compiled from: BaseFragment.java */
/* loaded from: classes3.dex */
public abstract class BaseFragment extends Fragment implements View.OnClickListener {
    protected static final int bJM = 1000;
    private SparseArray<View> views = new SparseArray<>();
    View.OnLayoutChangeListener bYu = new View.OnLayoutChangeListener() { // from class: def.awi.1
        @Override // android.view.View.OnLayoutChangeListener
        public void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
            awi.this.aW(view);
            view.removeOnLayoutChangeListener(this);
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean aZ(View view) throws Exception {
        return view != null;
    }

    protected void aV(View view) {
    }

    protected void aW(View view) {
    }

    protected abstract int adg();

    protected boolean adh() {
        return true;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
    }

    @Override // android.support.v4.app.Fragment
    public void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
        if (!adh() || Build.VERSION.SDK_INT < 21) {
            return;
        }
        setAllowEnterTransitionOverlap(false);
        setAllowReturnTransitionOverlap(false);
        setSharedElementEnterTransition(new R());
        setSharedElementReturnTransition(new R());
        setEnterTransition(new Fade());
        setExitTransition(new Explode());
        setReenterTransition(new Fade());
        setReturnTransition(new Fade());
    }

    @Override // android.support.v4.app.Fragment
    @Nullable
    public View onCreateView(LayoutInflater layoutInflater, @Nullable ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(adg(), viewGroup, false);
    }

    @Override // android.support.v4.app.Fragment
    public void onViewCreated(View view, @Nullable Bundle bundle) {
        super.onViewCreated(view, bundle);
        aV(view);
        view.addOnLayoutChangeListener(this.bYu);
    }

    public <T extends View> T kf(@IdRes int i) {
        T t = (T) this.views.get(i);
        if (t != null) {
            return t;
        }
        View view = getView();
        if (view == null) {
            return null;
        }
        return (T) view.findViewById(i);
    }

    public <T extends View> T o(View view, @IdRes int i) {
        return (T) view.findViewById(i);
    }

    public Observable<Object> kg(@IdRes int i) {
        return Observable.just(Integer.valueOf(i)).filter(new Predicate() { // from class: def.-$$Lambda$awi$RQABPxy3zVPFACDIDHwqDYPCqq0
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean m;
                m = awi.this.m((Integer) obj);
                return m;
            }
        }).flatMap(new Function() { // from class: def.-$$Lambda$awi$xXfTzbl7j-EjiH3GzyqGCYH_fxU
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                ObservableSource l;
                l = awi.this.l((Integer) obj);
                return l;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean m(Integer num) throws Exception {
        return kf(num.intValue()) != null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ ObservableSource l(Integer num) throws Exception {
        return ahz.af(kf(num.intValue())).throttleFirst(1000L, TimeUnit.MILLISECONDS);
    }

    public Observable<Object> aX(View view) {
        return Observable.just(view).filter(new Predicate() { // from class: def.-$$Lambda$awi$0dxCpsbRPqedM3oaZtBF4jdjAV0
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean aZ;
                aZ = awi.aZ((View) obj);
                return aZ;
            }
        }).flatMap(new Function() { // from class: def.-$$Lambda$awi$OlGNkwiH3b9Ydx10kZ5QNDmOoPo
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                ObservableSource aY;
                aY = awi.aY((View) obj);
                return aY;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ ObservableSource aY(View view) throws Exception {
        return ahz.af(view).throttleFirst(1000L, TimeUnit.MILLISECONDS);
    }

    public void fB(String str) {
        bht.ad(getContext(), str);
    }

    /* compiled from: BaseFragment.java */
    @TargetApi(21)
    public static class R extends TransitionSet {
        public a() {
            setOrdering(0);
            ChangeBounds changeBounds = new ChangeBounds();
            changeBounds.setInterpolator(new DecelerateInterpolator());
            ChangeTransform changeTransform = new ChangeTransform();
            changeTransform.setInterpolator(new DecelerateInterpolator());
            ChangeImageTransform changeImageTransform = new ChangeImageTransform();
            changeImageTransform.setInterpolator(new DecelerateInterpolator());
            addTransition(changeBounds);
            addTransition(changeTransform);
            addTransition(changeImageTransform);
        }
    }
}
