/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bav
 * 原始类名 : LetterModel
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bav.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.net.Uri;

/* compiled from: LetterModel.java */
/* loaded from: classes3.dex */
public class LetterModel {
    private static final int czs = 0;
    private static final int czt = 1;
    public int color;
    public Uri czu;
    public Uri czv;
    public Uri czw;
    public boolean czx;
    public String desc;
    public String id;
    public int type;

    public bav() {
    }

    public bav(String str) {
        this.id = str;
    }

    public boolean aoq() {
        return this.type == 1;
    }

    public String toString() {
        return "LetterModel{id='" + this.id + "', color=" + this.color + ", thumbUri=" + this.czu + ", bgThumbUri=" + this.czv + ", bgUri=" + this.czw + ", selected=" + this.czx + ", desc='" + this.desc + "'}";
    }
}
