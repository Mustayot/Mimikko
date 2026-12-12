/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aal
 * 原始类名 : AbstractBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aal.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;

/* compiled from: AbstractBox.java */
/* loaded from: classes3.dex */
public abstract class AbstractBox implements Box {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static ahc aKg = ahc.T(aal.class);
    private tb aKR;
    aap aND;
    private byte[] bai;
    private ByteBuffer bal;
    long bam;
    long offset;
    protected String type;
    long ban = -1;
    private ByteBuffer bao = null;
    boolean bak = true;
    boolean baj = true;

    protected abstract void A(ByteBuffer byteBuffer);

    protected abstract void B(ByteBuffer byteBuffer);

    protected abstract long BS();

    private synchronized void Jy() {
        if (!this.bak) {
            try {
                aKg.logDebug("mem mapping " + getType());
                this.bal = this.aND.l(this.bam, this.ban);
                this.bak = true;
            } catch (IOException e) {
                throw new RuntimeException(e);
            }
        }
    }

    @Override // def.sv
    public long BW() {
        return this.offset;
    }

    protected aal(String str) {
        this.type = str;
    }

    protected aal(String str, byte[] bArr) {
        this.type = str;
        this.bai = bArr;
    }

    @Override // def.sv
    @aaw
    public void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        this.bam = aapVar.position();
        this.offset = this.bam - byteBuffer.remaining();
        this.ban = j;
        this.aND = aapVar;
        aapVar.aO(aapVar.position() + j);
        this.bak = false;
        this.baj = false;
    }

    @Override // def.sv
    public void a(WritableByteChannel writableByteChannel) throws IOException {
        if (this.bak) {
            if (this.baj) {
                ByteBuffer allocate = ByteBuffer.allocate(agv.bA(getSize()));
                K(allocate);
                B(allocate);
                if (this.bao != null) {
                    this.bao.rewind();
                    while (this.bao.remaining() > 0) {
                        allocate.put(this.bao);
                    }
                }
                writableByteChannel.write((ByteBuffer) allocate.rewind());
                return;
            }
            ByteBuffer allocate2 = ByteBuffer.allocate((JC() ? 8 : 16) + (vc.TYPE.equals(getType()) ? 16 : 0));
            K(allocate2);
            writableByteChannel.write((ByteBuffer) allocate2.rewind());
            writableByteChannel.write((ByteBuffer) this.bal.position(0));
            return;
        }
        ByteBuffer allocate3 = ByteBuffer.allocate((JC() ? 8 : 16) + (vc.TYPE.equals(getType()) ? 16 : 0));
        K(allocate3);
        writableByteChannel.write((ByteBuffer) allocate3.rewind());
        this.aND.transferTo(this.bam, this.ban, writableByteChannel);
    }

    public final synchronized void Jz() {
        Jy();
        aKg.logDebug("parsing details of " + getType());
        if (this.bal != null) {
            ByteBuffer byteBuffer = this.bal;
            this.baj = true;
            byteBuffer.rewind();
            A(byteBuffer);
            if (byteBuffer.remaining() > 0) {
                this.bao = byteBuffer.slice();
            }
            this.bal = null;
        }
    }

    protected void I(ByteBuffer byteBuffer) {
        this.bao = byteBuffer;
    }

    @Override // def.sv
    public long getSize() {
        long j;
        if (!this.bak) {
            j = this.ban;
        } else if (this.baj) {
            j = BS();
        } else {
            j = this.bal != null ? this.bal.limit() : 0;
        }
        return j + (j >= 4294967288L ? 8 : 0) + 8 + (vc.TYPE.equals(getType()) ? 16 : 0) + (this.bao != null ? this.bao.limit() : 0);
    }

    @Override // def.sv
    @aaw
    public String getType() {
        return this.type;
    }

    @aaw
    public byte[] JA() {
        return this.bai;
    }

    @Override // def.sv
    @aaw
    public tb BV() {
        return this.aKR;
    }

    @Override // def.sv
    @aaw
    public void a(tb tbVar) {
        this.aKR = tbVar;
    }

    public boolean JB() {
        return this.baj;
    }

    private boolean J(ByteBuffer byteBuffer) {
        ByteBuffer allocate = ByteBuffer.allocate(agv.bA(BS() + (this.bao != null ? this.bao.limit() : 0)));
        B(allocate);
        if (this.bao != null) {
            this.bao.rewind();
            while (this.bao.remaining() > 0) {
                allocate.put(this.bao);
            }
        }
        byteBuffer.rewind();
        allocate.rewind();
        if (byteBuffer.remaining() != allocate.remaining()) {
            System.err.print(String.valueOf(getType()) + ": remaining differs " + byteBuffer.remaining() + " vs. " + allocate.remaining());
            aKg.logError(String.valueOf(getType()) + ": remaining differs " + byteBuffer.remaining() + " vs. " + allocate.remaining());
            return false;
        }
        int position = byteBuffer.position();
        int limit = byteBuffer.limit() - 1;
        int limit2 = allocate.limit() - 1;
        while (limit >= position) {
            byte b = byteBuffer.get(limit);
            byte b2 = allocate.get(limit2);
            if (b != b2) {
                aKg.logError(String.format("%s: buffers differ at %d: %2X/%2X", getType(), Integer.valueOf(limit), Byte.valueOf(b), Byte.valueOf(b2)));
                byte[] bArr = new byte[byteBuffer.remaining()];
                byte[] bArr2 = new byte[allocate.remaining()];
                byteBuffer.get(bArr);
                allocate.get(bArr2);
                System.err.println("original      : " + sk.g(bArr, 4));
                System.err.println("reconstructed : " + sk.g(bArr2, 4));
                return false;
            }
            limit--;
            limit2--;
        }
        return true;
    }

    private boolean JC() {
        int i = vc.TYPE.equals(getType()) ? 24 : 8;
        if (!this.bak) {
            return this.ban + ((long) i) < 4294967296L;
        }
        if (this.baj) {
            return (BS() + ((long) (this.bao != null ? this.bao.limit() : 0))) + ((long) i) < 4294967296L;
        }
        return ((long) (this.bal.limit() + i)) < 4294967296L;
    }

    private void K(ByteBuffer byteBuffer) {
        if (JC()) {
            so.b(byteBuffer, getSize());
            byteBuffer.put(sl.bk(getType()));
        } else {
            so.b(byteBuffer, 1L);
            byteBuffer.put(sl.bk(getType()));
            so.a(byteBuffer, getSize());
        }
        if (vc.TYPE.equals(getType())) {
            byteBuffer.put(JA());
        }
    }

    @aaw
    public String getPath() {
        return ahf.c(this);
    }
}
