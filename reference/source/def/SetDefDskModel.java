/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avf
 * 原始类名 : SetDefDskModel
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: SetDefDskModel.java */
/* loaded from: classes3.dex */
public class SetDefDskModel {
    private String bTY = "";
    private String bTZ = "";
    private String bUa = "";
    private String bUb = "";
    private long bUc;

    public String aar() {
        return this.bTY;
    }

    public void fk(String str) {
        this.bTY = str;
    }

    public void fl(String str) {
        if (str == null) {
            str = "";
        }
        this.bTZ = str;
    }

    public String aas() {
        return this.bTZ;
    }

    public void fm(String str) {
        if (str == null) {
            str = "";
        }
        this.bUa = str;
    }

    public String aat() {
        return this.bUa;
    }

    public void fn(String str) {
        if (str == null) {
            str = "";
        }
        this.bUb = str;
    }

    public String aau() {
        return this.bUb;
    }

    public String toString() {
        return "SetDefDskModel{actType='" + this.bTY + "', enterScenario='" + this.bTZ + "', settingScenario='" + this.bUa + "', defaultDeskPkg='" + this.bUb + "', preStepTime=" + this.bUc + '}';
    }
}
