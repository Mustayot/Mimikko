/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awr
 * 原始类名 : GuidePresenter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import com.mimikko.common.config.enums.Career;
import com.mimikko.mimikkoui.feature_launcher_init.activity.GuideActivity;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.UserCardPresenter;
import def.R;
import java.util.Date;

/* compiled from: GuidePresenter.java */
/* loaded from: classes3.dex */
public class GuidePresenter {
    public static final boolean bYM = false;
    public static final int bYT = 0;
    public static final int bYU = 1;
    public static final int bYV = 2;
    public static final int bYW = 3;
    public static final int bYX = 4;
    public static final int bYY = 5;
    public static final int bYZ = 6;
    public static final int bZa = 7;
    GuideActivity bYN;
    private Career bYO;
    private String bYP;
    private Date bYQ;
    private boolean bYR = true;
    private boolean bYS = false;
    private Handler mHandler = new Handler(Looper.getMainLooper());

    public void adq() {
    }

    public void ki(int i) {
    }

    public awr(GuideActivity guideActivity) {
        this.bYN = guideActivity;
        adp();
    }

    private void adp() {
        this.bYO = Career.STUDENT;
        this.bYP = this.bYN.getContext().getString(awf.m.text_luancher_name);
        this.bYQ = new Date();
        this.bYR = true;
    }

    public void setCurrentItem(int i) {
        this.bYN.setCurrentItem(i);
    }

    public void ada() {
        this.bYN.ada();
    }

    public void adb() {
        this.bYN.adb();
    }

    public Animation adr() {
        return AnimationUtils.loadAnimation(this.bYN.getContext(), awf.a.fade_in_guide);
    }

    public void ba(View view) {
        view.setVisibility(0);
        view.startAnimation(AnimationUtils.loadAnimation(this.bYN.getContext(), awf.a.fade_in_guide));
    }

    public void ads() {
        aws.adz().fD(adw());
        aws.adz().b(this.bYO);
        aws.adz().setBirthday(adv());
        aws.adz().dc(true);
    }

    public GuideActivity adt() {
        return this.bYN;
    }

    public void a(Career career) {
        this.bYO = career;
    }

    public String adu() {
        return this.bYO.getText(this.bYN.getContext().getResources());
    }

    public void d(Date date) {
        this.bYQ = date;
    }

    public String adv() {
        return bgs.a(this.bYQ, this.bYN.getContext().getString(awf.m.dateformat_date_with_year_zh));
    }

    public void fC(String str) {
        this.bYP = str;
    }

    public String adw() {
        return this.bYP;
    }

    public void da(boolean z) {
        this.bYR = z;
    }

    public boolean adx() {
        return this.bYR;
    }

    public boolean ady() {
        return this.bYS;
    }

    public void db(boolean z) {
        this.bYS = z;
    }

    public void onDestroy() {
        awt.adC().adE();
        this.mHandler.removeCallbacksAndMessages(null);
    }

    public void x(Runnable runnable) {
        this.mHandler.postDelayed(runnable, UserCardPresenter.cxy);
    }
}
