/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awp
 * 原始类名 : SetLauncherFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.widget.RadioGroup;
import com.mimikko.mimikkoui.feature_launcher_init.activity.GuideActivity;
import com.mimikko.mimikkoui.feature_launcher_init.view.GuideButtonImageView;
import def.R;
import DoubleSupplier.reactivex.functions.Consumer;

/* compiled from: SetLauncherFragment.java */
/* loaded from: classes3.dex */
public class SetLauncherFragment extends BaseFragment {
    private boolean bYG;
    private boolean bYH;
    GuideButtonImageView bYs;
    awr bYt;
    RadioGroup bYz;
    private com.mimikko.mimikkoui.desktopresolver.c mIDefaultHomeCallBack = new com.mimikko.mimikkoui.desktopresolver.c() { // from class: def.-$$Lambda$awp$PABKzuStTXmp77fZsi3FaZiyCjM
        @Override // com.mimikko.mimikkoui.desktopresolver.c
        public final void onSetDeskHomeEnd(boolean z) {
            awp.this.cZ(z);
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cZ(boolean z) {
        this.bYG = true;
    }

    @Override // def.awi
    protected int adg() {
        return awf.l.fragment_new_setlauncher;
    }

    @Override // def.awi
    protected void aV(View view) {
        this.bYt = ((GuideActivity) getActivity()).adc();
        this.bYs = (GuideButtonImageView) view.findViewById(awf.i.btn_setlauncher_next);
        this.bYz = (RadioGroup) view.findViewById(awf.i.rg_group_set_launcher);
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
            this.bYt.adq();
            this.bYz.check(this.bYt.adx() ? awf.i.rbtn_to_set : awf.i.rbtn_not_set);
            this.bYH = this.bYt.adx();
            this.bYG = false;
        }
    }

    private void ZR() {
        this.bYz.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: def.-$$Lambda$awp$C5nve4dKvyB4bqssCHuGVLn0fX0
            @Override // android.widget.RadioGroup.OnCheckedChangeListener
            public final void onCheckedChanged(RadioGroup radioGroup, int i) {
                awp.this.b(radioGroup, i);
            }
        });
        aX(this.bYs).subscribe(new Consumer() { // from class: def.-$$Lambda$awp$tHzkoFM_yqHMJaqazYs_zaGRhKM
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                awp.this.au(obj);
            }
        });
        kg(awf.i.btn_setlauncher_back).subscribe(new Consumer() { // from class: def.-$$Lambda$awp$GMqCU9IBU9DnqIilI2qVzfw8ISc
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                awp.this.ax(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(RadioGroup radioGroup, int i) {
        if (i == awf.i.rbtn_to_set) {
            this.bYt.da(true);
        } else if (i == awf.i.rbtn_not_set) {
            this.bYt.da(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void au(Object obj) throws Exception {
        if (this.bYt.ady() && this.bYH != this.bYt.adx() && !this.bYG) {
            com.mimikko.mimikkoui.desktopresolver.b.aal().a(getContext(), this.mIDefaultHomeCallBack);
        } else if (!this.bYt.ady() && this.bYt.adx() && !this.bYG) {
            com.mimikko.mimikkoui.desktopresolver.b.aal().a(getContext(), this.mIDefaultHomeCallBack);
        } else {
            this.bYt.setCurrentItem(6);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ax(Object obj) throws Exception {
        this.bYt.setCurrentItem(4);
    }
}
