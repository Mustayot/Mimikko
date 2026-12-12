/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wl
 * 原始类名 : VisualSampleEntry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.internal.view.SupportMenu;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;

/* compiled from: VisualSampleEntry.java */
/* loaded from: classes.dex */
public final class VisualSampleEntry extends AbstractSampleEntry implements Container {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final String aMD = "mp4v";
    public static final String aME = "s263";
    public static final String aNK = "avc1";
    public static final String aNL = "avc3";
    public static final String aNM = "drmi";
    public static final String aNN = "hev1";
    public static final String aNU = "encv";
    public static final String aOw = "hvc1";
    private int aOA;
    private long[] aOB;
    private double aOx;
    private double aOy;
    private String aOz;
    private int awx;
    private int height;
    private int width;

    public wl() {
        super(aNK);
        this.aOx = 72.0d;
        this.aOy = 72.0d;
        this.awx = 1;
        this.aOz = "";
        this.aOA = 24;
        this.aOB = new long[3];
    }

    public wl(String str) {
        super(str);
        this.aOx = 72.0d;
        this.aOy = 72.0d;
        this.awx = 1;
        this.aOz = "";
        this.aOA = 24;
        this.aOB = new long[3];
    }

    public void setType(String str) {
        this.type = str;
    }

    public int getWidth() {
        return this.width;
    }

    public void setWidth(int i) {
        this.width = i;
    }

    public int getHeight() {
        return this.height;
    }

    public void setHeight(int i) {
        this.height = i;
    }

    public double FE() {
        return this.aOx;
    }

    public void n(double d) {
        this.aOx = d;
    }

    public double FF() {
        return this.aOy;
    }

    public void o(double d) {
        this.aOy = d;
    }

    public int getFrameCount() {
        return this.awx;
    }

    public void ep(int i) {
        this.awx = i;
    }

    public String FG() {
        return this.aOz;
    }

    public void bC(String str) {
        this.aOz = str;
    }

    public int getDepth() {
        return this.aOA;
    }

    public void eq(int i) {
        this.aOA = i;
    }

    @Override // def.we, def.aam, def.sv
    public void a(final aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        final long position = aapVar.position() + j;
        ByteBuffer allocate = ByteBuffer.allocate(78);
        aapVar.read(allocate);
        allocate.position(6);
        this.aLm = sm.p(allocate);
        sm.p(allocate);
        sm.p(allocate);
        this.aOB[0] = sm.n(allocate);
        this.aOB[1] = sm.n(allocate);
        this.aOB[2] = sm.n(allocate);
        this.width = sm.p(allocate);
        this.height = sm.p(allocate);
        this.aOx = sm.u(allocate);
        this.aOy = sm.u(allocate);
        sm.n(allocate);
        this.awx = sm.p(allocate);
        int r = sm.r(allocate);
        if (r > 31) {
            r = 31;
        }
        byte[] bArr = new byte[r];
        allocate.get(bArr);
        this.aOz = sr.y(bArr);
        if (r < 31) {
            allocate.get(new byte[31 - r]);
        }
        this.aOA = sm.p(allocate);
        sm.p(allocate);
        a(new DataSource() { // from class: def.wl.1
            @Override // def.aap
            public int read(ByteBuffer byteBuffer2) throws IOException {
                if (position == aapVar.position()) {
                    return -1;
                }
                if (byteBuffer2.remaining() > position - aapVar.position()) {
                    ByteBuffer allocate2 = ByteBuffer.allocate(agv.bA(position - aapVar.position()));
                    aapVar.read(allocate2);
                    byteBuffer2.put((ByteBuffer) allocate2.rewind());
                    return allocate2.capacity();
                }
                return aapVar.read(byteBuffer2);
            }

            @Override // def.aap
            public long size() throws IOException {
                return position;
            }

            @Override // def.aap
            public long position() throws IOException {
                return aapVar.position();
            }

            @Override // def.aap
            public void aO(long j2) throws IOException {
                aapVar.aO(j2);
            }

            @Override // def.aap
            public long transferTo(long j2, long j3, WritableByteChannel writableByteChannel) throws IOException {
                return aapVar.transferTo(j2, j3, writableByteChannel);
            }

            @Override // def.aap
            public ByteBuffer l(long j2, long j3) throws IOException {
                return aapVar.l(j2, j3);
            }

            @Override // def.aap, java.io.Closeable, java.lang.AutoCloseable
            public void close() throws IOException {
                aapVar.close();
            }
        }, j - 78, siVar);
    }

    @Override // def.we, def.aam, def.sv
    public void a(WritableByteChannel writableByteChannel) throws IOException {
        writableByteChannel.write(JD());
        ByteBuffer allocate = ByteBuffer.allocate(78);
        allocate.position(6);
        so.d(allocate, this.aLm);
        so.d(allocate, 0);
        so.d(allocate, 0);
        so.b(allocate, this.aOB[0]);
        so.b(allocate, this.aOB[1]);
        so.b(allocate, this.aOB[2]);
        so.d(allocate, getWidth());
        so.d(allocate, getHeight());
        so.a(allocate, FE());
        so.a(allocate, FF());
        so.b(allocate, 0L);
        so.d(allocate, getFrameCount());
        so.f(allocate, sr.bl(FG()));
        allocate.put(sr.bi(FG()));
        int bl = sr.bl(FG());
        while (bl < 31) {
            bl++;
            allocate.put((byte) 0);
        }
        so.d(allocate, getDepth());
        so.d(allocate, SupportMenu.USER_MASK);
        writableByteChannel.write((ByteBuffer) allocate.rewind());
        b(writableByteChannel);
    }

    @Override // def.aam, def.sv
    public long getSize() {
        long JE = JE() + 78;
        return JE + ((this.aNC || 8 + JE >= 4294967296L) ? 16 : 8);
    }
}
