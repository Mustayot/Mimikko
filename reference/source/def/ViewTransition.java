/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.rj
 * 原始类名 : ViewTransition
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/rj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.view.View;
import android.view.animation.Animation;
import def.Transition;

/* compiled from: ViewTransition.java */
/* loaded from: classes.dex */
public class ViewTransition<R> implements Transition<R> {
    private final a aJv;

    /* compiled from: ViewTransition.java */
    interface R {
        Animation bk(Context context);
    }

    rj(a aVar) {
        this.aJv = aVar;
    }

    @Override // def.re
    public boolean a(R r, re.a aVar) {
        View view = aVar.getView();
        if (view == null) {
            return false;
        }
        view.clearAnimation();
        view.startAnimation(this.aJv.bk(view.getContext()));
        return false;
    }
}
