/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awv
 * 原始类名 : ScrollerCustomDuration
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.content.Context;
import android.view.animation.Interpolator;
import android.widget.Scroller;

/* compiled from: ScrollerCustomDuration.java */
/* loaded from: classes3.dex */
public class ScrollerCustomDuration extends Scroller {
    private double bZw;

    public awv(Context context) {
        super(context);
        this.bZw = 500.0d;
    }

    public awv(Context context, Interpolator interpolator) {
        super(context, interpolator);
        this.bZw = 500.0d;
    }

    @SuppressLint({"NewApi"})
    public awv(Context context, Interpolator interpolator, boolean z) {
        super(context, interpolator, z);
        this.bZw = 500.0d;
    }

    public void x(double d) {
        this.bZw = d;
    }

    @Override // android.widget.Scroller
    public void startScroll(int i, int i2, int i3, int i4, int i5) {
        super.startScroll(i, i2, i3, i4, (int) this.bZw);
    }
}
