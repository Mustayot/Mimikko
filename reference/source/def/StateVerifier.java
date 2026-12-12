/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.sd
 * 原始类名 : StateVerifier
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/sd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;

/* compiled from: StateVerifier.java */
/* loaded from: classes.dex */
public abstract class StateVerifier {
    private static final boolean DEBUG = false;

    public abstract void BN();

    abstract void bp(boolean z);

    @NonNull
    public static sd BM() {
        return new ArchTaskExecutor();
    }

    private sd() {
    }

    /* compiled from: StateVerifier.java */
    private static class ArchTaskExecutor extends StateVerifier {
        private volatile boolean azz;

        b() {
            super();
        }

        @Override // def.sd
        public void BN() {
            if (this.azz) {
                throw new IllegalStateException("Already released");
            }
        }

        @Override // def.sd
        public void bp(boolean z) {
            this.azz = z;
        }
    }

    /* compiled from: StateVerifier.java */
    private static class R extends StateVerifier {
        private volatile RuntimeException aKb;

        a() {
            super();
        }

        @Override // def.sd
        public void BN() {
            if (this.aKb != null) {
                throw new IllegalStateException("Already released", this.aKb);
            }
        }

        @Override // def.sd
        void bp(boolean z) {
            if (z) {
                this.aKb = new RuntimeException("Released");
            } else {
                this.aKb = null;
            }
        }
    }
}
