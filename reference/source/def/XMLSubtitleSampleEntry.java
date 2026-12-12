/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bnh
 * 原始类名 : XMLSubtitleSampleEntry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bnh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;

/* compiled from: XMLSubtitleSampleEntry.java */
/* loaded from: classes3.dex */
public class XMLSubtitleSampleEntry extends AbstractSampleEntry {
    public static final String TYPE = "stpp";
    private String bjd;
    private String dzB;
    private String dzC;

    public bnh() {
        super(TYPE);
        this.bjd = "";
        this.dzB = "";
        this.dzC = "";
    }

    @Override // def.aam, def.sv
    public long getSize() {
        long JE = JE() + this.bjd.length() + 8 + this.dzB.length() + this.dzC.length() + 3;
        return JE + ((this.aNC || 8 + JE >= 4294967296L) ? 16 : 8);
    }

    @Override // def.we, def.aam, def.sv
    public void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        ByteBuffer allocate = ByteBuffer.allocate(8);
        aapVar.read((ByteBuffer) allocate.rewind());
        allocate.position(6);
        this.aLm = sm.p(allocate);
        long position = aapVar.position();
        ByteBuffer allocate2 = ByteBuffer.allocate(1024);
        aapVar.read((ByteBuffer) allocate2.rewind());
        this.bjd = sm.s((ByteBuffer) allocate2.rewind());
        aapVar.aO(this.bjd.length() + position + 1);
        aapVar.read((ByteBuffer) allocate2.rewind());
        this.dzB = sm.s((ByteBuffer) allocate2.rewind());
        aapVar.aO(this.bjd.length() + position + this.dzB.length() + 2);
        aapVar.read((ByteBuffer) allocate2.rewind());
        this.dzC = sm.s((ByteBuffer) allocate2.rewind());
        aapVar.aO(position + this.bjd.length() + this.dzB.length() + this.dzC.length() + 3);
        a(aapVar, j - ((((byteBuffer.remaining() + this.bjd.length()) + this.dzB.length()) + this.dzC.length()) + 3), siVar);
    }

    @Override // def.we, def.aam, def.sv
    public void a(WritableByteChannel writableByteChannel) throws IOException {
        writableByteChannel.write(JD());
        ByteBuffer allocate = ByteBuffer.allocate(this.bjd.length() + 8 + this.dzB.length() + this.dzC.length() + 3);
        allocate.position(6);
        so.d(allocate, this.aLm);
        so.c(allocate, this.bjd);
        so.c(allocate, this.dzB);
        so.c(allocate, this.dzC);
        writableByteChannel.write((ByteBuffer) allocate.rewind());
        b(writableByteChannel);
    }

    public String getNamespace() {
        return this.bjd;
    }

    public void lW(String str) {
        this.bjd = str;
    }

    public String aEC() {
        return this.dzB;
    }

    public void lX(String str) {
        this.dzB = str;
    }

    public String aED() {
        return this.dzC;
    }

    public void lY(String str) {
        this.dzC = str;
    }
}
