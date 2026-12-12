/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bfw
 * 原始类名 : BasePageFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/bfw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AlphaAnimation;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;

/* compiled from: BasePageFragment.java */
/* loaded from: classes.dex */
public abstract class BasePageFragment extends BaseFragment {
    private static final int ANIM_DUR = 220;
    public static final long cRU = 5;
    protected boolean cRV;
    protected boolean cRW;
    protected boolean cRX;
    private Runnable cRY;
    private boolean cqm;
    protected Handler mHandler;
    protected String mTag = getClass().getSimpleName();

    public abstract void ahz();

    protected boolean atC() {
        return false;
    }

    protected int atD() {
        return 0;
    }

    protected long atE() {
        return 5L;
    }

    @Override // android.support.v4.app.Fragment
    public void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
        this.mHandler = new Handler(Looper.getMainLooper());
    }

    @Override // def.bfv, android.support.v4.app.Fragment
    @Nullable
    public View onCreateView(@NonNull LayoutInflater layoutInflater, @Nullable ViewGroup viewGroup, @Nullable Bundle bundle) {
        int atD = atD();
        int layoutId = getLayoutId();
        if (atC()) {
            if (atD != 0) {
                return layoutInflater.inflate(atD, viewGroup, false);
            }
            return new FrameLayout(this.mContext);
        }
        if (atD == 0) {
            if (layoutId != 0) {
                return layoutInflater.inflate(layoutId, viewGroup, false);
            }
            return null;
        }
        ViewGroup viewGroup2 = (ViewGroup) layoutInflater.inflate(atD, viewGroup, false);
        if (layoutId != 0) {
            layoutInflater.inflate(layoutId, viewGroup2);
        }
        return viewGroup2;
    }

    protected void a(@NonNull View view, @Nullable Bundle bundle) {
        bgl.d(this.mTag, "onViewInitiated: ");
    }

    @Override // android.support.v4.app.Fragment
    public void onViewCreated(@NonNull final View view, @Nullable final Bundle bundle) {
        super.onViewCreated(view, bundle);
        if (atC()) {
            if (this.cRY != null) {
                this.mHandler.removeCallbacks(this.cRY);
            }
            this.cRY = new Runnable() { // from class: def.-$$Lambda$bfw$iWrg8bTHjlIJdGhKVUQECV1gzmY
                @Override // java.lang.Runnable
                public final void run() {
                    bfw.this.b(view, bundle);
                }
            };
            bgl.d(this.mTag, "post lazy Initiated: ");
            this.mHandler.postDelayed(this.cRY, atE());
            return;
        }
        a(view, bundle);
        this.cRV = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(@NonNull View view, @Nullable Bundle bundle) {
        this.cRY = null;
        ViewGroup viewGroup = (ViewGroup) view;
        if (viewGroup.getChildCount() != 0) {
            bgl.e(getClass().getName(), "onViewCreated: container is not empty");
            viewGroup.removeAllViews();
        }
        if (getLayoutId() != 0) {
            bhr.ix(this.mTag + "#lazyLoadLayout");
            LayoutInflater.from(view.getContext()).inflate(getLayoutId(), viewGroup);
            bhr.end(this.mTag + "#lazyLoadLayout");
            AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
            alphaAnimation.setInterpolator(new DecelerateInterpolator(1.5f));
            alphaAnimation.setDuration(220L);
            view.startAnimation(alphaAnimation);
        }
        a(view, bundle);
        this.cRV = true;
        atH();
    }

    @Override // android.support.v4.app.Fragment
    public void onDestroyView() {
        this.cRV = false;
        if (this.cRY != null) {
            this.mHandler.removeCallbacks(this.cRY);
            this.cRY = null;
        }
        super.onDestroyView();
    }

    @Override // android.support.v4.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        atH();
    }

    @Override // android.support.v4.app.Fragment
    public void setUserVisibleHint(boolean z) {
        super.setUserVisibleHint(z);
        this.cRW = z;
        atH();
    }

    public final void atF() {
        this.cqm = true;
        eH(false);
    }

    public final void atG() {
        this.cRX = false;
    }

    public boolean atH() {
        return eH(false);
    }

    public boolean atI() {
        return this.cRX;
    }

    public boolean eH(boolean z) {
        if (!this.cRW || !this.cRV || (this.cRX && !this.cqm && !z)) {
            return false;
        }
        ahz();
        this.cRX = true;
        this.cqm = false;
        return true;
    }
}
