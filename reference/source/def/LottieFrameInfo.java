/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.dq
 * 原始类名 : LottieFrameInfo
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/dq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.RestrictTo;

/* compiled from: LottieFrameInfo.java */
/* loaded from: classes3.dex */
public class LottieFrameInfo<T> {
    private float eO;
    private float eP;
    private T ln;
    private T lo;
    private float lv;
    private float lw;
    private float lx;

    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public dq<T> a(float f, float f2, T t, T t2, float f3, float f4, float f5) {
        this.eO = f;
        this.eP = f2;
        this.ln = t;
        this.lo = t2;
        this.lv = f3;
        this.lw = f4;
        this.lx = f5;
        return this;
    }

    public float bo() {
        return this.eO;
    }

    public float bp() {
        return this.eP;
    }

    public T ed() {
        return this.ln;
    }

    public T ee() {
        return this.lo;
    }

    public float ef() {
        return this.lv;
    }

    public float eg() {
        return this.lw;
    }

    public float eh() {
        return this.lx;
    }
}
