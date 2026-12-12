/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afs
 * 原始类名 : PiffSampleEncryptionBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;

/* compiled from: PiffSampleEncryptionBox.java */
/* loaded from: classes3.dex */
public class PiffSampleEncryptionBox extends AbstractSampleEncryptionBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("PiffSampleEncryptionBox.java", afs.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getAlgorithmId", "com.googlecode.mp4parser.boxes.piff.PiffSampleEncryptionBox", "", "", "", "int"), 46);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setAlgorithmId", "com.googlecode.mp4parser.boxes.piff.PiffSampleEncryptionBox", "int", "algorithmId", "", "void"), 50);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getIvSize", "com.googlecode.mp4parser.boxes.piff.PiffSampleEncryptionBox", "", "", "", "int"), 54);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setIvSize", "com.googlecode.mp4parser.boxes.piff.PiffSampleEncryptionBox", "int", "ivSize", "", "void"), 58);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getKid", "com.googlecode.mp4parser.boxes.piff.PiffSampleEncryptionBox", "", "", "", "[B"), 62);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setKid", "com.googlecode.mp4parser.boxes.piff.PiffSampleEncryptionBox", "[B", "kid", "", "void"), 66);
    }

    public afs() {
        super(vc.TYPE);
    }

    @Override // def.aal
    public byte[] JA() {
        return new byte[]{-94, 57, 79, 82, 90, -101, 79, 20, -94, 68, 108, 66, 124, 100, -115, -12};
    }

    public int NM() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bho;
    }

    public void he(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.bho = i;
    }

    public int NN() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bhp;
    }

    public void gY(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.bhp = i;
    }

    public byte[] NO() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.bhq;
    }

    public void M(byte[] bArr) {
        aau.JG().a(chf.a(aKt, this, this, bArr));
        this.bhq = bArr;
    }

    @Override // def.acc
    @aaw
    public boolean KQ() {
        return (getFlags() & 1) > 0;
    }

    @aaw
    public void bV(boolean z) {
        if (z) {
            setFlags(getFlags() | 1);
        } else {
            setFlags(getFlags() & 16777214);
        }
    }
}
