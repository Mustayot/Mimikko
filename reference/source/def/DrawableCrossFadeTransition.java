/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.rc
 * 原始类名 : DrawableCrossFadeTransition
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/rc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.TransitionDrawable;
import def.Transition;

/* compiled from: DrawableCrossFadeTransition.java */
/* loaded from: classes.dex */
public class DrawableCrossFadeTransition implements Transition<Drawable> {
    private final boolean aJp;
    private final int duration;

    public rc(int i, boolean z) {
        this.duration = i;
        this.aJp = z;
    }

    @Override // def.re
    public boolean a(Drawable drawable, re.a aVar) {
        Drawable Bm = aVar.Bm();
        if (Bm == null) {
            Bm = new ColorDrawable(0);
        }
        TransitionDrawable transitionDrawable = new TransitionDrawable(new Drawable[]{Bm, drawable});
        transitionDrawable.setCrossFadeEnabled(this.aJp);
        transitionDrawable.startTransition(this.duration);
        aVar.setDrawable(transitionDrawable);
        return true;
    }
}
