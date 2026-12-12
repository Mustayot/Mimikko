/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.qw
 * 原始类名 : Target
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/qw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;

/* compiled from: Target.java */
/* loaded from: classes.dex */
public interface Target<R> extends com.bumptech.glide.manager.i {
    public static final int aIZ = Integer.MIN_VALUE;

    @Nullable
    com.bumptech.glide.request.c Ai();

    void a(@NonNull qv qvVar);

    void a(@NonNull R r, @Nullable re<? super R> reVar);

    void b(@NonNull qv qvVar);

    void i(@Nullable Drawable drawable);

    void j(@Nullable Drawable drawable);

    void k(@Nullable Drawable drawable);

    void k(@Nullable com.bumptech.glide.request.c cVar);
}
