/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.adz
 * 原始类名 : GenericMediaHeaderTextAtom
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/adz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: GenericMediaHeaderTextAtom.java */
/* loaded from: classes3.dex */
public class GenericMediaHeaderTextAtom extends AbstractBox {
    public static final String TYPE = "text";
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
    private static final /* synthetic */ cfr.b aLD = null;
    private static final /* synthetic */ cfr.b aLE = null;
    private static final /* synthetic */ cfr.b aLF = null;
    private static final /* synthetic */ cfr.b aLG = null;
    private static final /* synthetic */ cfr.b aLH = null;
    private static final /* synthetic */ cfr.b aLf = null;
    private static final /* synthetic */ cfr.b aLg = null;
    int bij;
    int bik;
    int bil;
    int bim;
    int bin;
    int bio;
    int bip;
    int biq;
    int bir;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("GenericMediaHeaderTextAtom.java", adz.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getUnknown_1", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "", "", "", "int"), 60);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setUnknown_1", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "int", "unknown_1", "", "void"), 64);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getUnknown_6", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "", "", "", "int"), 100);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setUnknown_6", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "int", "unknown_6", "", "void"), 104);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "getUnknown_7", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "", "", "", "int"), 108);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "setUnknown_7", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "int", "unknown_7", "", "void"), 112);
        aLE = chfVar.a(cfr.eaL, chfVar.b("1", "getUnknown_8", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "", "", "", "int"), 116);
        aLF = chfVar.a(cfr.eaL, chfVar.b("1", "setUnknown_8", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "int", "unknown_8", "", "void"), 120);
        aLG = chfVar.a(cfr.eaL, chfVar.b("1", "getUnknown_9", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "", "", "", "int"), TinkerReport.KEY_APPLIED_INFO_CORRUPTED);
        aLH = chfVar.a(cfr.eaL, chfVar.b("1", "setUnknown_9", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "int", "unknown_9", "", "void"), 128);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getUnknown_2", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "", "", "", "int"), 68);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setUnknown_2", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "int", "unknown_2", "", "void"), 72);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getUnknown_3", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "", "", "", "int"), 76);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setUnknown_3", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "int", "unknown_3", "", "void"), 80);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getUnknown_4", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "", "", "", "int"), 84);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setUnknown_4", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "int", "unknown_4", "", "void"), 88);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getUnknown_5", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "", "", "", "int"), 92);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setUnknown_5", "com.googlecode.mp4parser.boxes.apple.GenericMediaHeaderTextAtom", "int", "unknown_5", "", "void"), 96);
    }

    @Override // def.aal
    protected long BS() {
        return 36L;
    }

    public adz() {
        super("text");
        this.bij = 65536;
        this.bin = 65536;
        this.bir = 1073741824;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        byteBuffer.putInt(this.bij);
        byteBuffer.putInt(this.bik);
        byteBuffer.putInt(this.bil);
        byteBuffer.putInt(this.bim);
        byteBuffer.putInt(this.bin);
        byteBuffer.putInt(this.bio);
        byteBuffer.putInt(this.bip);
        byteBuffer.putInt(this.biq);
        byteBuffer.putInt(this.bir);
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        this.bij = byteBuffer.getInt();
        this.bik = byteBuffer.getInt();
        this.bil = byteBuffer.getInt();
        this.bim = byteBuffer.getInt();
        this.bin = byteBuffer.getInt();
        this.bio = byteBuffer.getInt();
        this.bip = byteBuffer.getInt();
        this.biq = byteBuffer.getInt();
        this.bir = byteBuffer.getInt();
    }

    public int LG() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bij;
    }

    public void gh(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.bij = i;
    }

    public int LH() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bik;
    }

    public void gi(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.bik = i;
    }

    public int LI() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.bil;
    }

    public void gj(int i) {
        aau.JG().a(chf.a(aKt, this, this, cgs.sL(i)));
        this.bil = i;
    }

    public int LJ() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.bim;
    }

    public void gk(int i) {
        aau.JG().a(chf.a(aKA, this, this, cgs.sL(i)));
        this.bim = i;
    }

    public int LK() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.bin;
    }

    public void gl(int i) {
        aau.JG().a(chf.a(aKH, this, this, cgs.sL(i)));
        this.bin = i;
    }

    public int LL() {
        aau.JG().a(chf.a(aLf, this, this));
        return this.bio;
    }

    public void gm(int i) {
        aau.JG().a(chf.a(aLg, this, this, cgs.sL(i)));
        this.bio = i;
    }

    public int LM() {
        aau.JG().a(chf.a(aLC, this, this));
        return this.bip;
    }

    public void gn(int i) {
        aau.JG().a(chf.a(aLD, this, this, cgs.sL(i)));
        this.bip = i;
    }

    public int LN() {
        aau.JG().a(chf.a(aLE, this, this));
        return this.biq;
    }

    public void go(int i) {
        aau.JG().a(chf.a(aLF, this, this, cgs.sL(i)));
        this.biq = i;
    }

    public int LO() {
        aau.JG().a(chf.a(aLG, this, this));
        return this.bir;
    }

    public void gp(int i) {
        aau.JG().a(chf.a(aLH, this, this, cgs.sL(i)));
        this.bir = i;
    }
}
