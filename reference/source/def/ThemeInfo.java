/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bfa
 * 原始类名 : ThemeInfo
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bfa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: ThemeInfo.java */
/* loaded from: classes3.dex */
public class ThemeInfo implements Cloneable {
    public String filePath;
    public String name;
    public String packageName;
    public int themeType;
    public int versionCode;

    public bfa() {
    }

    public bfa(int i, String str, int i2) {
        this.themeType = i;
        this.packageName = str;
        this.versionCode = i2;
    }

    public String toString() {
        return "ThemeInfo{themeType=" + this.themeType + ", packageName='" + this.packageName + "', versionCode=" + this.versionCode + '}';
    }

    public Object clone() {
        try {
            return super.clone();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}
