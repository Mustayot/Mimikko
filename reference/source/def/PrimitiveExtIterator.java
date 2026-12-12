/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.kw
 * 原始类名 : PrimitiveExtIterator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/kw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.PrimitiveIterator;
import java.util.NoSuchElementException;

/* compiled from: PrimitiveExtIterator.java */
/* loaded from: classes3.dex */
public final class PrimitiveExtIterator {
    private kw() {
    }

    /* compiled from: PrimitiveExtIterator.java */
    public static abstract class ArchTaskExecutor extends PrimitiveIterator.b {
        protected int asu;
        protected boolean hasNext;
        protected boolean isInit;

        protected abstract void vw();

        @Override // java.util.Iterator
        public boolean hasNext() {
            if (!this.isInit) {
                vw();
                this.isInit = true;
            }
            return this.hasNext;
        }

        @Override // def.kx.b
        public int nextInt() {
            if (!this.isInit) {
                hasNext();
            }
            if (!this.hasNext) {
                throw new NoSuchElementException();
            }
            int i = this.asu;
            vw();
            return i;
        }
    }

    /* compiled from: PrimitiveExtIterator.java */
    public static abstract class DefaultTaskExecutor extends PrimitiveIterator.c {
        protected long asv;
        protected boolean hasNext;
        protected boolean isInit;

        protected abstract void vw();

        @Override // java.util.Iterator
        public boolean hasNext() {
            if (!this.isInit) {
                vw();
                this.isInit = true;
            }
            return this.hasNext;
        }

        @Override // def.kx.c
        public long nextLong() {
            if (!this.isInit) {
                hasNext();
            }
            if (!this.hasNext) {
                throw new NoSuchElementException();
            }
            long j = this.asv;
            vw();
            return j;
        }
    }

    /* compiled from: PrimitiveExtIterator.java */
    public static abstract class R extends PrimitiveIterator.a {
        protected double ast;
        protected boolean hasNext;
        protected boolean isInit;

        protected abstract void vw();

        @Override // java.util.Iterator
        public boolean hasNext() {
            if (!this.isInit) {
                vw();
                this.isInit = true;
            }
            return this.hasNext;
        }

        @Override // def.kx.a
        public double nextDouble() {
            if (!this.isInit) {
                hasNext();
            }
            if (!this.hasNext) {
                throw new NoSuchElementException();
            }
            double d = this.ast;
            vw();
            return d;
        }
    }
}
