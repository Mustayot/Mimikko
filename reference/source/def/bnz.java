/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bnz
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：RippleClickAnimHelper.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bnz.smali
 * ========================================================================= */
package def;

import android.R;
import android.annotation.TargetApi;
import android.graphics.Canvas;
import android.graphics.drawable.RippleDrawable;
import android.util.StateSet;
import android.view.View;

/* compiled from: RippleClickAnimHelper.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0015\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0002\b\u0001\u0018\u00002\u00020\u0001B\u000f\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J(\u0010\u0015\u001a\u00020\u00122\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u0019\u001a\u00020\u00172\u0006\u0010\u001a\u001a\u00020\u0017H\u0016J\u0010\u0010\u001b\u001a\u00020\u00122\u0006\u0010\u001c\u001a\u00020\u001dH\u0016J\u0018\u0010\u001e\u001a\u00020\u00122\u0006\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020 H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R(\u0010\t\u001a\u0004\u0018\u00010\b2\b\u0010\u0007\u001a\u0004\u0018\u00010\b@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\n\u0010\u000b\"\u0004\b\f\u0010\rR\u000e\u0010\u000e\u001a\u00020\u0003X\u0082\u000e¢\u0006\u0002\n\u0000R\u0016\u0010\u000f\u001a\n \u0010*\u0004\u0018\u00010\u00060\u0006X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\""}, aMD = {"Lcom/uchia/patternview/anims/RippleClickAnimHelper;", "Lcom/uchia/patternview/anims/IClickAnim;", "view", "Landroid/view/View;", "(Landroid/view/View;)V", "clickState", "", "value", "Landroid/graphics/drawable/RippleDrawable;", "drawable", "getDrawable", "()Landroid/graphics/drawable/RippleDrawable;", "setDrawable", "(Landroid/graphics/drawable/RippleDrawable;)V", "hostView", "normalState", "kotlin.jvm.PlatformType", "draw", "", "canvas", "Landroid/graphics/Canvas;", "setClickBounds", "left", "", "top", "right", "bottom", "setClickState", "result", "", "setHotspot", "x", "", "y", "patternview_release"}, k = 1)
@TargetApi(21)
/* loaded from: classes3.dex */
public final class bnz implements bny {
    private final int[] dBi;
    private final int[] dBj;
    private View dBk;

    @ckb
    private RippleDrawable dBl;

    public bnz(@cka View view) {
        bzs.j(view, "view");
        this.dBi = StateSet.WILD_CARD;
        this.dBj = new int[]{R.attr.state_enabled, R.attr.state_pressed};
        this.dBk = view;
    }

    @ckb
    public final RippleDrawable aFh() {
        return this.dBl;
    }

    public final void a(@ckb RippleDrawable rippleDrawable) {
        this.dBl = rippleDrawable;
        RippleDrawable rippleDrawable2 = this.dBl;
        if (rippleDrawable2 != null) {
            rippleDrawable2.setState(this.dBi);
        }
        RippleDrawable rippleDrawable3 = this.dBl;
        if (rippleDrawable3 != null) {
            rippleDrawable3.setCallback(this.dBk);
        }
    }

    @Override // def.bny
    public void u(int i, int i2, int i3, int i4) {
        RippleDrawable rippleDrawable = this.dBl;
        if (rippleDrawable != null) {
            rippleDrawable.setBounds(i, i2, i3, i4);
        }
    }

    @Override // def.bny
    public void setHotspot(float f, float f2) {
        RippleDrawable rippleDrawable = this.dBl;
        if (rippleDrawable != null) {
            rippleDrawable.setHotspot(f, f2);
        }
    }

    @Override // def.bny
    public void draw(@cka Canvas canvas) {
        bzs.j(canvas, "canvas");
        RippleDrawable rippleDrawable = this.dBl;
        if (rippleDrawable != null) {
            rippleDrawable.draw(canvas);
        }
    }

    @Override // def.bny
    public void fT(boolean z) {
        if (z) {
            RippleDrawable rippleDrawable = this.dBl;
            if (rippleDrawable != null) {
                rippleDrawable.setState(this.dBj);
                return;
            }
            return;
        }
        RippleDrawable rippleDrawable2 = this.dBl;
        if (rippleDrawable2 != null) {
            rippleDrawable2.setState(this.dBi);
        }
    }
}
