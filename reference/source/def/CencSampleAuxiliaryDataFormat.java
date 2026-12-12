/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bni
 * 原始类名 : CencSampleAuxiliaryDataFormat
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bni.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.math.BigInteger;
import java.util.Arrays;

/* compiled from: CencSampleAuxiliaryDataFormat.java */
/* loaded from: classes3.dex */
public class CencSampleAuxiliaryDataFormat {
    public byte[] iv = new byte[0];
    public j[] dzD = null;

    /* compiled from: CencSampleAuxiliaryDataFormat.java */
    public interface R {
        int aEE();

        long aEF();
    }

    public int getSize() {
        int length = this.iv.length;
        return (this.dzD == null || this.dzD.length <= 0) ? length : length + 2 + (this.dzD.length * 6);
    }

    public j o(int i2, long j2) {
        if (i2 <= 127) {
            if (j2 <= 127) {
                return new ArchTaskExecutor(i2, j2);
            }
            if (j2 <= 32767) {
                return new FastSafeIterableMap(i2, j2);
            }
            if (j2 <= 2147483647L) {
                return new DefaultTaskExecutor(i2, j2);
            }
            return new TaskExecutor(i2, j2);
        }
        if (i2 <= 32767) {
            if (j2 <= 127) {
                return new k(i2, j2);
            }
            if (j2 <= 32767) {
                return new ContentGroup(i2, j2);
            }
            if (j2 <= 2147483647L) {
                return new BaseStrokeContent(i2, j2);
            }
            return new Content(i2, j2);
        }
        if (j2 <= 127) {
            return new SafeIterableMap(i2, j2);
        }
        if (j2 <= 32767) {
            return new R(i2, j2);
        }
        if (j2 <= 2147483647L) {
            return new Function(i2, j2);
        }
        return new R(i2, j2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        bni bniVar = (bni) obj;
        if (new BigInteger(this.iv).equals(new BigInteger(bniVar.iv))) {
            return this.dzD == null ? bniVar.dzD == null : Arrays.equals(this.dzD, bniVar.dzD);
        }
        return false;
    }

    public int hashCode() {
        return ((this.iv != null ? Arrays.hashCode(this.iv) : 0) * 31) + (this.dzD != null ? Arrays.hashCode(this.dzD) : 0);
    }

    public String toString() {
        return "Entry{iv=" + sk.z(this.iv) + ", pairs=" + Arrays.toString(this.dzD) + '}';
    }

    /* compiled from: CencSampleAuxiliaryDataFormat.java */
    private class ArchTaskExecutor extends R {
        private byte dzF;
        private byte dzG;

        public b(int i, long j) {
            super(bni.this, null);
            this.dzF = (byte) i;
            this.dzG = (byte) j;
        }

        @Override // def.bni.j
        public int aEE() {
            return this.dzF;
        }

        @Override // def.bni.j
        public long aEF() {
            return this.dzG;
        }
    }

    /* compiled from: CencSampleAuxiliaryDataFormat.java */
    private class FastSafeIterableMap extends R {
        private byte dzF;
        private short dzJ;

        public e(int i, long j) {
            super(bni.this, null);
            this.dzF = (byte) i;
            this.dzJ = (short) j;
        }

        @Override // def.bni.j
        public int aEE() {
            return this.dzF;
        }

        @Override // def.bni.j
        public long aEF() {
            return this.dzJ;
        }
    }

    /* compiled from: CencSampleAuxiliaryDataFormat.java */
    private class DefaultTaskExecutor extends R {
        private byte dzF;
        private int dzH;

        public c(int i, long j) {
            super(bni.this, null);
            this.dzF = (byte) i;
            this.dzH = (int) j;
        }

        @Override // def.bni.j
        public int aEE() {
            return this.dzF;
        }

        @Override // def.bni.j
        public long aEF() {
            return this.dzH;
        }
    }

    /* compiled from: CencSampleAuxiliaryDataFormat.java */
    private class TaskExecutor extends R {
        private byte dzF;
        private long dzI;

        public d(int i, long j) {
            super(bni.this, null);
            this.dzF = (byte) i;
            this.dzI = j;
        }

        @Override // def.bni.j
        public int aEE() {
            return this.dzF;
        }

        @Override // def.bni.j
        public long aEF() {
            return this.dzI;
        }
    }

    /* compiled from: CencSampleAuxiliaryDataFormat.java */
    private class k extends R {
        private byte dzG;
        private short dzL;

        public k(int i, long j) {
            super(bni.this, null);
            this.dzL = (short) i;
            this.dzG = (byte) j;
        }

        @Override // def.bni.j
        public int aEE() {
            return this.dzL;
        }

        @Override // def.bni.j
        public long aEF() {
            return this.dzG;
        }
    }

    /* compiled from: CencSampleAuxiliaryDataFormat.java */
    private class ContentGroup extends R {
        private short dzJ;
        private short dzL;

        public n(int i, long j) {
            super(bni.this, null);
            this.dzL = (short) i;
            this.dzJ = (short) j;
        }

        @Override // def.bni.j
        public int aEE() {
            return this.dzL;
        }

        @Override // def.bni.j
        public long aEF() {
            return this.dzJ;
        }
    }

    /* compiled from: CencSampleAuxiliaryDataFormat.java */
    private class BaseStrokeContent extends R {
        private int dzH;
        private short dzL;

        public l(int i, long j) {
            super(bni.this, null);
            this.dzL = (short) i;
            this.dzH = (int) j;
        }

        @Override // def.bni.j
        public int aEE() {
            return this.dzL;
        }

        @Override // def.bni.j
        public long aEF() {
            return this.dzH;
        }
    }

    /* compiled from: CencSampleAuxiliaryDataFormat.java */
    private class Content extends R {
        private long dzI;
        private short dzL;

        public m(int i, long j) {
            super(bni.this, null);
            this.dzL = (short) i;
            this.dzI = j;
        }

        @Override // def.bni.j
        public int aEE() {
            return this.dzL;
        }

        @Override // def.bni.j
        public long aEF() {
            return this.dzI;
        }
    }

    /* compiled from: CencSampleAuxiliaryDataFormat.java */
    private class SafeIterableMap extends R {
        private byte dzG;
        private int dzK;

        public f(int i, long j) {
            super(bni.this, null);
            this.dzK = i;
            this.dzG = (byte) j;
        }

        @Override // def.bni.j
        public int aEE() {
            return this.dzK;
        }

        @Override // def.bni.j
        public long aEF() {
            return this.dzG;
        }
    }

    /* compiled from: CencSampleAuxiliaryDataFormat.java */
    private class R extends R {
        private short dzJ;
        private int dzK;

        public i(int i, long j) {
            super(bni.this, null);
            this.dzK = i;
            this.dzJ = (short) j;
        }

        @Override // def.bni.j
        public int aEE() {
            return this.dzK;
        }

        @Override // def.bni.j
        public long aEF() {
            return this.dzJ;
        }
    }

    /* compiled from: CencSampleAuxiliaryDataFormat.java */
    private class Function extends R {
        private int dzH;
        private int dzK;

        public g(int i, long j) {
            super(bni.this, null);
            this.dzK = i;
            this.dzH = (int) j;
        }

        @Override // def.bni.j
        public int aEE() {
            return this.dzK;
        }

        @Override // def.bni.j
        public long aEF() {
            return this.dzH;
        }
    }

    /* compiled from: CencSampleAuxiliaryDataFormat.java */
    private class R extends R {
        private long dzI;
        private int dzK;

        public h(int i, long j) {
            super(bni.this, null);
            this.dzK = i;
            this.dzI = j;
        }

        @Override // def.bni.j
        public int aEE() {
            return this.dzK;
        }

        @Override // def.bni.j
        public long aEF() {
            return this.dzI;
        }
    }

    /* compiled from: CencSampleAuxiliaryDataFormat.java */
    private abstract class R implements R {
        private a() {
        }

        /* synthetic */ a(bni bniVar, a aVar) {
            this();
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            j jVar = (j) obj;
            return aEE() == jVar.aEE() && aEF() == jVar.aEF();
        }

        public String toString() {
            return "P(" + aEE() + "|" + aEF() + ")";
        }
    }
}
