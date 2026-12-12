/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.adw
 * 原始类名 : BaseMediaInfoAtom
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/adw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: BaseMediaInfoAtom.java */
/* loaded from: classes3.dex */
public class BaseMediaInfoAtom extends AbstractFullBox {
    public static final String TYPE = "gmin";
    private static final /* synthetic */ cfr.b aKA = null;
    private static final /* synthetic */ cfr.b aKB = null;
    private static final /* synthetic */ cfr.b aKH = null;
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    private static final /* synthetic */ cfr.b aLC = null;
    private static final /* synthetic */ cfr.b aLf = null;
    private static final /* synthetic */ cfr.b aLg = null;
    short bid;
    int bie;
    int bif;
    int big;
    short bih;
    short bii;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("BaseMediaInfoAtom.java", adw.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getGraphicsMode", "com.googlecode.mp4parser.boxes.apple.BaseMediaInfoAtom", "", "", "", "short"), 54);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setGraphicsMode", "com.googlecode.mp4parser.boxes.apple.BaseMediaInfoAtom", "short", "graphicsMode", "", "void"), 58);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getReserved", "com.googlecode.mp4parser.boxes.apple.BaseMediaInfoAtom", "", "", "", "short"), 94);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setReserved", "com.googlecode.mp4parser.boxes.apple.BaseMediaInfoAtom", "short", "reserved", "", "void"), 98);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.googlecode.mp4parser.boxes.apple.BaseMediaInfoAtom", "", "", "", "java.lang.String"), 103);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getOpColorR", "com.googlecode.mp4parser.boxes.apple.BaseMediaInfoAtom", "", "", "", "int"), 62);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setOpColorR", "com.googlecode.mp4parser.boxes.apple.BaseMediaInfoAtom", "int", "opColorR", "", "void"), 66);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getOpColorG", "com.googlecode.mp4parser.boxes.apple.BaseMediaInfoAtom", "", "", "", "int"), 70);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setOpColorG", "com.googlecode.mp4parser.boxes.apple.BaseMediaInfoAtom", "int", "opColorG", "", "void"), 74);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getOpColorB", "com.googlecode.mp4parser.boxes.apple.BaseMediaInfoAtom", "", "", "", "int"), 78);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setOpColorB", "com.googlecode.mp4parser.boxes.apple.BaseMediaInfoAtom", "int", "opColorB", "", "void"), 82);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getBalance", "com.googlecode.mp4parser.boxes.apple.BaseMediaInfoAtom", "", "", "", "short"), 86);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setBalance", "com.googlecode.mp4parser.boxes.apple.BaseMediaInfoAtom", "short", "balance", "", "void"), 90);
    }

    @Override // def.aal
    protected long BS() {
        return 16L;
    }

    public adw() {
        super(TYPE);
        this.bid = (short) 64;
        this.bie = 32768;
        this.bif = 32768;
        this.big = 32768;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        byteBuffer.putShort(this.bid);
        so.d(byteBuffer, this.bie);
        so.d(byteBuffer, this.bif);
        so.d(byteBuffer, this.big);
        byteBuffer.putShort(this.bih);
        byteBuffer.putShort(this.bii);
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.bid = byteBuffer.getShort();
        this.bie = sm.p(byteBuffer);
        this.bif = sm.p(byteBuffer);
        this.big = sm.p(byteBuffer);
        this.bih = byteBuffer.getShort();
        this.bii = byteBuffer.getShort();
    }

    public short LA() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bid;
    }

    public void c(short s) {
        aau.JG().a(chf.a(aKp, this, this, cgs.w(s)));
        this.bid = s;
    }

    public int LB() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bie;
    }

    public void ge(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.bie = i;
    }

    public int LC() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.bif;
    }

    public void gf(int i) {
        aau.JG().a(chf.a(aKt, this, this, cgs.sL(i)));
        this.bif = i;
    }

    public int LD() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.big;
    }

    public void gg(int i) {
        aau.JG().a(chf.a(aKA, this, this, cgs.sL(i)));
        this.big = i;
    }

    public short LE() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.bih;
    }

    public void d(short s) {
        aau.JG().a(chf.a(aKH, this, this, cgs.w(s)));
        this.bih = s;
    }

    public short LF() {
        aau.JG().a(chf.a(aLf, this, this));
        return this.bii;
    }

    public void e(short s) {
        aau.JG().a(chf.a(aLg, this, this, cgs.w(s)));
        this.bii = s;
    }

    public String toString() {
        aau.JG().a(chf.a(aLC, this, this));
        return "BaseMediaInfoAtom{graphicsMode=" + ((int) this.bid) + ", opColorR=" + this.bie + ", opColorG=" + this.bif + ", opColorB=" + this.big + ", balance=" + ((int) this.bih) + ", reserved=" + ((int) this.bii) + '}';
    }
}
