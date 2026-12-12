/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aws
 * 原始类名 : LauncherInitMaster
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aws.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import com.mimikko.common.App;
import com.mimikko.common.config.enums.Career;
import def.R;
import java.util.Date;

/* compiled from: LauncherInitMaster.java */
/* loaded from: classes3.dex */
public class LauncherInitMaster {
    private static volatile aws bZb;
    private yt<String> bZc;
    private yt<Career> bZd;
    private yt<String> bZe;
    private yt<Boolean> bZf;
    private yw bZg;
    private Context mContext;

    public static aws adz() {
        if (bZb == null) {
            synchronized (aws.class) {
                if (bZb == null) {
                    bZb = new LauncherInitMaster(App.WY());
                }
            }
        }
        return bZb;
    }

    private aws(Context context) {
        this.mContext = context;
        this.bZg = bjo.gH(context);
        a(this.bZg);
    }

    private void a(yw ywVar) {
        this.bZc = ywVar.B(bjn.cYh, this.mContext.getString(awf.m.text_luancher_name));
        this.bZd = ywVar.a("key_career", (String) Career.STUDENT, (Class<String>) Career.class);
        this.bZe = ywVar.B("key_birthday", bgs.a(new Date(), this.mContext.getString(awf.m.dateformat_date_with_year_zh)));
        this.bZf = ywVar.a(bjn.cYc, (Boolean) false);
    }

    public void fD(String str) {
        this.bZc.set(str);
    }

    public String adw() {
        return this.bZc.get();
    }

    public String getBirthday() {
        return this.bZe.get();
    }

    public void e(Date date) {
        this.bZe.set(bgs.a(date, this.mContext.getString(awf.m.dateformat_date_with_year_zh)));
    }

    public void setBirthday(String str) {
        this.bZe.set(str);
    }

    public String adA() {
        return this.bZd.get().getText(this.mContext.getResources());
    }

    public void b(Career career) {
        this.bZd.set(career);
    }

    public void fE(String str) {
        this.bZd.set(Career.valueOf(str));
    }

    public Boolean adB() {
        return this.bZf.get();
    }

    public void dc(boolean z) {
        this.bZf.set(Boolean.valueOf(z));
    }
}
