/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayz
 * 原始类名 : MimikkoPreviewAppWidgetGroupMetaData
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ayz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ComponentName;
import java.util.List;

/* compiled from: MimikkoPreviewAppWidgetGroupMetaData.java */
/* loaded from: classes3.dex */
public class MimikkoPreviewAppWidgetGroupMetaData {
    private String apf;
    private String csN;
    private List<ComponentName> csO;
    private String packageName;
    private String title;
    private boolean zj;

    public String getPackageName() {
        return this.packageName;
    }

    public void gy(String str) {
        this.packageName = str;
    }

    public String getTitle() {
        return this.title;
    }

    public void setTitle(String str) {
        this.title = str;
    }

    public boolean alZ() {
        return this.zj;
    }

    public void dX(boolean z) {
        this.zj = z;
    }

    public String ama() {
        return this.csN;
    }

    public void gB(String str) {
        this.csN = str;
    }

    public String amb() {
        return this.apf;
    }

    public void gC(String str) {
        this.apf = str;
    }

    public List<ComponentName> amc() {
        return this.csO;
    }

    public void aN(List<ComponentName> list) {
        this.csO = list;
    }
}
