/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axm
 * 原始类名 : Meta
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import org.json.JSONArray;
import org.json.JSONException;

/* compiled from: Meta.java */
/* loaded from: classes3.dex */
public class Meta {
    public static final String FILE_NAME = "lcbkp";
    private static final String TAG = "Meta";
    private static final int XC = 2;
    private static final int Xw = 0;
    private static final int ceE = 1;
    private static final int ceF = 2;
    private static final int ceG = 3;
    private int ceH;
    private String ceI;
    private String mName;
    private int mVersion;

    public axm(String str, int i, String str2) {
        this(2, str, i, str2);
    }

    public axm(int i, String str, int i2, String str2) {
        this.mVersion = i;
        this.mName = str;
        this.ceH = i2;
        this.ceI = str2;
    }

    public void setName(String str) {
        this.mName = str;
    }

    public String getName() {
        return this.mName;
    }

    public int aeL() {
        return this.ceH;
    }

    public String agj() {
        return this.ceI;
    }

    public int getVersion() {
        return this.mVersion;
    }

    public void kt(int i) {
        this.ceH = i;
    }

    public void fV(String str) {
        this.ceI = str;
    }

    public static axm fW(String str) {
        try {
            JSONArray jSONArray = new JSONArray(str);
            return new Meta(jSONArray.getInt(0), jSONArray.getString(1), jSONArray.getInt(2), jSONArray.getString(3));
        } catch (JSONException e) {
            bgl.e(TAG, "fromString " + e);
            return null;
        }
    }

    public String toString() {
        JSONArray jSONArray = new JSONArray();
        jSONArray.put(2).put(this.mName).put(this.ceH).put(this.ceI);
        return jSONArray.toString();
    }
}
