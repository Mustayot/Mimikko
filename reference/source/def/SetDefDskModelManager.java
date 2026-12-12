/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avs
 * 原始类名 : SetDefDskModelManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.text.TextUtils;

/* compiled from: SetDefDskModelManager.java */
/* loaded from: classes3.dex */
public class SetDefDskModelManager {
    private static avs bUD = new SetDefDskModelManager();
    private avf bUE = new SetDefDskModel();
    private boolean bUF = false;
    private boolean bUG = false;

    private avs() {
    }

    public static avs abE() {
        return bUD;
    }

    public avs fq(String str) {
        this.bUE.fm(str);
        return this;
    }

    public final void di(Context context) {
        if (this.bUG) {
            return;
        }
        this.bUG = true;
        E(context, "sl_pop");
    }

    public void E(Context context, String str) {
        if (context == null || TextUtils.isEmpty(str)) {
            return;
        }
        abE().bUE.fk(str);
    }

    public boolean abF() {
        return this.bUF;
    }

    public void cM(boolean z) {
        this.bUF = z;
    }

    public boolean abG() {
        return this.bUG;
    }

    public void cN(boolean z) {
        this.bUG = z;
    }
}
