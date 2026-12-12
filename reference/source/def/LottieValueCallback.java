/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.dy
 * 原始类名 : LottieValueCallback
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/dy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.Nullable;
import android.support.annotation.RestrictTo;

/* compiled from: LottieValueCallback.java */
/* loaded from: classes3.dex */
public class LottieValueCallback<T> {
    private final dq<T> hS;

    @Nullable
    private af<?, ?> ly;

    @Nullable
    protected T value;

    public dy() {
        this.hS = new LottieFrameInfo<>();
        this.value = null;
    }

    public dy(@Nullable T t) {
        this.hS = new LottieFrameInfo<>();
        this.value = null;
        this.value = t;
    }

    @Nullable
    public T a(dq<T> dqVar) {
        return this.value;
    }

    public final void setValue(@Nullable T t) {
        this.value = t;
        if (this.ly != null) {
            this.ly.bH();
        }
    }

    @Nullable
    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public final T b(float f, float f2, T t, T t2, float f3, float f4, float f5) {
        return a(this.hS.a(f, f2, t, t2, f3, f4, f5));
    }

    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public final void b(@Nullable af<?, ?> afVar) {
        this.ly = afVar;
    }
}
