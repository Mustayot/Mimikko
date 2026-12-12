/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.rb
 * 原始类名 : DrawableCrossFadeFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/rb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.drawable.Drawable;
import com.bumptech.glide.load.DataSource;

/* compiled from: DrawableCrossFadeFactory.java */
/* loaded from: classes.dex */
public class DrawableCrossFadeFactory implements TransitionFactory<Drawable> {
    private final boolean aJp;
    private rc aJq;
    private final int duration;

    protected rb(int i, boolean z) {
        this.duration = i;
        this.aJp = z;
    }

    @Override // def.rf
    public re<Drawable> a(DataSource dataSource, boolean z) {
        return dataSource == DataSource.MEMORY_CACHE ? rd.BA() : Bx();
    }

    private re<Drawable> Bx() {
        if (this.aJq == null) {
            this.aJq = new DrawableCrossFadeTransition(this.duration, this.aJp);
        }
        return this.aJq;
    }

    /* compiled from: DrawableCrossFadeFactory.java */
    public static class R {
        private static final int aJr = 300;
        private boolean aJp;
        private final int aJs;

        public a() {
            this(300);
        }

        public a(int i) {
            this.aJs = i;
        }

        public a bo(boolean z) {
            this.aJp = z;
            return this;
        }

        public rb By() {
            return new DrawableCrossFadeFactory(this.aJs, this.aJp);
        }
    }
}
