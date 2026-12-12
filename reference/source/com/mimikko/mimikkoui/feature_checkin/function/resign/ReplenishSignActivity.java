package com.mimikko.mimikkoui.feature_checkin.function.resign;

import android.R;
import android.app.Dialog;
import android.content.DialogInterface;
import android.support.annotation.NonNull;
import android.support.design.widget.AppBarLayout;
import android.text.TextPaint;
import android.text.method.LinkMovementMethod;
import android.text.style.ClickableSpan;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.feature_checkin.beans.RelenishDataBean;
import com.mimikko.mimikkoui.feature_checkin.function.resign.b;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import def.atr;
import def.auu;
import def.awd;
import def.bfy;
import def.bfz;
import def.bgl;
import def.bho;
import def.bja;
import def.ff;
import java.util.List;

@ff(eV = 1, path = "/checkin/replenishSign")
/* loaded from: classes.dex */
public class ReplenishSignActivity extends MvpActivity<c> implements BaseQuickAdapter.OnItemClickListener, b.InterfaceC0042b {
    private static final String TAG = "ReplenishSignActivity";
    private boolean bWA;
    private TextView bWB;
    private int bWC;
    private TextView bWv;
    private View bWw;
    private ReplenishDateLayout bWx;
    private FrameLayout bWy;
    private AppBarLayout bWz;
    private Dialog mDialog;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return auu.l.activity_replenish_sign;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: ace, reason: merged with bridge method [inline-methods] */
    public c acj() {
        return new c();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.bWw.setBackgroundColor(i);
        this.bWx.setReplenishTextColor(i);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.bWz = (AppBarLayout) findViewById(auu.i.appbar);
        this.bWy = (FrameLayout) findViewById(auu.i.layout_date_container);
        this.bWx = (ReplenishDateLayout) findViewById(auu.i.layout_replenish);
        this.bWB = (TextView) findViewById(auu.i.replenish_explain_text);
        this.bWB.setText(bho.a(getString(auu.m.replenish_explain_text_all), new bho.a() { // from class: com.mimikko.mimikkoui.feature_checkin.function.resign.-$$Lambda$ReplenishSignActivity$wfYL41W88S2x-JuN38RPqW4795Y
            @Override // def.bho.a
            public final Object createSpan(CharSequence charSequence) {
                Object j;
                j = ReplenishSignActivity.this.j(charSequence);
                return j;
            }
        }));
        this.bWB.setMovementMethod(LinkMovementMethod.getInstance());
        View kf = kf(auu.i.introduce_header);
        this.bWv = (TextView) kf.findViewById(auu.i.tv_header_label);
        this.bWw = kf.findViewById(auu.i.iv_header_line);
        this.bWy.setPivotY(0.0f);
        eP(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Object j(CharSequence charSequence) {
        return new a();
    }

    private class a extends ClickableSpan {
        String url;

        public a() {
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(@NonNull View view) {
            bgl.d(ReplenishSignActivity.TAG, "onClick url=" + this.url);
            ReplenishSignActivity.this.acg();
        }

        @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
        public void updateDrawState(@NonNull TextPaint textPaint) {
            super.updateDrawState(textPaint);
            textPaint.setColor(bja.auY().getSkinThemeColor());
            textPaint.setUnderlineText(true);
            textPaint.clearShadowLayer();
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.bWv.setText(getResources().getString(auu.m.resign_note));
        ((c) this.cYO).init();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.bWz.addOnOffsetChangedListener(new AppBarLayout.OnOffsetChangedListener() { // from class: com.mimikko.mimikkoui.feature_checkin.function.resign.-$$Lambda$ReplenishSignActivity$baj--g0Z9XHWmGHDd8ZFp-h6SvY
            @Override // android.support.design.widget.AppBarLayout.OnOffsetChangedListener, android.support.design.widget.AppBarLayout.BaseOnOffsetChangedListener
            public final void onOffsetChanged(AppBarLayout appBarLayout, int i) {
                ReplenishSignActivity.this.a(appBarLayout, i);
            }
        });
        this.bWx.getAdapter().setOnItemClickListener(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(AppBarLayout appBarLayout, int i) {
        this.bWC = i;
        this.bWy.setPivotX(this.bWy.getMeasuredWidth() / 2);
        float f = -i;
        this.bWy.setTranslationY(f);
        float measuredHeight = (f * 1.0f) / this.bWy.getMeasuredHeight();
        this.bWy.setAlpha(1.0f - (0.5f * measuredHeight));
        float f2 = 1.0f - (measuredHeight * 0.1f);
        this.bWy.setScaleX(f2);
        this.bWy.setScaleY(f2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void acg() {
        atr.XL().eA("/store/shopcenter").jm(32768).Q("WhichPage", "Vip").cn(this);
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.resign.b.InterfaceC0042b
    public void setReplenishCardCount(int i) {
        this.bWx.setReplenishCardCount(i);
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.resign.b.InterfaceC0042b
    public void fr(String str) {
        this.bWx.setDateTitle(str);
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.resign.b.InterfaceC0042b
    public void ah(List<RelenishDataBean> list) {
        this.bWx.setData(list);
        if (!this.bWA) {
            this.bWx.post(new Runnable() { // from class: com.mimikko.mimikkoui.feature_checkin.function.resign.-$$Lambda$ReplenishSignActivity$DHx8IPbw475BIMgAp4Hh2VXgVLM
                @Override // java.lang.Runnable
                public final void run() {
                    ReplenishSignActivity.this.ack();
                }
            });
        }
        this.bWA = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ack() {
        awd.d(this, this.bWC != 0);
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.resign.b.InterfaceC0042b
    public void ach() {
        aci();
        this.mDialog = bfy.fU(this);
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.resign.b.InterfaceC0042b
    public void aci() {
        if (this.mDialog != null) {
            this.mDialog.dismiss();
            this.mDialog = null;
        }
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.resign.b.InterfaceC0042b
    public void a(String str, final Runnable runnable) {
        aci();
        this.mDialog = new bfz.a(this).nR(auu.h.ic_image_tip_alert).n(getString(auu.m.msg_confirm_resign, new Object[]{str})).a(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_checkin.function.resign.-$$Lambda$ReplenishSignActivity$Mre_NcFOmNDNPc7nW7GP0REpR7M
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ReplenishSignActivity.a(runnable, dialogInterface, i);
            }
        }).b(R.string.cancel, (DialogInterface.OnClickListener) null).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(Runnable runnable, DialogInterface dialogInterface, int i) {
        if (runnable != null) {
            runnable.run();
        }
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
    public void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        ((c) this.cYO).f(this.bWx.getAdapter().getData(), i);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        aci();
        super.onDestroy();
    }
}
