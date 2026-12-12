package com.mimikko.servant.function.setting;

import android.app.Dialog;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import android.util.SparseIntArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.SeekBar;
import android.widget.TextView;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.servant.b;
import com.mimikko.servant.function.setting.MyServantSettingActivity;
import com.mimikko.servant.utils.f;
import com.mimikko.servant.utils.g;
import def.atr;
import def.bep;
import def.bfz;
import def.bgl;
import def.bgp;
import def.bhs;
import def.bip;
import def.bis;
import def.bit;
import def.biw;
import def.bja;
import def.ff;
import java.text.DecimalFormat;
import java.util.ArrayList;

@ff(path = "/servant/settings")
/* loaded from: classes2.dex */
public class MyServantSettingActivity extends BaseSkinActivity {
    private static final String TAG = "MyServantSettingActivit";

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_servant_setting_fragment;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(Bundle bundle) {
        eP(true);
        super.o(bundle);
        if (bundle == null) {
            getSupportFragmentManager().beginTransaction().add(b.i.fl_container, new a()).commit();
        }
        super.o(bundle);
    }

    public static class a extends bis implements SharedPreferences.OnSharedPreferenceChangeListener {
        private f dhL = f.ayX();
        private Dialog mDialog;

        @Override // android.support.v4.app.Fragment
        public void onCreate(@Nullable Bundle bundle) {
            super.onCreate(bundle);
            com.mimikko.mimikkoui.servant_library.utils.b.fw(this.mContext).registerOnSharedPreferenceChangeListener(this);
        }

        @Override // def.bis
        protected void h(ViewGroup viewGroup) {
            View inflate = LayoutInflater.from(this.mContext).inflate(b.l.item_footer_servant_setting, viewGroup, false);
            inflate.findViewById(b.i.ll_reset_servant).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.servant.function.setting.-$$Lambda$MyServantSettingActivity$a$iUjTIPB3_s-O-tJii_o4E529ncY
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MyServantSettingActivity.a.this.cC(view);
                }
            });
            cB(inflate);
            cf(inflate);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void cC(View view) {
            ayn();
        }

        @Override // def.bis
        protected void abU() {
            boolean z = !this.dhL.isMute();
            ArrayList<b> arrayList = new ArrayList();
            arrayList.add(new b(b.n.text_notice_remind_switch, b.n.text_notice_remind_switch_desc, bep.cNP, 1));
            arrayList.add(new b(b.n.text_notice_dressup_switch, b.n.text_notice_dressup_switch_desc, bep.cNG, 1));
            arrayList.add(new b(b.n.text_notice_gravity_switch, b.n.text_notice_gravity_switch_desc, bep.cNH, 1));
            arrayList.add(new b(b.n.text_notice_mutual_switch, b.n.text_notice_mutual_switch_desc, bep.cNI, 1));
            arrayList.add(new b(b.n.text_notice_battery_switch, b.n.text_notice_battery_switch_desc, bep.cNK, 1));
            arrayList.add(new b(b.n.text_notice_network_switch, b.n.text_notice_network_switch_desc, bep.cNL, 1));
            arrayList.add(new b(b.n.text_notice_app_switch, b.n.text_notice_app_switch_desc, bep.cNM, 1));
            arrayList.add(new b(b.n.text_notice_random_switch, b.n.text_notice_random_switch_desc, bep.cNF, 1, false));
            arrayList.add(new b(b.n.text_servant_enable, b.n.text_servant_enable_desc, bep.cNO, 2));
            arrayList.add(new b(b.n.text_servant_touchable, b.n.text_servant_touchable_desc, bep.cNQ, 2));
            arrayList.add(new b(b.n.text_servant_locked, b.n.text_servant_locked_desc, bep.cNR, 2));
            SparseIntArray sparseIntArray = new SparseIntArray();
            sparseIntArray.put(1, b.n.text_servant_setting_notice);
            sparseIntArray.put(2, b.n.text_servant_other_setting);
            SharedPreferences fw = com.mimikko.mimikkoui.servant_library.utils.b.fw(this.mContext);
            bit bitVar = null;
            for (b bVar : arrayList) {
                if (bitVar == null || bitVar.auT() != Integer.valueOf(bVar.cate)) {
                    bitVar = bit.iz(getString(sparseIntArray.get(bVar.cate)));
                    bitVar.aQ(Integer.valueOf(bVar.cate));
                    b(bitVar);
                }
                if (bVar.dhR) {
                    b(bit.a(getString(bVar.bVH), getString(bVar.dhQ), a(bVar) != fw.getBoolean(bVar.key, f.jS(bVar.key)), bVar.cate != 1 || a(bVar) || z, bVar));
                } else {
                    bip a = bit.a(0, getString(bVar.bVH), getString(bVar.dhQ), (String) null);
                    a.aQ(bVar);
                    b(a);
                }
            }
        }

        private boolean a(b bVar) {
            return TextUtils.equals(bVar.key, bep.cNP);
        }

        @Override // def.bis
        public boolean a(@NonNull View view, @NonNull bit bitVar, int i) {
            bgl.d(MyServantSettingActivity.TAG, "onPreferenceClick: value=" + bitVar.auT());
            if ((bitVar.auT() instanceof b) && ((b) bitVar.auT()).dhR) {
                biw biwVar = (biw) bitVar;
                boolean z = !biwVar.checked;
                biwVar.j(view, z);
                b bVar = (b) bitVar.auT();
                boolean z2 = a(bVar) != z;
                bgl.d(MyServantSettingActivity.TAG, "onPreferenceClick: key=" + bVar.key + ", value=" + z2);
                com.mimikko.mimikkoui.servant_library.utils.b.fw(this.mContext).edit().putBoolean(bVar.key, z2).apply();
            } else if (TextUtils.equals(bitVar.title, getString(b.n.text_notice_random_switch))) {
                atr.XL().eA("/servant/setting/random_notice").cn(this.mContext);
            }
            return super.a(view, bitVar, i);
        }

        private void ayn() {
            bgl.d(MyServantSettingActivity.TAG, "resetServantPos: ");
            g.he(this.mContext);
            this.mDialog = new bfz.a(this.mContext).nM(b.n.msg_servant_pos_reset).nR(b.h.ic_prompt_success_100dp).b(b.n.know, (DialogInterface.OnClickListener) null).a(new DialogInterface.OnDismissListener() { // from class: com.mimikko.servant.function.setting.-$$Lambda$MyServantSettingActivity$a$y6bfbpQVWGLq63NFaESOaKh4UzI
                @Override // android.content.DialogInterface.OnDismissListener
                public final void onDismiss(DialogInterface dialogInterface) {
                    MyServantSettingActivity.a.this.k(dialogInterface);
                }
            }).atN();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void k(DialogInterface dialogInterface) {
            this.mDialog = null;
        }

        private void cB(View view) {
            View findViewById = view.findViewById(b.i.layout_shake);
            if (!bgp.cSU) {
                findViewById.setVisibility(8);
                return;
            }
            SeekBar seekBar = (SeekBar) view.findViewById(b.i.sb_shake);
            final TextView textView = (TextView) view.findViewById(b.i.tv_shake);
            seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.mimikko.servant.function.setting.MyServantSettingActivity.a.1
                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onStartTrackingTouch(SeekBar seekBar2) {
                }

                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onProgressChanged(SeekBar seekBar2, int i, boolean z) {
                    a.this.a(textView, i * 0.01f);
                }

                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onStopTrackingTouch(SeekBar seekBar2) {
                    float progress = seekBar2.getProgress() * 0.01f;
                    a.this.a(textView, progress);
                    a.this.dhL.bt(progress);
                }
            });
            seekBar.setProgress((int) (this.dhL.azh() * 100.0f));
            bhs.a(seekBar, bja.auY().getSkinThemeColor());
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void a(TextView textView, float f) {
            textView.setText(new DecimalFormat("0.00").format(f));
        }

        @Override // android.support.v4.app.Fragment
        public void onDestroy() {
            com.mimikko.mimikkoui.servant_library.utils.b.fw(this.mContext).unregisterOnSharedPreferenceChangeListener(this);
            if (this.mDialog != null && this.mDialog.isShowing()) {
                this.mDialog.dismiss();
                this.mDialog = null;
            }
            super.onDestroy();
        }

        @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
        public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
            if (TextUtils.equals(str, bep.cNP)) {
                boolean isMute = this.dhL.isMute();
                bgl.d(MyServantSettingActivity.TAG, "onSharedPreferenceChanged isMute=" + isMute);
                for (bit bitVar : auR()) {
                    if (bitVar.auT() instanceof b) {
                        b bVar = (b) bitVar.auT();
                        if (bVar.cate == 1) {
                            if (a(bVar)) {
                                biw biwVar = (biw) bitVar;
                                if (biwVar.checked == isMute) {
                                    biwVar.setChecked(!isMute);
                                    c(bitVar);
                                }
                            } else {
                                bitVar.setEnable(!isMute);
                                c(bitVar);
                            }
                        }
                    }
                }
            }
        }
    }

    static class b {
        public static final int dhO = 1;
        public static final int dhP = 2;
        public int bVH;
        public int cate;
        public int dhQ;
        public boolean dhR;
        public String key;

        public b(int i, int i2, String str, int i3, boolean z) {
            this.bVH = i;
            this.dhQ = i2;
            this.key = str;
            this.cate = i3;
            this.dhR = z;
        }

        public b(int i, int i2, String str, int i3) {
            this(i, i2, str, i3, true);
        }

        public String toString() {
            return "ServantSettingInfo{titleResId=" + this.bVH + ", summaryResId=" + this.dhQ + ", key='" + this.key + "', cate=" + this.cate + ", isSwitch=" + this.dhR + '}';
        }
    }
}
