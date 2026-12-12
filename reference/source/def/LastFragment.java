/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awn
 * 原始类名 : LastFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import com.mimikko.mimikkoui.feature_launcher_init.activity.GuideActivity;
import def.R;

/* compiled from: LastFragment.java */
/* loaded from: classes3.dex */
public class LastFragment extends BaseFragment {
    awr bYt;
    private final int bYw = 6;

    @Override // def.awi
    protected int adg() {
        return awf.l.fragment_new_last;
    }

    @Override // def.awi
    protected void aV(View view) {
        super.aV(view);
        this.bYt = ((GuideActivity) getActivity()).adc();
    }

    @Override // android.support.v4.app.Fragment
    public void setUserVisibleHint(boolean z) {
        super.setUserVisibleHint(z);
        if (z) {
            this.bYt.adb();
            this.bYt.ki(6);
            ZR();
        }
    }

    private void ZR() {
        this.bYt.x(new Runnable() { // from class: def.-$$Lambda$awn$_d-cTba5CRNuebp97syLLhkWSs0
            @Override // java.lang.Runnable
            public final void run() {
                awn.this.adl();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void adl() {
        this.bYt.ads();
        adk();
    }

    private void adk() {
        this.bYt.adt().setResult(-1);
        bjl.avl().ai(this.bYt.adt());
    }

    @Override // android.support.v4.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
    }
}
