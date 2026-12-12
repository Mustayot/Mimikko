/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.qk
 * 原始类名 : BaseTarget
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/qk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.drawable.Drawable;
import android.support.annotation.Nullable;

/* compiled from: BaseTarget.java */
/* loaded from: classes.dex */
public abstract class BaseTarget<Z> implements Target<Z> {
    private com.bumptech.glide.request.c aHF;

    @Override // def.qw
    public void i(@Nullable Drawable drawable) {
    }

    @Override // def.qw
    public void j(@Nullable Drawable drawable) {
    }

    @Override // def.qw
    public void k(@Nullable Drawable drawable) {
    }

    @Override // com.bumptech.glide.manager.i
    public void onDestroy() {
    }

    @Override // com.bumptech.glide.manager.i
    public void onStart() {
    }

    @Override // com.bumptech.glide.manager.i
    public void onStop() {
    }

    @Override // def.qw
    public void k(@Nullable com.bumptech.glide.request.c cVar) {
        this.aHF = cVar;
    }

    @Override // def.qw
    @Nullable
    public com.bumptech.glide.request.c Ai() {
        return this.aHF;
    }
}
