/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bff
 * 原始类名 : ThemeApplyEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bff.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.support.annotation.NonNull;
import java.lang.ref.WeakReference;

/* compiled from: ThemeApplyEvent.java */
/* loaded from: classes3.dex */
public class ThemeApplyEvent {
    WeakReference<bfg> cRd;
    String cQY = "";
    String cQZ = "";
    String cRa = "";
    int versionCode = 0;
    int themeType = 0;
    boolean cRb = false;
    boolean cRc = false;

    public bfe ab(@NonNull Activity activity) {
        bfe bfeVar = new ThemeApplyAction(activity, this);
        bfeVar.ats();
        return bfeVar;
    }

    public bff hV(String str) {
        this.cQZ = str;
        return this;
    }

    public bff hW(String str) {
        this.cRa = str;
        return this;
    }

    public bff nI(int i) {
        this.themeType = i;
        return this;
    }

    public bff eF(boolean z) {
        this.cRc = z;
        return this;
    }

    public bff a(bfg bfgVar) {
        this.cRd = new WeakReference<>(bfgVar);
        return this;
    }

    public void eG(boolean z) {
        this.cRb = z;
    }

    public bff hX(String str) {
        this.cQY = str;
        return this;
    }

    public bff nJ(int i) {
        this.versionCode = i;
        return this;
    }

    public String toString() {
        return "ThemeApplyEvent{themeName='" + this.cQY + "', themePkgName='" + this.cQZ + "', themeFilePath='" + this.cRa + "', versionCode=" + this.versionCode + ", themeType=" + this.themeType + ", applyWallpapers=" + this.cRb + ", autoFinishActivity=" + this.cRc + ", listener=" + this.cRd + '}';
    }
}
