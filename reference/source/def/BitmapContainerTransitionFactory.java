/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.qz
 * 原始类名 : BitmapContainerTransitionFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/qz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import com.bumptech.glide.load.DataSource;
import def.Transition;

/* compiled from: BitmapContainerTransitionFactory.java */
/* loaded from: classes.dex */
public abstract class BitmapContainerTransitionFactory<R> implements TransitionFactory<R> {
    private final rf<Drawable> aJm;

    protected abstract Bitmap U(R r);

    public qz(rf<Drawable> rfVar) {
        this.aJm = rfVar;
    }

    @Override // def.rf
    public re<R> a(DataSource dataSource, boolean z) {
        return new R(this.aJm.a(dataSource, z));
    }

    /* compiled from: BitmapContainerTransitionFactory.java */
    private final class R implements Transition<R> {
        private final re<Drawable> aJn;

        a(re<Drawable> reVar) {
            this.aJn = reVar;
        }

        @Override // def.re
        public boolean a(R r, re.a aVar) {
            return this.aJn.a(new BitmapDrawable(aVar.getView().getResources(), qz.this.U(r)), aVar);
        }
    }
}
