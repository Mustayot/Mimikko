/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bfh
 * 原始类名 : AppInfo
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bfh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;

/* compiled from: AppInfo.java */
/* loaded from: classes3.dex */
public class AppInfo implements Comparable {
    public boolean cRe = true;
    public Drawable icon;
    public String name;
    public String pkg;
    public int versionCode;

    public bfh(String str, String str2, int i, Drawable drawable) {
        this.name = str;
        this.pkg = str2;
        this.icon = drawable;
        this.versionCode = i;
    }

    public String toString() {
        return "AppInfo{pkg='" + this.pkg + "', icon=" + this.icon + '}';
    }

    @Override // java.lang.Comparable
    public int compareTo(@NonNull Object obj) {
        bfh bfhVar = (bfh) obj;
        int compareTo = this.pkg.compareTo(bfhVar.pkg);
        return compareTo != 0 ? compareTo : this.name.compareTo(bfhVar.name);
    }
}
