/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.acc
 * 原始类名 : AbstractSampleEncryptionBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/acc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.CencSampleAuxiliaryDataFormat;
import def.JoinPoint;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* compiled from: AbstractSampleEncryptionBox.java */
/* loaded from: classes3.dex */
public abstract class AbstractSampleEncryptionBox extends AbstractFullBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    List<bni> aDZ;
    protected int bho;
    protected int bhp;
    protected byte[] bhq;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AbstractSampleEncryptionBox.java", acc.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getOffsetToFirstIV", "com.googlecode.mp4parser.boxes.AbstractSampleEncryptionBox", "", "", "", "int"), 29);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.googlecode.mp4parser.boxes.AbstractSampleEncryptionBox", "", "", "", "java.util.List"), 89);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "setEntries", "com.googlecode.mp4parser.boxes.AbstractSampleEncryptionBox", "java.util.List", "entries", "", "void"), 93);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "equals", "com.googlecode.mp4parser.boxes.AbstractSampleEncryptionBox", "java.lang.Object", "o", "", "boolean"), 162);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "hashCode", "com.googlecode.mp4parser.boxes.AbstractSampleEncryptionBox", "", "", "", "int"), 189);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getEntrySizes", "com.googlecode.mp4parser.boxes.AbstractSampleEncryptionBox", "", "", "", "java.util.List"), 197);
    }

    protected acc(String str) {
        super(str);
        this.bho = -1;
        this.bhp = -1;
        this.bhq = new byte[]{-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1};
        this.aDZ = Collections.emptyList();
    }

    public int KO() {
        aau.JG().a(chf.a(aKo, this, this));
        return (getSize() > 4294967296L ? 16 : 8) + (KQ() ? this.bhq.length + 4 : 0) + 4;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        if ((getFlags() & 1) > 0) {
            this.bho = sm.o(byteBuffer);
            this.bhp = sm.r(byteBuffer);
            this.bhq = new byte[16];
            byteBuffer.get(this.bhq);
        }
        long n = sm.n(byteBuffer);
        ByteBuffer duplicate = byteBuffer.duplicate();
        ByteBuffer duplicate2 = byteBuffer.duplicate();
        this.aDZ = a(duplicate, n, 8);
        if (this.aDZ == null) {
            this.aDZ = a(duplicate2, n, 16);
            byteBuffer.position((byteBuffer.position() + byteBuffer.remaining()) - duplicate2.remaining());
        } else {
            byteBuffer.position((byteBuffer.position() + byteBuffer.remaining()) - duplicate.remaining());
        }
        if (this.aDZ == null) {
            throw new RuntimeException("Cannot parse SampleEncryptionBox");
        }
    }

    private List<bni> a(ByteBuffer byteBuffer, long j, int i) {
        ArrayList arrayList = new ArrayList();
        while (true) {
            long j2 = j - 1;
            if (j <= 0) {
                return arrayList;
            }
            try {
                bni bniVar = new CencSampleAuxiliaryDataFormat();
                bniVar.iv = new byte[i];
                byteBuffer.get(bniVar.iv);
                if ((getFlags() & 2) > 0) {
                    bniVar.dzD = new CencSampleAuxiliaryDataFormat.j[sm.p(byteBuffer)];
                    for (int i2 = 0; i2 < bniVar.dzD.length; i2++) {
                        bniVar.dzD[i2] = bniVar.o(sm.p(byteBuffer), sm.n(byteBuffer));
                    }
                }
                arrayList.add(bniVar);
                j = j2;
            } catch (BufferUnderflowException unused) {
                return null;
            }
        }
    }

    public List<bni> Cg() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aDZ;
    }

    public void D(List<bni> list) {
        aau.JG().a(chf.a(aKq, this, this, list));
        this.aDZ = list;
    }

    @aaw
    public boolean KP() {
        return (getFlags() & 2) > 0;
    }

    @aaw
    public void bR(boolean z) {
        if (z) {
            setFlags(getFlags() | 2);
        } else {
            setFlags(getFlags() & 16777213);
        }
    }

    @aaw
    protected boolean KQ() {
        return (getFlags() & 1) > 0;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        if (KQ()) {
            so.c(byteBuffer, this.bho);
            so.f(byteBuffer, this.bhp);
            byteBuffer.put(this.bhq);
        }
        so.b(byteBuffer, this.aDZ.size());
        for (bni bniVar : this.aDZ) {
            if (bniVar.getSize() > 0) {
                if (bniVar.iv.length != 8 && bniVar.iv.length != 16) {
                    throw new RuntimeException("IV must be either 8 or 16 bytes");
                }
                byteBuffer.put(bniVar.iv);
                if (KP()) {
                    so.d(byteBuffer, bniVar.dzD.length);
                    for (bni.j jVar : bniVar.dzD) {
                        so.d(byteBuffer, jVar.aEE());
                        so.b(byteBuffer, jVar.aEF());
                    }
                }
            }
        }
    }

    @Override // def.aal
    protected long BS() {
        long length = (KQ() ? 8 + this.bhq.length : 4L) + 4;
        while (this.aDZ.iterator().hasNext()) {
            length += r0.next().getSize();
        }
        return length;
    }

    @Override // def.aal, def.sv
    public void a(WritableByteChannel writableByteChannel) throws IOException {
        super.a(writableByteChannel);
    }

    public boolean equals(Object obj) {
        aau.JG().a(chf.a(aKr, this, this, obj));
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        acc accVar = (acc) obj;
        if (this.bho != accVar.bho || this.bhp != accVar.bhp) {
            return false;
        }
        if (this.aDZ == null ? accVar.aDZ == null : this.aDZ.equals(accVar.aDZ)) {
            return Arrays.equals(this.bhq, accVar.bhq);
        }
        return false;
    }

    public int hashCode() {
        aau.JG().a(chf.a(aKs, this, this));
        return (((((this.bho * 31) + this.bhp) * 31) + (this.bhq != null ? Arrays.hashCode(this.bhq) : 0)) * 31) + (this.aDZ != null ? this.aDZ.hashCode() : 0);
    }

    public List<Short> KR() {
        aau.JG().a(chf.a(aKt, this, this));
        ArrayList arrayList = new ArrayList(this.aDZ.size());
        for (bni bniVar : this.aDZ) {
            short length = (short) bniVar.iv.length;
            if (KP()) {
                length = (short) (((short) (length + 2)) + (bniVar.dzD.length * 6));
            }
            arrayList.add(Short.valueOf(length));
        }
        return arrayList;
    }
}
