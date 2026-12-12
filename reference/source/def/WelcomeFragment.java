/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awq
 * 原始类名 : WelcomeFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.drawable.AnimationDrawable;
import android.os.Handler;
import android.view.View;
import android.view.animation.Animation;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.mimikko.mimikkoui.feature_launcher_init.activity.GuideActivity;
import com.mimikko.mimikkoui.feature_launcher_init.view.GuideButtonImageView;
import def.R;
import DoubleSupplier.reactivex.functions.Consumer;

/* compiled from: WelcomeFragment.java */
/* loaded from: classes3.dex */
public class WelcomeFragment extends BaseFragment {
    ImageView bYI;
    ImageView bYJ;
    FrameLayout bYK;
    GuideButtonImageView bYs;
    awr bYt;
    private final String TAG = "WelcomeFragment";
    private final int bYw = 1;

    @Override // def.awi
    protected int adg() {
        return awf.l.fragment_new_welcome;
    }

    @Override // def.awi
    protected void aV(View view) {
        super.aV(view);
        this.bYt = ((GuideActivity) getActivity()).adc();
        this.bYs = (GuideButtonImageView) view.findViewById(awf.i.btn_welcome_next);
        this.bYI = (ImageView) view.findViewById(awf.i.iv_welcome_logo);
        this.bYJ = (ImageView) view.findViewById(awf.i.iv_version);
        this.bYK = (FrameLayout) view.findViewById(awf.i.layout_welcome);
        adm();
    }

    @Override // def.awi
    protected void aW(View view) {
        kg(awf.i.btn_welcome_next).subscribe(new Consumer() { // from class: def.-$$Lambda$awq$yAAgP-My1vydQqB3p0AS-D0s7xI
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                awq.this.aw(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aw(Object obj) throws Exception {
        this.bYt.ada();
        this.bYt.setCurrentItem(1);
    }

    @Override // android.support.v4.app.Fragment
    public void setUserVisibleHint(boolean z) {
        super.setUserVisibleHint(z);
        if (!z || this.bYt == null) {
            return;
        }
        this.bYt.ki(1);
        this.bYt.adb();
    }

    public void adm() {
        this.bYK.setVisibility(0);
        ((AnimationDrawable) this.bYI.getDrawable()).start();
        new Handler().postDelayed(new Runnable() { // from class: def.-$$Lambda$awq$TkSR8n95y38HULhn21Zjx8WW-ws
            @Override // java.lang.Runnable
            public final void run() {
                awq.this.ado();
            }
        }, getResources().getInteger(awf.j.guide_logo_duration) * r0.getNumberOfFrames());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ado() {
        this.bYK.animate().setDuration(1200L).setInterpolator(new DecelerateInterpolator()).translationY(-(this.bYK.getY() - 130.0f)).withEndAction(new Runnable() { // from class: def.-$$Lambda$awq$ChlmdHh2leO-kwjH6RLSd9ksjmg
            @Override // java.lang.Runnable
            public final void run() {
                awq.this.ZI();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: adn, reason: merged with bridge method [inline-methods] */
    public void ZI() {
        this.bYJ.setVisibility(0);
        Animation adr = this.bYt.adr();
        this.bYJ.startAnimation(adr);
        adr.setAnimationListener(new Animation.AnimationListener() { // from class: def.awq.1
            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationRepeat(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationStart(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationEnd(Animation animation) {
                awq.this.bYt.ba(awq.this.bYs);
            }
        });
    }
}
