/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.kr
 * 原始类名 : SpinedBuffer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/kr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.PrimitiveIterator;
import java.util.Arrays;
import java.util.Iterator;

/* compiled from: SpinedBuffer.java */
/* loaded from: classes3.dex */
final class SpinedBuffer {
    static final int asf = 4;
    static final int asg = 16;
    private static final int ash = 30;
    static final int asi = 8;

    private kr() {
    }

    /* compiled from: SpinedBuffer.java */
    static abstract class TaskExecutor<E, T_ARR, T_CONS> implements Iterable<E> {
        final int asm;
        int asn;
        int aso;
        long[] asp;
        T_ARR asq;
        T_ARR[] asr;

        protected abstract T_ARR bY(int i);

        protected abstract T_ARR[] bZ(int i);

        @Override // java.lang.Iterable
        public abstract Iterator<E> iterator();

        protected abstract int w(T_ARR t_arr);

        d(int i) {
            if (i < 0) {
                throw new IllegalArgumentException("Illegal Capacity: " + i);
            }
            this.asm = Math.max(4, 32 - Integer.numberOfLeadingZeros(i - 1));
            this.asq = bY(1 << this.asm);
        }

        d() {
            this.asm = 4;
            this.asq = bY(1 << this.asm);
        }

        public boolean isEmpty() {
            return this.aso == 0 && this.asn == 0;
        }

        public long count() {
            return this.aso == 0 ? this.asn : this.asp[this.aso] + this.asn;
        }

        int ce(int i) {
            int i2;
            if (i == 0 || i == 1) {
                i2 = this.asm;
            } else {
                i2 = Math.min((this.asm + i) - 1, 30);
            }
            return 1 << i2;
        }

        long vq() {
            if (this.aso == 0) {
                return w(this.asq);
            }
            return this.asp[this.aso] + w(this.asr[this.aso]);
        }

        private void vr() {
            if (this.asr == null) {
                this.asr = bZ(8);
                this.asp = new long[8];
                this.asr[0] = this.asq;
            }
        }

        final void V(long j) {
            long vq = vq();
            if (j <= vq) {
                return;
            }
            vr();
            int i = this.aso;
            while (true) {
                i++;
                if (j <= vq) {
                    return;
                }
                if (i >= this.asr.length) {
                    int length = this.asr.length * 2;
                    this.asr = (T_ARR[]) Arrays.copyOf(this.asr, length);
                    this.asp = Arrays.copyOf(this.asp, length);
                }
                int ce = ce(i);
                this.asr[i] = bY(ce);
                this.asp[i] = this.asp[i - 1] + w(this.asr[r6]);
                vq += ce;
            }
        }

        void vs() {
            V(vq() + 1);
        }

        int W(long j) {
            if (this.aso == 0) {
                if (j < this.asn) {
                    return 0;
                }
                throw new IndexOutOfBoundsException(Long.toString(j));
            }
            if (j >= count()) {
                throw new IndexOutOfBoundsException(Long.toString(j));
            }
            for (int i = 0; i <= this.aso; i++) {
                if (j < this.asp[i] + w(this.asr[i])) {
                    return i;
                }
            }
            throw new IndexOutOfBoundsException(Long.toString(j));
        }

        void b(T_ARR t_arr, int i) {
            long j = i;
            long count = count() + j;
            if (count > w(t_arr) || count < j) {
                throw new IndexOutOfBoundsException("does not fit");
            }
            if (this.aso == 0) {
                System.arraycopy(this.asq, 0, t_arr, i, this.asn);
                return;
            }
            int i2 = i;
            for (int i3 = 0; i3 < this.aso; i3++) {
                System.arraycopy(this.asr[i3], 0, t_arr, i2, w(this.asr[i3]));
                i2 += w(this.asr[i3]);
            }
            if (this.asn > 0) {
                System.arraycopy(this.asq, 0, t_arr, i2, this.asn);
            }
        }

        public T_ARR vt() {
            long count = count();
            kn.R(count);
            T_ARR bY = bY((int) count);
            b(bY, 0);
            return bY;
        }

        void vu() {
            if (this.asn == w(this.asq)) {
                vr();
                if (this.aso + 1 >= this.asr.length || this.asr[this.aso + 1] == null) {
                    vs();
                }
                this.asn = 0;
                this.aso++;
                this.asq = this.asr[this.aso];
            }
        }

        public void clear() {
            if (this.asr != null) {
                this.asq = this.asr[0];
                this.asr = null;
                this.asp = null;
            }
            this.asn = 0;
            this.aso = 0;
        }
    }

    /* compiled from: SpinedBuffer.java */
    static class ArchTaskExecutor extends TaskExecutor<Integer, int[], iz> implements IntConsumer {
        b() {
        }

        b(int i) {
            super(i);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // def.kr.d
        /* renamed from: ca, reason: merged with bridge method [inline-methods] */
        public int[][] bZ(int i) {
            return new int[i][];
        }

        @Override // def.kr.d
        /* renamed from: cb, reason: merged with bridge method [inline-methods] */
        public int[] bY(int i) {
            return new int[i];
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // def.kr.d
        /* renamed from: f, reason: merged with bridge method [inline-methods] */
        public int w(int[] iArr) {
            return iArr.length;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // def.iz
        public void accept(int i) {
            vu();
            int[] iArr = (int[]) this.asq;
            int i2 = this.asn;
            this.asn = i2 + 1;
            iArr[i2] = i;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public int T(long j) {
            int W = W(j);
            if (this.aso == 0 && W == 0) {
                return ((int[]) this.asq)[(int) j];
            }
            return ((int[][]) this.asr)[W][(int) (j - this.asp[W])];
        }

        @Override // def.kr.d, java.lang.Iterable
        /* renamed from: ur, reason: merged with bridge method [inline-methods] */
        public kx.b iterator() {
            return new PrimitiveIterator.b() { // from class: def.kr.b.1
                long index = 0;

                @Override // def.kx.b
                public int nextInt() {
                    b bVar = b.this;
                    long j = this.index;
                    this.index = 1 + j;
                    return bVar.T(j);
                }

                @Override // java.util.Iterator
                public boolean hasNext() {
                    return this.index < b.this.count();
                }
            };
        }
    }

    /* compiled from: SpinedBuffer.java */
    static class DefaultTaskExecutor extends TaskExecutor<Long, long[], jh> implements LongConsumer {
        c() {
        }

        c(int i) {
            super(i);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // def.kr.d
        /* renamed from: cc, reason: merged with bridge method [inline-methods] */
        public long[][] bZ(int i) {
            return new long[i][];
        }

        @Override // def.kr.d
        /* renamed from: cd, reason: merged with bridge method [inline-methods] */
        public long[] bY(int i) {
            return new long[i];
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // def.kr.d
        /* renamed from: d, reason: merged with bridge method [inline-methods] */
        public int w(long[] jArr) {
            return jArr.length;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // def.jh
        public void accept(long j) {
            vu();
            long[] jArr = (long[]) this.asq;
            int i = this.asn;
            this.asn = i + 1;
            jArr[i] = j;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public long U(long j) {
            int W = W(j);
            if (this.aso == 0 && W == 0) {
                return ((long[]) this.asq)[(int) j];
            }
            return ((long[][]) this.asr)[W][(int) (j - this.asp[W])];
        }

        @Override // def.kr.d, java.lang.Iterable
        /* renamed from: uB, reason: merged with bridge method [inline-methods] */
        public kx.c iterator() {
            return new PrimitiveIterator.c() { // from class: def.kr.c.1
                long index = 0;

                @Override // def.kx.c
                public long nextLong() {
                    c cVar = c.this;
                    long j = this.index;
                    this.index = 1 + j;
                    return cVar.U(j);
                }

                @Override // java.util.Iterator
                public boolean hasNext() {
                    return this.index < c.this.count();
                }
            };
        }
    }

    /* compiled from: SpinedBuffer.java */
    static class R extends TaskExecutor<Double, double[], il> implements DoubleConsumer {
        a() {
        }

        a(int i) {
            super(i);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // def.kr.d
        /* renamed from: bW, reason: merged with bridge method [inline-methods] */
        public double[][] bZ(int i) {
            return new double[i][];
        }

        @Override // def.kr.d
        /* renamed from: bX, reason: merged with bridge method [inline-methods] */
        public double[] bY(int i) {
            return new double[i];
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // def.kr.d
        /* renamed from: c, reason: merged with bridge method [inline-methods] */
        public int w(double[] dArr) {
            return dArr.length;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // def.il
        public void accept(double d) {
            vu();
            double[] dArr = (double[]) this.asq;
            int i = this.asn;
            this.asn = i + 1;
            dArr[i] = d;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public double S(long j) {
            int W = W(j);
            if (this.aso == 0 && W == 0) {
                return ((double[]) this.asq)[(int) j];
            }
            return ((double[][]) this.asr)[W][(int) (j - this.asp[W])];
        }

        @Override // def.kr.d, java.lang.Iterable
        /* renamed from: uc, reason: merged with bridge method [inline-methods] */
        public kx.a iterator() {
            return new PrimitiveIterator.a() { // from class: def.kr.a.1
                long index = 0;

                @Override // def.kx.a
                public double nextDouble() {
                    a aVar = a.this;
                    long j = this.index;
                    this.index = 1 + j;
                    return aVar.S(j);
                }

                @Override // java.util.Iterator
                public boolean hasNext() {
                    return this.index < a.this.count();
                }
            };
        }
    }
}
