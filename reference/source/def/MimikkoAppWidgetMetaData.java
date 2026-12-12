/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayy
 * 原始类名 : MimikkoAppWidgetMetaData
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ayy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ComponentName;

/* compiled from: MimikkoAppWidgetMetaData.java */
/* loaded from: classes3.dex */
public class MimikkoAppWidgetMetaData {
    public static final String TAG = "MimikkoAppWidget";
    public ComponentName csJ;
    public int csK;
    public boolean csL;
    public int csM;
    public int flag;
    public int iconResId;
    public String label;
    public int resizeMode;
    public int spanX;
    public int spanY;
    public int zf;
    public int zg;

    public String toString() {
        return "MimikkoAppWidgetMetaData{label='" + this.label + "', cn=" + this.csJ + ", iconResId=" + this.iconResId + ", previewResId=" + this.csK + ", fullSpanX=" + this.csL + ", resizeMode=" + this.resizeMode + ", widgetType=" + this.csM + ", spanX=" + this.spanX + ", spanY=" + this.spanY + ", minSpanX=" + this.zf + ", minSpanY=" + this.zg + ", flag=" + this.flag + '}';
    }
}
