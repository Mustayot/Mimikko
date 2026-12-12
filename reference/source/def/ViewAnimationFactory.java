/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.rg
 * 原始类名 : ViewAnimationFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/rg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import com.bumptech.glide.load.DataSource;
import def.ViewTransition;

/* compiled from: ViewAnimationFactory.java */
/* loaded from: classes.dex */
public class ViewAnimationFactory<R> implements TransitionFactory<R> {
    private re<R> aJn;
    private final rj.a aJv;

    public rg(Animation animation) {
        this(new R(animation));
    }

    public rg(int i) {
        this(new ArchTaskExecutor(i));
    }

    rg(rj.a aVar) {
        this.aJv = aVar;
    }

    @Override // def.rf
    public re<R> a(DataSource dataSource, boolean z) {
        if (dataSource == DataSource.MEMORY_CACHE || !z) {
            return rd.BA();
        }
        if (this.aJn == null) {
            this.aJn = new ViewTransition(this.aJv);
        }
        return this.aJn;
    }

    /* compiled from: ViewAnimationFactory.java */
    private static class R implements ViewTransition.a {
        private final Animation animation;

        a(Animation animation) {
            this.animation = animation;
        }

        @Override // def.rj.a
        public Animation bk(Context context) {
            return this.animation;
        }
    }

    /* compiled from: ViewAnimationFactory.java */
    private static class ArchTaskExecutor implements ViewTransition.a {
        private final int aJw;

        b(int i) {
            this.aJw = i;
        }

        @Override // def.rj.a
        public Animation bk(Context context) {
            return AnimationUtils.loadAnimation(context, this.aJw);
        }
    }
}
