/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wk
 * 原始类名 : TextSampleEntry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.media.session.PlaybackStateCompat;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
import java.util.Arrays;

/* compiled from: TextSampleEntry.java */
/* loaded from: classes.dex */
public class TextSampleEntry extends AbstractSampleEntry {
    public static final String aMD = "tx3g";
    public static final String aNU = "enct";
    private long aOk;
    private int aOl;
    private int aOm;
    private int[] aOn;
    private a aOo;
    private b aOp;

    @Override // def.aao
    public String toString() {
        return "TextSampleEntry";
    }

    public wk() {
        super(aMD);
        this.aOn = new int[4];
        this.aOo = new R();
        this.aOp = new ArchTaskExecutor();
    }

    public wk(String str) {
        super(str);
        this.aOn = new int[4];
        this.aOo = new R();
        this.aOp = new ArchTaskExecutor();
    }

    public void setType(String str) {
        this.type = str;
    }

    @Override // def.we, def.aam, def.sv
    public void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        ByteBuffer allocate = ByteBuffer.allocate(38);
        aapVar.read(allocate);
        allocate.position(6);
        this.aLm = sm.p(allocate);
        this.aOk = sm.n(allocate);
        this.aOl = sm.r(allocate);
        this.aOm = sm.r(allocate);
        this.aOn = new int[4];
        this.aOn[0] = sm.r(allocate);
        this.aOn[1] = sm.r(allocate);
        this.aOn[2] = sm.r(allocate);
        this.aOn[3] = sm.r(allocate);
        this.aOo = new R();
        this.aOo.H(allocate);
        this.aOp = new ArchTaskExecutor();
        this.aOp.H(allocate);
        a(aapVar, j - 38, siVar);
    }

    @Override // def.we, def.aam, def.sv
    public void a(WritableByteChannel writableByteChannel) throws IOException {
        writableByteChannel.write(JD());
        ByteBuffer allocate = ByteBuffer.allocate(38);
        allocate.position(6);
        so.d(allocate, this.aLm);
        so.b(allocate, this.aOk);
        so.f(allocate, this.aOl);
        so.f(allocate, this.aOm);
        so.f(allocate, this.aOn[0]);
        so.f(allocate, this.aOn[1]);
        so.f(allocate, this.aOn[2]);
        so.f(allocate, this.aOn[3]);
        this.aOo.B(allocate);
        this.aOp.B(allocate);
        writableByteChannel.write((ByteBuffer) allocate.rewind());
        b(writableByteChannel);
    }

    public a Ft() {
        return this.aOo;
    }

    public void a(a aVar) {
        this.aOo = aVar;
    }

    public b Fu() {
        return this.aOp;
    }

    public void a(b bVar) {
        this.aOp = bVar;
    }

    public boolean Fv() {
        return (this.aOk & 32) == 32;
    }

    public void bB(boolean z) {
        if (z) {
            this.aOk |= 32;
        } else {
            this.aOk &= -33;
        }
    }

    public boolean Fw() {
        return (this.aOk & 64) == 64;
    }

    public void bC(boolean z) {
        if (z) {
            this.aOk |= 64;
        } else {
            this.aOk &= -65;
        }
    }

    public boolean Fx() {
        return (this.aOk & 384) == 384;
    }

    public void bD(boolean z) {
        if (z) {
            this.aOk |= 384;
        } else {
            this.aOk &= -385;
        }
    }

    public boolean Fy() {
        return (this.aOk & 2048) == 2048;
    }

    public void bE(boolean z) {
        if (z) {
            this.aOk |= 2048;
        } else {
            this.aOk &= -2049;
        }
    }

    public boolean Fz() {
        return (this.aOk & PlaybackStateCompat.ACTION_PREPARE_FROM_URI) == PlaybackStateCompat.ACTION_PREPARE_FROM_URI;
    }

    public void bF(boolean z) {
        if (z) {
            this.aOk |= PlaybackStateCompat.ACTION_PREPARE_FROM_URI;
        } else {
            this.aOk &= -131073;
        }
    }

    public boolean FA() {
        return (this.aOk & PlaybackStateCompat.ACTION_SET_REPEAT_MODE) == PlaybackStateCompat.ACTION_SET_REPEAT_MODE;
    }

    public void bG(boolean z) {
        if (z) {
            this.aOk |= PlaybackStateCompat.ACTION_SET_REPEAT_MODE;
        } else {
            this.aOk &= -262145;
        }
    }

    public int FB() {
        return this.aOl;
    }

    public void en(int i) {
        this.aOl = i;
    }

    public int FC() {
        return this.aOm;
    }

    public void eo(int i) {
        this.aOm = i;
    }

    public int[] FD() {
        return this.aOn;
    }

    public void j(int[] iArr) {
        this.aOn = iArr;
    }

    /* compiled from: TextSampleEntry.java */
    public static class R {
        int bottom;
        int left;
        int right;
        int top;

        public int getSize() {
            return 8;
        }

        public a() {
        }

        public a(int i, int i2, int i3, int i4) {
            this.top = i;
            this.left = i2;
            this.bottom = i3;
            this.right = i4;
        }

        public void H(ByteBuffer byteBuffer) {
            this.top = sm.p(byteBuffer);
            this.left = sm.p(byteBuffer);
            this.bottom = sm.p(byteBuffer);
            this.right = sm.p(byteBuffer);
        }

        public void B(ByteBuffer byteBuffer) {
            so.d(byteBuffer, this.top);
            so.d(byteBuffer, this.left);
            so.d(byteBuffer, this.bottom);
            so.d(byteBuffer, this.right);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            return this.bottom == aVar.bottom && this.left == aVar.left && this.right == aVar.right && this.top == aVar.top;
        }

        public int hashCode() {
            return (((((this.top * 31) + this.left) * 31) + this.bottom) * 31) + this.right;
        }
    }

    /* compiled from: TextSampleEntry.java */
    public static class ArchTaskExecutor {
        int aOq;
        int aOr;
        int aOs;
        int aOt;
        int aOu;
        int[] aOv;

        public int getSize() {
            return 12;
        }

        public b() {
            this.aOv = new int[]{255, 255, 255, 255};
        }

        public b(int i, int i2, int i3, int i4, int i5, int[] iArr) {
            this.aOv = new int[]{255, 255, 255, 255};
            this.aOq = i;
            this.aOr = i2;
            this.aOs = i3;
            this.aOt = i4;
            this.aOu = i5;
            this.aOv = iArr;
        }

        public void H(ByteBuffer byteBuffer) {
            this.aOq = sm.p(byteBuffer);
            this.aOr = sm.p(byteBuffer);
            this.aOs = sm.p(byteBuffer);
            this.aOt = sm.r(byteBuffer);
            this.aOu = sm.r(byteBuffer);
            this.aOv = new int[4];
            this.aOv[0] = sm.r(byteBuffer);
            this.aOv[1] = sm.r(byteBuffer);
            this.aOv[2] = sm.r(byteBuffer);
            this.aOv[3] = sm.r(byteBuffer);
        }

        public void B(ByteBuffer byteBuffer) {
            so.d(byteBuffer, this.aOq);
            so.d(byteBuffer, this.aOr);
            so.d(byteBuffer, this.aOs);
            so.f(byteBuffer, this.aOt);
            so.f(byteBuffer, this.aOu);
            so.f(byteBuffer, this.aOv[0]);
            so.f(byteBuffer, this.aOv[1]);
            so.f(byteBuffer, this.aOv[2]);
            so.f(byteBuffer, this.aOv[3]);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            b bVar = (b) obj;
            return this.aOr == bVar.aOr && this.aOt == bVar.aOt && this.aOs == bVar.aOs && this.aOu == bVar.aOu && this.aOq == bVar.aOq && Arrays.equals(this.aOv, bVar.aOv);
        }

        public int hashCode() {
            return (((((((((this.aOq * 31) + this.aOr) * 31) + this.aOs) * 31) + this.aOt) * 31) + this.aOu) * 31) + (this.aOv != null ? Arrays.hashCode(this.aOv) : 0);
        }
    }

    @Override // def.aam, def.sv
    public long getSize() {
        long JE = JE() + 38;
        return JE + ((this.aNC || JE >= 4294967296L) ? 16 : 8);
    }
}
