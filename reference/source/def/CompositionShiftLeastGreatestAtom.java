/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.sz
 * 原始类名 : CompositionShiftLeastGreatestAtom
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/sz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: CompositionShiftLeastGreatestAtom.java */
/* loaded from: classes.dex */
public class CompositionShiftLeastGreatestAtom extends AbstractFullBox {
    public static final String TYPE = "cslg";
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
    int aKC;
    int aKD;
    int aKE;
    int aKF;
    int aKG;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("CompositionShiftLeastGreatestAtom.java", sz.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getCompositionOffsetToDisplayOffsetShift", "com.coremedia.iso.boxes.CompositionShiftLeastGreatestAtom", "", "", "", "int"), 66);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setCompositionOffsetToDisplayOffsetShift", "com.coremedia.iso.boxes.CompositionShiftLeastGreatestAtom", "int", "compositionOffsetToDisplayOffsetShift", "", "void"), 70);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getLeastDisplayOffset", "com.coremedia.iso.boxes.CompositionShiftLeastGreatestAtom", "", "", "", "int"), 74);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setLeastDisplayOffset", "com.coremedia.iso.boxes.CompositionShiftLeastGreatestAtom", "int", "leastDisplayOffset", "", "void"), 78);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getGreatestDisplayOffset", "com.coremedia.iso.boxes.CompositionShiftLeastGreatestAtom", "", "", "", "int"), 82);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setGreatestDisplayOffset", "com.coremedia.iso.boxes.CompositionShiftLeastGreatestAtom", "int", "greatestDisplayOffset", "", "void"), 86);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getDisplayStartTime", "com.coremedia.iso.boxes.CompositionShiftLeastGreatestAtom", "", "", "", "int"), 90);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setDisplayStartTime", "com.coremedia.iso.boxes.CompositionShiftLeastGreatestAtom", "int", "displayStartTime", "", "void"), 94);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getDisplayEndTime", "com.coremedia.iso.boxes.CompositionShiftLeastGreatestAtom", "", "", "", "int"), 98);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setDisplayEndTime", "com.coremedia.iso.boxes.CompositionShiftLeastGreatestAtom", "int", "displayEndTime", "", "void"), 102);
    }

    @Override // def.aal
    protected long BS() {
        return 24L;
    }

    public sz() {
        super(TYPE);
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aKC = byteBuffer.getInt();
        this.aKD = byteBuffer.getInt();
        this.aKE = byteBuffer.getInt();
        this.aKF = byteBuffer.getInt();
        this.aKG = byteBuffer.getInt();
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        byteBuffer.putInt(this.aKC);
        byteBuffer.putInt(this.aKD);
        byteBuffer.putInt(this.aKE);
        byteBuffer.putInt(this.aKF);
        byteBuffer.putInt(this.aKG);
    }

    public int Cb() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aKC;
    }

    public void dh(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.aKC = i;
    }

    public int Cc() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aKD;
    }

    public void di(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.aKD = i;
    }

    public int Cd() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.aKE;
    }

    public void dj(int i) {
        aau.JG().a(chf.a(aKt, this, this, cgs.sL(i)));
        this.aKE = i;
    }

    public int Ce() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.aKF;
    }

    public void dk(int i) {
        aau.JG().a(chf.a(aKA, this, this, cgs.sL(i)));
        this.aKF = i;
    }

    public int Cf() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.aKG;
    }

    public void dl(int i) {
        aau.JG().a(chf.a(aKH, this, this, cgs.sL(i)));
        this.aKG = i;
    }
}
