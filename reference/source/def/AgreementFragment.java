/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awh
 * 原始类名 : AgreementFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.webkit.WebView;
import com.mimikko.mimikkoui.feature_launcher_init.activity.GuideActivity;
import com.mimikko.mimikkoui.feature_launcher_init.view.GuideButtonImageView;
import def.R;
import DoubleSupplier.reactivex.functions.Consumer;

/* compiled from: AgreementFragment.java */
/* loaded from: classes3.dex */
public class AgreementFragment extends BaseFragment {
    private static final String TAG = "AgreementFragment";
    private GuideButtonImageView bYs;
    awr bYt;
    private WebView mWebView;

    @Override // def.awi
    protected int adg() {
        return awf.l.fragment_new_agreement;
    }

    @Override // def.awi
    protected void aV(View view) {
        this.bYt = ((GuideActivity) getActivity()).adc();
        this.bYs = (GuideButtonImageView) view.findViewById(awf.i.btn_agree_next);
        this.mWebView = (WebView) view.findViewById(awf.i.webView_agreement);
        if (this.mWebView != null) {
            this.mWebView.setBackgroundColor(0);
            this.mWebView.getBackground().setAlpha(51);
            this.mWebView.loadUrl("file:///android_asset/agreement.html");
        }
        ZR();
    }

    private void ZR() {
        aX(this.bYs).subscribe(new Consumer() { // from class: def.-$$Lambda$awh$b6ApcJOW93QCDqoNsI-ifmxVu34
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                awh.this.at(obj);
            }
        });
        kg(awf.i.btn_agree_back).subscribe(new Consumer() { // from class: def.-$$Lambda$awh$vcMhxh2CTCG8qWmD2VHtlHsbDXY
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                awh.this.as(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void at(Object obj) throws Exception {
        this.bYt.setCurrentItem(2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void as(Object obj) throws Exception {
        this.bYt.setCurrentItem(0);
    }

    @Override // android.support.v4.app.Fragment
    public void setUserVisibleHint(boolean z) {
        super.setUserVisibleHint(z);
        if (z) {
            this.bYt.adq();
        }
    }
}
