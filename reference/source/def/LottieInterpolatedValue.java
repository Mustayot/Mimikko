/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.du
 * 原始类名 : LottieInterpolatedValue
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/du.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.animation.Interpolator;
import android.view.animation.LinearInterpolator;

/* compiled from: LottieInterpolatedValue.java */
/* loaded from: classes3.dex */
abstract class LottieInterpolatedValue<T> extends LottieValueCallback<T> {
    private final T ln;
    private final T lo;
    private final Interpolator lp;

    abstract T a(T t, T t2, float f);

    du(T t, T t2) {
        this(t, t2, new LinearInterpolator());
    }

    du(T t, T t2, Interpolator interpolator) {
        this.ln = t;
        this.lo = t2;
        this.lp = interpolator;
    }

    @Override // def.dy
    public T a(dq<T> dqVar) {
        return a(this.ln, this.lo, this.lp.getInterpolation(dqVar.eh()));
    }
}
