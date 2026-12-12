/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wg
 * 原始类名 : AudioSampleEntry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;

/* compiled from: AudioSampleEntry.java */
/* loaded from: classes.dex */
public final class AudioSampleEntry extends AbstractSampleEntry {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final String aMD = "samr";
    public static final String aME = "sawb";
    public static final String aNK = "mp4a";
    public static final String aNL = "drms";
    public static final String aNM = "alac";
    public static final String aNN = "owma";
    public static final String aNO = "ac-3";
    public static final String aNP = "ec-3";
    public static final String aNQ = "mlpa";
    public static final String aNR = "dtsl";
    public static final String aNS = "dtsh";
    public static final String aNT = "dtse";
    public static final String aNU = "enca";
    private long aMW;
    private int aNV;
    private int aNW;
    private int aNX;
    private int aNY;
    private long aNZ;
    private long aOa;
    private long aOb;
    private long aOc;
    private int aOd;
    private long aOe;
    private byte[] aOf;
    private int axt;

    public wg(String str) {
        super(str);
    }

    public void setType(String str) {
        this.type = str;
    }

    public int getChannelCount() {
        return this.aNV;
    }

    public int Ea() {
        return this.axt;
    }

    public long Ei() {
        return this.aMW;
    }

    public int Fi() {
        return this.aNW;
    }

    public int Fj() {
        return this.aNX;
    }

    public int Fk() {
        return this.aNY;
    }

    public long Fl() {
        return this.aNZ;
    }

    public long Fm() {
        return this.aOa;
    }

    public long Fn() {
        return this.aOb;
    }

    public long Fo() {
        return this.aOc;
    }

    public byte[] Fp() {
        return this.aOf;
    }

    public int Fq() {
        return this.aOd;
    }

    public long Fr() {
        return this.aOe;
    }

    public void ei(int i) {
        this.aNV = i;
    }

    public void dN(int i) {
        this.axt = i;
    }

    public void aI(long j) {
        this.aMW = j;
    }

    public void ej(int i) {
        this.aNW = i;
    }

    public void ek(int i) {
        this.aNX = i;
    }

    public void el(int i) {
        this.aNY = i;
    }

    public void aJ(long j) {
        this.aNZ = j;
    }

    public void aK(long j) {
        this.aOa = j;
    }

    public void aL(long j) {
        this.aOb = j;
    }

    public void aM(long j) {
        this.aOc = j;
    }

    public void em(int i) {
        this.aOd = i;
    }

    public void aN(long j) {
        this.aOe = j;
    }

    public void B(byte[] bArr) {
        this.aOf = bArr;
    }

    @Override // def.we, def.aam, def.sv
    public void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        ByteBuffer allocate = ByteBuffer.allocate(28);
        aapVar.read(allocate);
        allocate.position(6);
        this.aLm = sm.p(allocate);
        this.aNW = sm.p(allocate);
        this.aOd = sm.p(allocate);
        this.aOe = sm.n(allocate);
        this.aNV = sm.p(allocate);
        this.axt = sm.p(allocate);
        this.aNX = sm.p(allocate);
        this.aNY = sm.p(allocate);
        this.aMW = sm.n(allocate);
        if (!this.type.equals(aNQ)) {
            this.aMW >>>= 16;
        }
        if (this.aNW == 1) {
            ByteBuffer allocate2 = ByteBuffer.allocate(16);
            aapVar.read(allocate2);
            allocate2.rewind();
            this.aNZ = sm.n(allocate2);
            this.aOa = sm.n(allocate2);
            this.aOb = sm.n(allocate2);
            this.aOc = sm.n(allocate2);
        }
        if (this.aNW == 2) {
            ByteBuffer allocate3 = ByteBuffer.allocate(36);
            aapVar.read(allocate3);
            allocate3.rewind();
            this.aNZ = sm.n(allocate3);
            this.aOa = sm.n(allocate3);
            this.aOb = sm.n(allocate3);
            this.aOc = sm.n(allocate3);
            this.aOf = new byte[20];
            allocate3.get(this.aOf);
        }
        if (aNN.equals(this.type)) {
            System.err.println(aNN);
            final long j2 = ((j - 28) - (this.aNW != 1 ? 0 : 16)) - (this.aNW != 2 ? 0 : 36);
            final ByteBuffer allocate4 = ByteBuffer.allocate(agv.bA(j2));
            aapVar.read(allocate4);
            b(new Box() { // from class: def.wg.1
                @Override // def.sv
                public long BW() {
                    return 0L;
                }

                @Override // def.sv
                public String getType() {
                    return "----";
                }

                @Override // def.sv
                public tb BV() {
                    return wg.this;
                }

                @Override // def.sv
                public void a(tb tbVar) {
                    if (!wg.$assertionsDisabled && tbVar != wg.this) {
                        throw new AssertionError("you cannot diswown this special box");
                    }
                }

                @Override // def.sv
                public long getSize() {
                    return j2;
                }

                @Override // def.sv
                public void a(WritableByteChannel writableByteChannel) throws IOException {
                    allocate4.rewind();
                    writableByteChannel.write(allocate4);
                }

                @Override // def.sv
                public void a(aap aapVar2, ByteBuffer byteBuffer2, long j3, si siVar2) throws IOException {
                    throw new RuntimeException("NotImplemented");
                }
            });
            return;
        }
        a(aapVar, ((j - 28) - (this.aNW != 1 ? 0 : 16)) - (this.aNW != 2 ? 0 : 36), siVar);
    }

    @Override // def.we, def.aam, def.sv
    public void a(WritableByteChannel writableByteChannel) throws IOException {
        writableByteChannel.write(JD());
        ByteBuffer allocate = ByteBuffer.allocate((this.aNW == 1 ? 16 : 0) + 28 + (this.aNW == 2 ? 36 : 0));
        allocate.position(6);
        so.d(allocate, this.aLm);
        so.d(allocate, this.aNW);
        so.d(allocate, this.aOd);
        so.b(allocate, this.aOe);
        so.d(allocate, this.aNV);
        so.d(allocate, this.axt);
        so.d(allocate, this.aNX);
        so.d(allocate, this.aNY);
        if (this.type.equals(aNQ)) {
            so.b(allocate, Ei());
        } else {
            so.b(allocate, Ei() << 16);
        }
        if (this.aNW == 1) {
            so.b(allocate, this.aNZ);
            so.b(allocate, this.aOa);
            so.b(allocate, this.aOb);
            so.b(allocate, this.aOc);
        }
        if (this.aNW == 2) {
            so.b(allocate, this.aNZ);
            so.b(allocate, this.aOa);
            so.b(allocate, this.aOb);
            so.b(allocate, this.aOc);
            allocate.put(this.aOf);
        }
        writableByteChannel.write((ByteBuffer) allocate.rewind());
        b(writableByteChannel);
    }

    @Override // def.aam, def.sv
    public long getSize() {
        int i = 16;
        long JE = (this.aNW == 1 ? 16 : 0) + 28 + (this.aNW == 2 ? 36 : 0) + JE();
        if (!this.aNC && 8 + JE < 4294967296L) {
            i = 8;
        }
        return JE + i;
    }

    @Override // def.aao
    public String toString() {
        return "AudioSampleEntry{bytesPerSample=" + this.aOc + ", bytesPerFrame=" + this.aOb + ", bytesPerPacket=" + this.aOa + ", samplesPerPacket=" + this.aNZ + ", packetSize=" + this.aNY + ", compressionId=" + this.aNX + ", soundVersion=" + this.aNW + ", sampleRate=" + this.aMW + ", sampleSize=" + this.axt + ", channelCount=" + this.aNV + ", boxes=" + Ch() + '}';
    }
}
