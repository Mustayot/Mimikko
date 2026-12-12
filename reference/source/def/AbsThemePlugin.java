/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.beq
 * 原始类名 : AbsThemePlugin
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/beq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.support.annotation.CallSuper;
import android.support.annotation.NonNull;

/* compiled from: AbsThemePlugin.java */
/* loaded from: classes3.dex */
public abstract class AbsThemePlugin implements IThemePlugin {
    bfa cQG;

    @Override // def.bew
    public boolean atl() {
        return false;
    }

    @Override // def.bew
    public Bitmap nG(int i) {
        return null;
    }

    @Override // def.bew
    @CallSuper
    public boolean a(@NonNull Context context, bfa bfaVar) {
        this.cQG = bfaVar;
        return true;
    }

    protected void a(Bitmap... bitmapArr) {
        for (Bitmap bitmap : bitmapArr) {
            bfd.F(bitmap);
        }
    }
}
