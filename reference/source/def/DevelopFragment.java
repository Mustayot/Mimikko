/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axe
 * 原始类名 : DevelopFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axe.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.ActivityManager;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Process;
import android.support.annotation.NonNull;
import android.support.annotation.StringRes;
import android.text.TextUtils;
import android.view.View;
import android.widget.EditText;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.providers.IFloatBallProvider;
import def.PromptDialog;
import java.io.File;
import java.util.ArrayList;
import java.util.List;

/* compiled from: DevelopFragment.java */
/* loaded from: classes3.dex */
public class DevelopFragment extends PreferenceFragmentCompat {
    private static final int START_TAG = 1;
    private static final String TAG = "DevelopFragment";
    private static final int ccI = 0;
    private static final int ccJ = 1000;
    private static final int ccK = 1;
    private static final int ccL = 2;
    private static final int ccM = 5;
    private static final int ccN = 6;
    private static final int ccO = 7;
    private static final int ccP = 8;
    private static final int ccQ = 9;
    private static final int ccR = 10;
    private static final int ccS = 11;
    private static final int ccT = 12;
    private static final int ccU = 13;
    private static final int ccV = 14;
    private static final String ccW = "c5c7026d-fc46-4972-81f6-ceb4978b691d";
    private Dialog ccX;
    private Dialog ccY;
    private List<String> ccZ = new ArrayList();

    private int dg(boolean z) {
        return z ? 1 : 0;
    }

    private boolean kA(int i) {
        return i != 0;
    }

    @Override // def.bis
    protected void afc() {
        this.ccZ.add("否");
        this.ccZ.add("是");
    }

    @Override // def.bis
    protected void abU() {
        b(bit.a(0, "助手开发调试", (String) null, (String) null, "/servant/debug"));
        b(bit.iz(getString(b.m.text_web_store_service_setting)));
        b(bit.c(0, getString(b.m.text_service_settings), ""));
        b(bit.c(0, getString(b.m.text_web_store_url), ""));
        b(bit.c(0, getString(b.m.text_web_store_detail_url), ""));
        b(bit.c(0, getString(b.m.text_web_news_detail_url), ""));
        b(bit.c(0, getString(b.m.text_web_anli_detail_url), ""));
        b(bit.c(0, getString(b.m.text_web_game_url), ""));
        b(bit.c(0, getString(b.m.text_del_servant_file), ""));
        b(bit.c(0, getString(b.m.text_restart), ""));
        b(bit.c(0, getString(b.m.text_random_probability), String.valueOf(com.mimikko.common.utils.h.a(getContext(), com.mimikko.common.settings.b.bLu, 0.25f))));
        b(bit.c(0, getString(b.m.text_min_trigger_millis), String.valueOf(com.mimikko.common.utils.h.b(getContext(), com.mimikko.common.settings.b.bLv, 0L) / 1000)));
        b(bit.c(0, getString(b.m.text_dev_left_drawer_switch), ""));
        b(bit.c(0, getString(b.m.text_dev_open_game), ""));
        b(bit.c(0, getString(b.m.text_clear_all_appearance_file), ""));
        b(bit.c(0, getString(b.m.text_switch_note_html), ""));
        IFloatBallProvider iFloatBallProvider = (IFloatBallProvider) ec.k(IFloatBallProvider.class);
        bgl.d(TAG, "updatePreferenceItems ballProvider=" + iFloatBallProvider);
        if (iFloatBallProvider != null) {
            b(bit.a(0, getString(b.m.settings_title_float_ball), getString(b.m.settings_title_float_ball_desc), (String) null, "/launcher_settings/float_ball"));
        }
    }

    @Override // def.bis
    public boolean a(@NonNull View view, @NonNull bit bitVar, int i) {
        if (bitVar.title.equals(getString(b.m.text_service_settings))) {
            j(9, true);
            return true;
        }
        if (bitVar.title.equals(getString(b.m.text_web_store_url))) {
            k(14, true);
            return true;
        }
        if (bitVar.title.equals(getString(b.m.text_web_store_detail_url))) {
            k(5, true);
            return true;
        }
        if (bitVar.title.equals(getString(b.m.text_web_news_detail_url))) {
            k(6, true);
            return true;
        }
        if (bitVar.title.equals(getString(b.m.text_web_anli_detail_url))) {
            k(7, true);
            return true;
        }
        if (bitVar.title.equals(getString(b.m.text_web_game_url))) {
            k(11, true);
            return true;
        }
        if (bitVar.title.equals(getString(b.m.text_del_servant_file))) {
            afh();
            return true;
        }
        if (bitVar.title.equals(getString(b.m.text_restart))) {
            afg();
            return true;
        }
        if (bitVar.title.equals(getString(b.m.text_random_probability))) {
            a(b.m.text_random_probability, String.valueOf(com.mimikko.common.utils.h.a(getContext(), com.mimikko.common.settings.b.bLu, 0.25f)), bitVar);
            return true;
        }
        if (bitVar.title.equals(getString(b.m.text_min_trigger_millis))) {
            a(b.m.text_min_trigger_millis, String.valueOf(com.mimikko.common.utils.h.b(getContext(), com.mimikko.common.settings.b.bLv, 0L) / 1000), bitVar);
            return true;
        }
        if (TextUtils.equals(bitVar.title, getString(b.m.text_dev_left_drawer_switch))) {
            j(10, true);
            return true;
        }
        if (TextUtils.equals(bitVar.title, getString(b.m.text_clear_all_appearance_file))) {
            afj();
            return true;
        }
        if (TextUtils.equals(bitVar.title, getString(b.m.text_dev_open_game))) {
            j(12, true);
            return true;
        }
        if (TextUtils.equals(bitVar.title, getString(b.m.text_switch_note_html))) {
            j(13, true);
            return true;
        }
        if (!TextUtils.isEmpty(bitVar.cXe)) {
            atr.XL().eA(bitVar.cXe).cn(getActivity());
            return true;
        }
        return super.a(view, bitVar, i);
    }

    private void j(final int i, final boolean z) {
        new PromptDialog.a(getContext()).l(kx(i)).a(this.ccZ, dg(kz(i)), new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axe$5XQKKrl3BTX2iYk1e8ieJ_WWiCA
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                axe.this.a(i, z, dialogInterface, i2);
            }
        }).b(b.m.cancel, (DialogInterface.OnClickListener) null).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int i, boolean z, DialogInterface dialogInterface, int i2) {
        if (i2 < 0) {
            return;
        }
        l(i, kA(i2));
        dialogInterface.dismiss();
        if (z) {
            afg();
        }
    }

    private void a(@StringRes final int i, String str, final bit bitVar) {
        View inflate = View.inflate(getContext(), b.l.dialog_develop_inputurl, null);
        final EditText editText = (EditText) inflate.findViewById(b.i.et_url);
        if (i == b.m.text_random_probability) {
            editText.setInputType(8194);
        } else if (i == b.m.text_min_trigger_millis) {
            editText.setInputType(2);
        }
        editText.setText(str);
        editText.setSelection(editText.getText().length());
        new PromptDialog.a(getContext()).nM(i).bW(inflate).a(b.m.ok, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axe$FelfhCqf2Zee5q3HLfAWTT6PSss
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                axe.this.a(editText, i, bitVar, dialogInterface, i2);
            }
        }).b(b.m.cancel, (DialogInterface.OnClickListener) null).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(EditText editText, int i, bit bitVar, DialogInterface dialogInterface, int i2) {
        String trim = editText.getText().toString().trim();
        if (v(i, trim)) {
            bitVar.setSummary(trim);
            c(bitVar);
        }
        dialogInterface.dismiss();
    }

    private boolean v(@StringRes int i, String str) {
        if (i == b.m.text_random_probability) {
            float floatValue = Float.valueOf(str).floatValue();
            if (floatValue < 0.0f || floatValue > 1.0f) {
                bht.a(getActivity(), "随机事件概率必需在0和1之间");
                return false;
            }
            com.mimikko.common.utils.h.b(getActivity(), com.mimikko.common.settings.b.bLu, floatValue);
            return true;
        }
        if (i != b.m.text_min_trigger_millis) {
            return true;
        }
        com.mimikko.common.utils.h.c(getActivity(), com.mimikko.common.settings.b.bLv, (long) (Float.valueOf(str).floatValue() * 1000.0f));
        return true;
    }

    private void k(final int i, final boolean z) {
        View inflate = View.inflate(getContext(), b.l.dialog_develop_inputurl, null);
        final EditText editText = (EditText) inflate.findViewById(b.i.et_url);
        editText.setText(ky(i));
        editText.setSelection(editText.getText().length());
        new PromptDialog.a(getContext()).l(kx(i)).bW(inflate).a(b.m.ok, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axe$xf6JjLfiIrSC3-SIGvHW-e3DVmQ
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                axe.this.a(editText, i, z, dialogInterface, i2);
            }
        }).b(b.m.cancel, (DialogInterface.OnClickListener) null).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(EditText editText, int i, boolean z, DialogInterface dialogInterface, int i2) {
        w(i, editText.getText().toString().trim());
        dialogInterface.dismiss();
        if (z) {
            afg();
        }
    }

    private String kx(int i) {
        if (i == 5) {
            return getString(b.m.text_web_store_detail_url);
        }
        if (i == 7) {
            return getString(b.m.text_web_anli_detail_url);
        }
        switch (i) {
            case 9:
                return getString(b.m.text_service_settings);
            case 10:
                return getString(b.m.text_dev_left_drawer_switch);
            case 11:
                return getString(b.m.text_web_game_url);
            case 12:
                return getString(b.m.text_dev_open_game);
            case 13:
                return getString(b.m.text_switch_note_html);
            case 14:
                return getString(b.m.text_web_store_url);
            default:
                return null;
        }
    }

    private String ky(int i) {
        if (i == 11) {
            return com.mimikko.mimikkoui.feature_launcher_settings.utils.a.afU().agb();
        }
        if (i == 14) {
            return com.mimikko.mimikkoui.feature_launcher_settings.utils.a.afU().afX();
        }
        switch (i) {
            case 5:
                return com.mimikko.mimikkoui.feature_launcher_settings.utils.a.afU().afY();
            case 6:
                return com.mimikko.mimikkoui.feature_launcher_settings.utils.a.afU().afZ();
            case 7:
                return com.mimikko.mimikkoui.feature_launcher_settings.utils.a.afU().aga();
            default:
                return "";
        }
    }

    private void w(int i, String str) {
        x(i, str);
    }

    private boolean kz(int i) {
        switch (i) {
            case 8:
            case 11:
            default:
                return false;
            case 9:
                return ath.bIT;
            case 10:
                return ath.bJv;
            case 12:
                return ath.bJu;
            case 13:
                return ath.bJw;
        }
    }

    private void l(int i, boolean z) {
        m(i, z);
        if (i != 13) {
            switch (i) {
                case 9:
                    ath.bIT = z;
                    break;
            }
        }
        ath.bJw = z;
    }

    private void x(int i, String str) {
        if (i == 11) {
            com.mimikko.mimikkoui.feature_launcher_settings.utils.a.afU().fN(str);
        }
        if (i == 14) {
            com.mimikko.mimikkoui.feature_launcher_settings.utils.a.afU().fJ(str);
            return;
        }
        switch (i) {
            case 5:
                com.mimikko.mimikkoui.feature_launcher_settings.utils.a.afU().fK(str);
                break;
            case 6:
                com.mimikko.mimikkoui.feature_launcher_settings.utils.a.afU().fL(str);
                break;
            case 7:
                com.mimikko.mimikkoui.feature_launcher_settings.utils.a.afU().fM(str);
                break;
        }
    }

    private void m(int i, boolean z) {
        switch (i) {
            case 8:
                com.mimikko.mimikkoui.feature_launcher_settings.utils.a.afU().dk(z);
                break;
            case 9:
                com.mimikko.mimikkoui.feature_launcher_settings.utils.a.afU().dj(z);
                break;
            case 10:
                bjo.gM(getActivity()).edit().putBoolean(com.mimikko.common.settings.b.bLw, z).apply();
                ath.bJv = z;
                break;
            case 12:
                bjo.gM(getActivity()).edit().putBoolean(com.mimikko.common.settings.b.bLx, z).apply();
                ath.bJu = z;
                break;
            case 13:
                com.mimikko.mimikkoui.feature_launcher_settings.utils.a.afU().dl(z);
                break;
        }
    }

    private void afg() {
        if (this.ccX == null) {
            this.ccX = new PromptDialog.a(getContext()).l("提示").n("是否重启应用?").a(b.m.ok, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axe$olvfbWDCFb_DxfYAA9yKXSrNLF8
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    axe.this.f(dialogInterface, i);
                }
            }).b(b.m.cancel, (DialogInterface.OnClickListener) null).atM();
        }
        this.ccX.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f(DialogInterface dialogInterface, int i) {
        dK(getActivity());
        dialogInterface.dismiss();
    }

    private void afh() {
        if (this.ccY == null) {
            this.ccY = new PromptDialog.a(getContext()).l("提示").n("是否删除助手数据文件?").a(b.m.ok, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axe$ZcZSTW5L8yjTM_aa5F9cN3N-pOg
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    axe.this.e(dialogInterface, i);
                }
            }).b(b.m.cancel, (DialogInterface.OnClickListener) null).atM();
        }
        this.ccY.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void e(DialogInterface dialogInterface, int i) {
        afi();
        dialogInterface.dismiss();
    }

    private void dK(Context context) {
        String packageName = context.getPackageName();
        int myPid = Process.myPid();
        try {
            for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : ((ActivityManager) context.getSystemService("activity")).getRunningAppProcesses()) {
                int i = runningAppProcessInfo.pid;
                if (runningAppProcessInfo.processName != null && runningAppProcessInfo.processName.startsWith(packageName) && i != myPid) {
                    Process.killProcess(i);
                }
            }
        } catch (Exception e) {
            bgl.e(TAG, "killAppAllProcess " + e);
        }
        Process.killProcess(myPid);
    }

    private void afi() {
        String fy = com.mimikko.mimikkoui.servant_library.utils.b.fy(this.mContext);
        if (!bep.cNf.equals(fy)) {
            bht.a(this.mContext, "删除失败,当前助手是" + com.mimikko.mimikkoui.servant_library.utils.b.P(this.mContext, fy));
            return;
        }
        for (File file : new File(bgw.ga(this.mContext), aub.bOJ).listFiles()) {
            bgl.d(TAG, "doDelServantFile: " + file.getName());
            if (!TextUtils.equals(file.getName(), bep.cNf)) {
                bgw.deleteFile(file);
            }
        }
        com.mimikko.mimikkoui.servant_library.utils.b.fw(this.mContext).edit().remove(bep.cNN).apply();
        bht.a(this.mContext, "删除完成");
    }

    private void afj() {
        new PromptDialog.a(getContext()).l("提示").n("是否删除所有文件?").a(b.m.ok, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axe$wjtCVXwhsQrDtT89d2PbGmxcNN4
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                axe.this.d(dialogInterface, i);
            }
        }).b(b.m.cancel, (DialogInterface.OnClickListener) null).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(DialogInterface dialogInterface, int i) {
        afk();
    }

    private void afk() {
        List<String> list = bep.cNm;
        for (File file : new File(bgw.ga(getContext()) + "/servants").listFiles()) {
            if (bgw.W(file) && list.contains(file.getName())) {
                int indexOf = list.indexOf(file.getName());
                for (File file2 : new File(file, "skins").listFiles()) {
                    if (TextUtils.equals(com.mimikko.mimikkoui.servant_library.utils.b.getServantDefAppearanceId(list.get(indexOf)), file2.getName())) {
                        bjm.d(TAG, "this default");
                    } else {
                        bjm.d(TAG, "doDelAppearanceFile delete skin " + file2.getName());
                        bgw.deleteFile(file2);
                    }
                }
            }
        }
        bht.a(getContext(), "删除文件完毕");
    }

    @Override // android.support.v4.app.Fragment
    public void onDestroy() {
        super.onDestroy();
    }
}
