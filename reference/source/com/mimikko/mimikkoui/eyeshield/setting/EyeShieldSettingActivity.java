package com.mimikko.mimikkoui.eyeshield.setting;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.v4.view.GravityCompat;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.text.SpannableStringBuilder;
import android.text.TextPaint;
import android.text.style.ClickableSpan;
import android.view.View;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.eyeshield.c;
import com.mimikko.mimikkoui.eyeshield.d;
import com.mimikko.mimikkoui.eyeshield.e;
import com.mimikko.mimikkoui.eyeshield.setting.EyeShieldSettingActivity;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import def.bfz;
import def.bgl;
import def.bgm;
import def.bgt;
import def.bho;
import def.bis;
import def.bit;
import def.biu;
import def.biv;
import def.biw;
import def.bja;
import def.ee;
import def.eg;
import def.ff;
import java.util.ArrayList;

@ff(path = com.mimikko.mimikkoui.eyeshield.b.bVg)
/* loaded from: classes.dex */
public class EyeShieldSettingActivity extends BaseSkinActivity {
    private static final String TAG = "EyeShieldSettingActivit";
    private Dialog mDialog;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return d.l.activity_settings_fragment;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(Bundle bundle) {
        if (bundle == null) {
            getSupportFragmentManager().beginTransaction().add(d.i.fl_container, new b()).commit();
        }
        super.o(bundle);
        eP(true);
        c(d.h.ic_eye_shield_help_18dp, new View.OnClickListener() { // from class: com.mimikko.mimikkoui.eyeshield.setting.-$$Lambda$EyeShieldSettingActivity$xL32kU1BuYRJd1RDaF_YIeZfwfI
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                EyeShieldSettingActivity.this.aK(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aK(View view) {
        abS();
    }

    private void abS() {
        if (this.mDialog == null) {
            CharSequence string = getString(d.m.eyes_shield_use_rule_content);
            if (eg.eH()) {
                SpannableStringBuilder a2 = bho.a(getString(d.m.eyes_shield_vivo_setting_rule), new bho.a() { // from class: com.mimikko.mimikkoui.eyeshield.setting.-$$Lambda$EyeShieldSettingActivity$BOgd1mnlM27Y8XSM17aSL3YUFP0
                    @Override // def.bho.a
                    public final Object createSpan(CharSequence charSequence) {
                        Object i;
                        i = EyeShieldSettingActivity.this.i(charSequence);
                        return i;
                    }
                });
                a2.insert(0, string);
                string = a2;
            }
            this.mDialog = new bfz.a(this).nM(d.m.eyes_shield_use_rule_title).n(string).nP(GravityCompat.START).a(d.m.know, (DialogInterface.OnClickListener) null).atM();
        }
        if (this.mDialog.isShowing()) {
            return;
        }
        this.mDialog.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Object i(CharSequence charSequence) {
        return new a();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        if (this.mDialog != null) {
            this.mDialog.dismiss();
            this.mDialog = null;
        }
    }

    private class a extends ClickableSpan {
        public a() {
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(@NonNull View view) {
            ee.ey().v(view.getContext());
        }

        @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
        public void updateDrawState(@NonNull TextPaint textPaint) {
            super.updateDrawState(textPaint);
            textPaint.setColor(bja.auY().getSkinThemeColor());
            textPaint.setUnderlineText(true);
            textPaint.clearShadowLayer();
        }
    }

    public static class b extends bis implements biv.a {
        biw bVA;
        biv bVB;
        biv bVC;
        private Dialog mDialog;

        public int aV(float f) {
            return (int) (f * 100.0f);
        }

        public float jV(int i) {
            return i / 100.0f;
        }

        @Override // def.bis
        protected void abU() {
            this.bVA = bit.a(getString(d.m.eyes_shield_label), getString(d.m.eyes_shield_summary), abQ(), true, (Object) null);
            b(this.bVA);
            bit a2 = bit.a(0, getString(d.m.eyes_shield_adjust_temp_label), getString(d.m.eyes_shield_adjust_temp_summary), (Intent) null);
            a2.ze = 1;
            a2.cXg = false;
            b(a2);
            b(bit.a(new a(this.mContext), d.l.layout_color_temps));
            this.bVB = bit.a(0, getString(d.m.eyes_shield_adjust_strength), aV(c.abP().dC(this.mContext)), 0, 100, this);
            b(this.bVB);
            b((bit) this.bVB);
            this.bVC = bit.a(0, getString(d.m.eyes_shield_adjust_brightness), aV(c.abP().dD(this.mContext)), 0, 100, this);
            b(this.bVC);
            b((bit) this.bVC);
        }

        @Override // def.bis
        public boolean a(@NonNull View view, @NonNull bit bitVar, int i) {
            if (bitVar != this.bVA) {
                return false;
            }
            if (!abV()) {
                return true;
            }
            bgl.d(EyeShieldSettingActivity.TAG, " onPreferenceClick isEyeShieldViewAdded = " + abQ());
            this.bVA.setChecked(abQ());
            notifyDataSetChanged();
            return true;
        }

        private boolean abQ() {
            return c.abP().abQ();
        }

        private boolean abV() {
            if (!ee.ey().check(this.mContext)) {
                dismissDialog();
                this.mDialog = new bfz.a(this.mContext).l("提示!").n("您的手机没有授予悬浮窗权限，请开启后再试").a("现在去开启", new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.eyeshield.setting.-$$Lambda$EyeShieldSettingActivity$b$oHnJSMb_Ruzu4fyRw1LV_KO7XEM
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) {
                        EyeShieldSettingActivity.b.this.c(dialogInterface, i);
                    }
                }).b("暂不开启", (DialogInterface.OnClickListener) null).atN();
                return false;
            }
            Context applicationContext = this.mContext.getApplicationContext();
            if (abQ()) {
                c.abP().dz(applicationContext);
            } else {
                c.abP().dy(applicationContext);
            }
            e.h(applicationContext, abQ());
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void c(DialogInterface dialogInterface, int i) {
            if (ee.ey().v(this.mContext)) {
                return;
            }
            abW();
        }

        private void abW() {
            this.mDialog = new bfz.a(this.mContext).l("提示!").n("无法自动跳转设置悬浮窗权限页面，请自行到设置中打开兽耳桌面悬浮窗权限！").a("我知道了", (DialogInterface.OnClickListener) null).atN();
        }

        public void dismissDialog() {
            if (this.mDialog != null && this.mDialog.isShowing()) {
                this.mDialog.dismiss();
            }
            this.mDialog = null;
        }

        @Override // def.biv.a
        public void a(@NonNull biv bivVar) {
            float jV = jV(bivVar.getProgress());
            if (bivVar == this.bVB) {
                c.abP().e(this.mContext, jV);
            } else if (bivVar == this.bVC) {
                c.abP().c(this.mContext, jV);
            }
            b(bivVar);
        }

        public void b(biv bivVar) {
            bivVar.summary = bivVar.getProgress() + "%";
        }

        class a extends bit implements BaseQuickAdapter.OnItemClickListener {
            TempModeAdapter bVD;

            a(Context context) {
                this.bVD = new TempModeAdapter(context);
                ArrayList arrayList = new ArrayList();
                arrayList.add(com.mimikko.mimikkoui.eyeshield.setting.a.n(0, d.m.eyes_shield_temp_mode_0, d.h.eye_shield_temp_mode_0, d.f.eyes_shield_temp_bg_color_0));
                arrayList.add(com.mimikko.mimikkoui.eyeshield.setting.a.n(1, d.m.eyes_shield_temp_mode_1, d.h.eye_shield_temp_mode_1, d.f.eyes_shield_temp_bg_color_1));
                arrayList.add(com.mimikko.mimikkoui.eyeshield.setting.a.n(2, d.m.eyes_shield_temp_mode_2, d.h.eye_shield_temp_mode_2, d.f.eyes_shield_temp_bg_color_2));
                arrayList.add(com.mimikko.mimikkoui.eyeshield.setting.a.n(3, d.m.eyes_shield_temp_mode_3, d.h.eye_shield_temp_mode_3, d.f.eyes_shield_temp_bg_color_3));
                this.bVD.jW(c.abP().dB(context));
                this.bVD.setOnItemClickListener(this);
                this.bVD.addAll(arrayList);
            }

            @Override // def.bit
            public void a(biu biuVar) {
                super.a(biuVar);
                RecyclerView recyclerView = (RecyclerView) biuVar.getView(d.i.custom_recycler_view);
                recyclerView.setLayoutManager(new GridLayoutManager(b.this.mContext, 2));
                if (recyclerView.getAdapter() != this.bVD) {
                    recyclerView.addItemDecoration(new bgm(bgt.dip2px(b.this.mContext, 4.0f)));
                    recyclerView.setAdapter(this.bVD);
                }
            }

            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                com.mimikko.mimikkoui.eyeshield.setting.a aVar = (com.mimikko.mimikkoui.eyeshield.setting.a) baseQuickAdapter.getItem(i);
                if (aVar == null) {
                    return;
                }
                c.abP().q(b.this.mContext, aVar.bVG);
                this.bVD.jW(aVar.bVG);
                this.bVD.notifyDataSetChanged();
            }
        }
    }
}
