/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ri
 * 原始类名 : ViewPropertyTransition
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ri.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import def.Transition;

/* compiled from: ViewPropertyTransition.java */
/* loaded from: classes.dex */
public class ViewPropertyTransition<R> implements Transition<R> {
    private final a aJx;

    /* compiled from: ViewPropertyTransition.java */
    public interface R {
        void Z(View view);
    }

    public ri(a aVar) {
        this.aJx = aVar;
    }

    @Override // def.re
    public boolean a(R r, re.a aVar) {
        if (aVar.getView() == null) {
            return false;
        }
        this.aJx.Z(aVar.getView());
        return false;
    }
}
