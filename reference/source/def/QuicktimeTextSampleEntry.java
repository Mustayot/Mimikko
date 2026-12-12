/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aeb
 * 原始类名 : QuicktimeTextSampleEntry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aeb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.internal.view.SupportMenu;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
import java.util.List;

/* compiled from: QuicktimeTextSampleEntry.java */
/* loaded from: classes3.dex */
public class QuicktimeTextSampleEntry extends AbstractSampleEntry {
    public static final String TYPE = "text";
    int aLm;
    long biA;
    short biB;
    short biC;
    byte biD;
    short biE;
    int biF;
    int biG;
    int biH;
    int biu;
    int biv;
    int biw;
    int bix;
    int biy;
    long biz;
    String ih;

    public aeb() {
        super("text");
        this.biF = SupportMenu.USER_MASK;
        this.biG = SupportMenu.USER_MASK;
        this.biH = SupportMenu.USER_MASK;
        this.ih = "";
    }

    @Override // def.we, def.aam, def.sv
    public void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        ByteBuffer allocate = ByteBuffer.allocate(agv.bA(j));
        aapVar.read(allocate);
        allocate.position(6);
        this.aLm = sm.p(allocate);
        this.biu = allocate.getInt();
        this.biv = allocate.getInt();
        this.biw = sm.p(allocate);
        this.bix = sm.p(allocate);
        this.biy = sm.p(allocate);
        this.biz = sm.t(allocate);
        this.biA = sm.t(allocate);
        this.biB = allocate.getShort();
        this.biC = allocate.getShort();
        this.biD = allocate.get();
        this.biE = allocate.getShort();
        this.biF = sm.p(allocate);
        this.biG = sm.p(allocate);
        this.biH = sm.p(allocate);
        if (allocate.remaining() > 0) {
            byte[] bArr = new byte[sm.r(allocate)];
            allocate.get(bArr);
            this.ih = new String(bArr);
            return;
        }
        this.ih = null;
    }

    @Override // def.aao, def.tb
    public void F(List<sv> list) {
        throw new RuntimeException("QuicktimeTextSampleEntries may not have child boxes");
    }

    @Override // def.aao
    public void b(sv svVar) {
        throw new RuntimeException("QuicktimeTextSampleEntries may not have child boxes");
    }

    @Override // def.we, def.aam, def.sv
    public void a(WritableByteChannel writableByteChannel) throws IOException {
        writableByteChannel.write(JD());
        ByteBuffer allocate = ByteBuffer.allocate((this.ih != null ? this.ih.length() : 0) + 52);
        allocate.position(6);
        so.d(allocate, this.aLm);
        allocate.putInt(this.biu);
        allocate.putInt(this.biv);
        so.d(allocate, this.biw);
        so.d(allocate, this.bix);
        so.d(allocate, this.biy);
        so.a(allocate, this.biz);
        so.a(allocate, this.biA);
        allocate.putShort(this.biB);
        allocate.putShort(this.biC);
        allocate.put(this.biD);
        allocate.putShort(this.biE);
        so.d(allocate, this.biF);
        so.d(allocate, this.biG);
        so.d(allocate, this.biH);
        if (this.ih != null) {
            so.f(allocate, this.ih.length());
            allocate.put(this.ih.getBytes());
        }
        writableByteChannel.write((ByteBuffer) allocate.rewind());
    }

    @Override // def.aam, def.sv
    public long getSize() {
        long JE = JE() + 52 + (this.ih != null ? this.ih.length() : 0);
        return JE + ((this.aNC || 8 + JE >= 4294967296L) ? 16 : 8);
    }

    public int LR() {
        return this.biu;
    }

    public void gs(int i) {
        this.biu = i;
    }

    public int LS() {
        return this.biv;
    }

    public void gt(int i) {
        this.biv = i;
    }

    public int LT() {
        return this.biw;
    }

    public void gu(int i) {
        this.biw = i;
    }

    public int LU() {
        return this.bix;
    }

    public void gv(int i) {
        this.bix = i;
    }

    public int LV() {
        return this.biy;
    }

    public void gw(int i) {
        this.biy = i;
    }

    public long LW() {
        return this.biz;
    }

    public void bn(long j) {
        this.biz = j;
    }

    public long LX() {
        return this.biA;
    }

    public void bo(long j) {
        this.biA = j;
    }

    public short LY() {
        return this.biB;
    }

    public void f(short s) {
        this.biB = s;
    }

    public short LZ() {
        return this.biC;
    }

    public void g(short s) {
        this.biC = s;
    }

    public byte Ma() {
        return this.biD;
    }

    public void i(byte b) {
        this.biD = b;
    }

    public short Mb() {
        return this.biE;
    }

    public void h(short s) {
        this.biE = s;
    }

    public int Mc() {
        return this.biF;
    }

    public void gx(int i) {
        this.biF = i;
    }

    public int Md() {
        return this.biG;
    }

    public void gy(int i) {
        this.biG = i;
    }

    public int Me() {
        return this.biH;
    }

    public void gz(int i) {
        this.biH = i;
    }

    public String Mf() {
        return this.ih;
    }

    public void cI(String str) {
        this.ih = str;
    }
}
