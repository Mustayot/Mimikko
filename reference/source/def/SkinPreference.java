/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cmp
 * 原始类名 : SkinPreference
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cmp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.SharedPreferences;

/* compiled from: SkinPreference.java */
/* loaded from: classes3.dex */
public class SkinPreference {
    private static final String FILE_NAME = "meta-data";
    private static final String ehR = "skin-name";
    private static final String ehS = "skin-strategy";
    private static final String ehT = "skin-user-theme-json";
    private static cmp ehU;
    private final Context ehV;
    private final SharedPreferences ehW;
    private final SharedPreferences.Editor ehX;

    public static void init(Context context) {
        if (ehU == null) {
            synchronized (cmp.class) {
                if (ehU == null) {
                    ehU = new SkinPreference(context.getApplicationContext());
                }
            }
        }
    }

    public static cmp bcm() {
        return ehU;
    }

    private cmp(Context context) {
        this.ehV = context;
        this.ehW = this.ehV.getSharedPreferences(FILE_NAME, 0);
        this.ehX = this.ehW.edit();
    }

    public cmp qq(String str) {
        this.ehX.putString(ehR, str);
        return this;
    }

    public String bcn() {
        return this.ehW.getString(ehR, "");
    }

    public cmp tp(int i) {
        this.ehX.putInt(ehS, i);
        return this;
    }

    public int bco() {
        return this.ehW.getInt(ehS, -1);
    }

    public cmp qr(String str) {
        this.ehX.putString(ehT, str);
        return this;
    }

    public String bcp() {
        return this.ehW.getString(ehT, "");
    }

    public void bcq() {
        this.ehX.apply();
    }
}
