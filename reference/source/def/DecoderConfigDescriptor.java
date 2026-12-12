/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aex
 * 原始类名 : DecoderConfigDescriptor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aex.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.logging.Logger;

/* compiled from: DecoderConfigDescriptor.java */
@aez(Nb = {4})
/* loaded from: classes3.dex */
public class DecoderConfigDescriptor extends BaseDescriptor {
    private static Logger bjE = Logger.getLogger(aex.class.getName());
    int bbS;
    long bbT;
    long bbU;
    int bkW;
    int bkX;
    aey bkY;
    aet bkZ;
    List<afg> bla = new ArrayList();
    byte[] blb;
    int streamType;

    @Override // def.aeu
    public void V(ByteBuffer byteBuffer) throws IOException {
        int size;
        this.bkW = sm.r(byteBuffer);
        int r = sm.r(byteBuffer);
        this.streamType = r >>> 2;
        this.bkX = (r >> 1) & 1;
        this.bbS = sm.o(byteBuffer);
        this.bbT = sm.n(byteBuffer);
        this.bbU = sm.n(byteBuffer);
        if (byteBuffer.remaining() > 2) {
            int position = byteBuffer.position();
            aeu f = aff.f(this.bkW, byteBuffer);
            int position2 = byteBuffer.position() - position;
            Logger logger = bjE;
            StringBuilder sb = new StringBuilder();
            sb.append(f);
            sb.append(" - DecoderConfigDescr1 read: ");
            sb.append(position2);
            sb.append(", size: ");
            sb.append(f != null ? Integer.valueOf(f.getSize()) : null);
            logger.finer(sb.toString());
            if (f != null && position2 < (size = f.getSize())) {
                this.blb = new byte[size - position2];
                byteBuffer.get(this.blb);
            }
            if (f instanceof DecoderSpecificInfo) {
                this.bkY = (aey) f;
            }
            if (f instanceof AudioSpecificConfig) {
                this.bkZ = (aet) f;
            }
        }
        while (byteBuffer.remaining() > 2) {
            long position3 = byteBuffer.position();
            aeu f2 = aff.f(this.bkW, byteBuffer);
            long position4 = byteBuffer.position() - position3;
            Logger logger2 = bjE;
            StringBuilder sb2 = new StringBuilder();
            sb2.append(f2);
            sb2.append(" - DecoderConfigDescr2 read: ");
            sb2.append(position4);
            sb2.append(", size: ");
            sb2.append(f2 != null ? Integer.valueOf(f2.getSize()) : null);
            logger2.finer(sb2.toString());
            if (f2 instanceof ProfileLevelIndicationDescriptor) {
                this.bla.add((afg) f2);
            }
        }
    }

    public int ML() {
        return (this.bkZ == null ? 0 : this.bkZ.ML()) + 15;
    }

    public ByteBuffer MM() {
        ByteBuffer allocate = ByteBuffer.allocate(ML());
        so.f(allocate, 4);
        so.f(allocate, ML() - 2);
        so.f(allocate, this.bkW);
        so.f(allocate, (this.streamType << 2) | (this.bkX << 1) | 1);
        so.c(allocate, this.bbS);
        so.b(allocate, this.bbT);
        so.b(allocate, this.bbU);
        if (this.bkZ != null) {
            allocate.put(this.bkZ.MM().array());
        }
        return allocate;
    }

    public aey MV() {
        return this.bkY;
    }

    public aet MW() {
        return this.bkZ;
    }

    public void a(aet aetVar) {
        this.bkZ = aetVar;
    }

    public List<afg> MX() {
        return this.bla;
    }

    public int MY() {
        return this.bkW;
    }

    public void gL(int i) {
        this.bkW = i;
    }

    public int getStreamType() {
        return this.streamType;
    }

    public void setStreamType(int i) {
        this.streamType = i;
    }

    public int MZ() {
        return this.bkX;
    }

    public void gM(int i) {
        this.bkX = i;
    }

    public int Na() {
        return this.bbS;
    }

    public void gN(int i) {
        this.bbS = i;
    }

    public long KX() {
        return this.bbT;
    }

    public void bl(long j) {
        this.bbT = j;
    }

    public long KV() {
        return this.bbU;
    }

    public void bj(long j) {
        this.bbU = j;
    }

    @Override // def.aeu
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("DecoderConfigDescriptor");
        sb.append("{objectTypeIndication=");
        sb.append(this.bkW);
        sb.append(", streamType=");
        sb.append(this.streamType);
        sb.append(", upStream=");
        sb.append(this.bkX);
        sb.append(", bufferSizeDB=");
        sb.append(this.bbS);
        sb.append(", maxBitRate=");
        sb.append(this.bbT);
        sb.append(", avgBitRate=");
        sb.append(this.bbU);
        sb.append(", decoderSpecificInfo=");
        sb.append(this.bkY);
        sb.append(", audioSpecificInfo=");
        sb.append(this.bkZ);
        sb.append(", configDescriptorDeadBytes=");
        sb.append(sk.z(this.blb != null ? this.blb : new byte[0]));
        sb.append(", profileLevelIndicationDescriptors=");
        sb.append(this.bla == null ? "null" : Arrays.asList(this.bla).toString());
        sb.append('}');
        return sb.toString();
    }
}
