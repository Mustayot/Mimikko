/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awl
 * 原始类名 : ConfirmFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.widget.TextView;
import com.mimikko.mimikkoui.feature_launcher_init.activity.GuideActivity;
import com.mimikko.mimikkoui.feature_launcher_init.view.GuideButtonImageView;
import def.R;
import DoubleSupplier.reactivex.functions.Consumer;

/* compiled from: ConfirmFragment.java */
/* loaded from: classes3.dex */
public class ConfirmFragment extends BaseFragment {
    TextView bYB;
    TextView bYC;
    TextView bYD;
    TextView bYE;
    GuideButtonImageView bYs;
    awr bYt;
    private final int bYw = 5;

    @Override // def.awi
    protected int adg() {
        return awf.l.fragment_new_confirm;
    }

    @Override // def.awi
    protected void aV(View view) {
        this.bYt = ((GuideActivity) getActivity()).adc();
        this.bYs = (GuideButtonImageView) view.findViewById(awf.i.btn_confirm_next);
        this.bYB = (TextView) view.findViewById(awf.i.tv_confirm_career);
        this.bYC = (TextView) view.findViewById(awf.i.tv_confirm_birthday);
        this.bYD = (TextView) view.findViewById(awf.i.tv_confirm_launcher);
        this.bYE = (TextView) view.findViewById(awf.i.tv_is_set_def);
    }

    @Override // def.awi
    protected void aW(View view) {
        super.aW(view);
        ZR();
    }

    @Override // android.support.v4.app.Fragment
    public void setUserVisibleHint(boolean z) {
        super.setUserVisibleHint(z);
        if (z) {
            ZQ();
            this.bYt.ki(5);
        }
    }

    private void ZQ() {
        this.bYB.setText(this.bYt.adu());
        this.bYC.setText(this.bYt.adv());
        this.bYD.setText(this.bYt.adw());
        boolean cD = com.mimikko.mimikkoui.desktopresolver.b.aal().cD(getContext());
        this.bYE.setText(cD ? "是" : "否");
        this.bYt.da(cD);
        this.bYt.db(true);
    }

    private void ZR() {
        aX(this.bYs).subscribe(new Consumer() { // from class: def.-$$Lambda$awl$l1bFPB-a9rp667ew-bOu6QOjCfU
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                awl.this.at(obj);
            }
        });
        kg(awf.i.btn_confirm_back).subscribe(new Consumer() { // from class: def.-$$Lambda$awl$4fxmgvzBFTEh0XGkDQjlj9VN-sY
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                awl.this.as(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void at(Object obj) throws Exception {
        this.bYt.setCurrentItem(7);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void as(Object obj) throws Exception {
        this.bYt.setCurrentItem(5);
    }
}
