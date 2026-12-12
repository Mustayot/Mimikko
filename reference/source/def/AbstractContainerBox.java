/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aam
 * 原始类名 : AbstractContainerBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aam.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;

/* compiled from: AbstractContainerBox.java */
/* loaded from: classes3.dex */
public class AbstractContainerBox extends BasicContainer implements Box {
    tb aKR;
    protected boolean aNC;
    private long offset;
    protected String type;

    public aam(String str) {
        this.type = str;
    }

    @Override // def.sv
    public tb BV() {
        return this.aKR;
    }

    @Override // def.sv
    public long BW() {
        return this.offset;
    }

    @Override // def.sv
    public void a(tb tbVar) {
        this.aKR = tbVar;
    }

    @Override // def.sv
    public long getSize() {
        long JE = JE();
        return JE + ((this.aNC || 8 + JE >= 4294967296L) ? 16 : 8);
    }

    @Override // def.sv
    public String getType() {
        return this.type;
    }

    protected ByteBuffer JD() {
        ByteBuffer wrap;
        if (this.aNC || getSize() >= 4294967296L) {
            byte[] bArr = new byte[16];
            bArr[3] = 1;
            bArr[4] = this.type.getBytes()[0];
            bArr[5] = this.type.getBytes()[1];
            bArr[6] = this.type.getBytes()[2];
            bArr[7] = this.type.getBytes()[3];
            wrap = ByteBuffer.wrap(bArr);
            wrap.position(8);
            so.a(wrap, getSize());
        } else {
            wrap = ByteBuffer.wrap(new byte[]{0, 0, 0, 0, this.type.getBytes()[0], this.type.getBytes()[1], this.type.getBytes()[2], this.type.getBytes()[3]});
            so.b(wrap, getSize());
        }
        wrap.rewind();
        return wrap;
    }

    @Override // def.sv
    public void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        this.offset = aapVar.position() - byteBuffer.remaining();
        this.aNC = byteBuffer.remaining() == 16;
        a(aapVar, j, siVar);
    }

    @Override // def.sv
    public void a(WritableByteChannel writableByteChannel) throws IOException {
        writableByteChannel.write(JD());
        b(writableByteChannel);
    }

    @Override // def.aao
    public void a(aap aapVar, long j, si siVar) throws IOException {
        this.aND = aapVar;
        this.bas = aapVar.position();
        this.bat = this.bas - ((this.aNC || 8 + j >= 4294967296L) ? 16 : 8);
        aapVar.aO(aapVar.position() + j);
        this.bau = aapVar.position();
        this.baq = siVar;
    }
}
