/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.pa
 * 原始类名 : DrawableTransitionOptions
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/pa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import def.DrawableCrossFadeFactory;

/* compiled from: DrawableTransitionOptions.java */
/* loaded from: classes.dex */
public final class DrawableTransitionOptions extends com.bumptech.glide.m<pa, Drawable> {
    @NonNull
    public static pa zv() {
        return new DrawableTransitionOptions().zw();
    }

    @NonNull
    public static pa cK(int i) {
        return new DrawableTransitionOptions().cL(i);
    }

    @NonNull
    public static pa c(@NonNull rb rbVar) {
        return new DrawableTransitionOptions().d(rbVar);
    }

    @NonNull
    public static pa c(@NonNull rb.a aVar) {
        return new DrawableTransitionOptions().d(aVar);
    }

    @NonNull
    public static pa f(@NonNull rf<Drawable> rfVar) {
        return new DrawableTransitionOptions().b(rfVar);
    }

    @NonNull
    public pa zw() {
        return d(new DrawableCrossFadeFactory.a());
    }

    @NonNull
    public pa cL(int i) {
        return d(new DrawableCrossFadeFactory.a(i));
    }

    @NonNull
    public pa d(@NonNull rb rbVar) {
        return b(rbVar);
    }

    @NonNull
    public pa d(@NonNull rb.a aVar) {
        return d(aVar.By());
    }
}
