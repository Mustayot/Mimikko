/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.blz
 * 原始类名 : UserInfoMaster
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/blz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import com.mimikko.common.App;
import com.mimikko.common.config.enums.Career;
import com.mimikko.user.b;
import com.mimikko.user.beans.UserInformation;
import java.util.Calendar;

/* compiled from: UserInfoMaster.java */
/* loaded from: classes3.dex */
public class UserInfoMaster {
    public static final String TAG = "UserInfoMaster";
    private static volatile blz dvC;
    private Context mContext = App.WY().getApplicationContext();
    private yt<String> dvD = bjo.gK(this.mContext).B(bju.cZi, "");
    private yt<String> dvE = bjo.gH(this.mContext).B(bjn.cYh, "");
    private yt<Career> dvH = bjo.gH(this.mContext).a("key_career", (String) Career.STUDENT, (Class<String>) Career.class);
    private yt<String> dvF = bjo.gH(this.mContext).B("key_birthday", "");
    private yt<String> dvG = bjo.gK(this.mContext).B(bjn.cYm, "");

    private blz() {
    }

    public static blz aCQ() {
        if (dvC == null) {
            synchronized (blz.class) {
                if (dvC == null) {
                    dvC = new UserInfoMaster();
                }
            }
        }
        return dvC;
    }

    public UserInformation aCR() {
        if (TextUtils.isEmpty(this.dvD.get())) {
            return null;
        }
        return (UserInformation) new com.google.gson.e().e(this.dvD.get(), UserInformation.class);
    }

    public void aCS() {
        this.dvD.delete();
    }

    public void e(UserInformation userInformation) {
        if (userInformation == null || TextUtils.isEmpty(userInformation.getBirthday())) {
            Log.e(TAG, "in setUserInfo UserInfo is empty");
            return;
        }
        this.dvE.set(userInformation.getUIName());
        this.dvH.set(blw.pv(userInformation.getIdentity()));
        if (userInformation.getBirthday().length() >= 10) {
            this.dvF.set(ly(userInformation.getBirthday().substring(0, 10)));
        }
    }

    public UserInformation hm(Context context) {
        UserInformation userInformation = new UserInformation();
        userInformation.setUIName(TextUtils.isEmpty(this.dvE.get()) ? "" : this.dvE.get());
        userInformation.setIdentity(blw.ar(context, this.dvH.get().getText(context.getResources())));
        userInformation.setBirthday(TextUtils.isEmpty(this.dvF.get()) ? "" : this.dvF.get());
        return userInformation;
    }

    private String ly(String str) {
        Calendar ac = bgs.ac(str, this.mContext.getString(b.q.dateformat_date_with_year_en));
        if (ac == null) {
            bgl.d(TAG, "parseInitDate error...");
            return "";
        }
        return bgs.a(ac.getTime(), this.mContext.getString(b.q.dateformat_date_with_year_zh));
    }

    public void lz(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.dvG.set(str);
    }

    public String aCT() {
        return this.dvG.get();
    }
}
