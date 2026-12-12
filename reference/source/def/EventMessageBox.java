/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bnl
 * 原始类名 : EventMessageBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bnl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: EventMessageBox.java */
/* loaded from: classes3.dex */
public class EventMessageBox extends AbstractFullBox {
    public static final String TYPE = "emsg";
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
    private static final /* synthetic */ cfr.b aLf = null;
    private static final /* synthetic */ cfr.b aLg = null;
    long aLr;
    String dzQ;
    long dzR;
    long dzS;
    byte[] dzT;
    long id;
    String value;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("EventMessageBox.java", bnl.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getSchemeIdUri", "com.mp4parser.iso23009.part1.EventMessageBox", "", "", "", "java.lang.String"), 59);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setSchemeIdUri", "com.mp4parser.iso23009.part1.EventMessageBox", "java.lang.String", "schemeIdUri", "", "void"), 63);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getId", "com.mp4parser.iso23009.part1.EventMessageBox", "", "", "", "long"), 99);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setId", "com.mp4parser.iso23009.part1.EventMessageBox", "long", "id", "", "void"), 103);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "getMessageData", "com.mp4parser.iso23009.part1.EventMessageBox", "", "", "", "[B"), 107);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "setMessageData", "com.mp4parser.iso23009.part1.EventMessageBox", "[B", "messageData", "", "void"), 111);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getValue", "com.mp4parser.iso23009.part1.EventMessageBox", "", "", "", "java.lang.String"), 67);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setValue", "com.mp4parser.iso23009.part1.EventMessageBox", "java.lang.String", "value", "", "void"), 71);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getTimescale", "com.mp4parser.iso23009.part1.EventMessageBox", "", "", "", "long"), 75);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setTimescale", "com.mp4parser.iso23009.part1.EventMessageBox", "long", "timescale", "", "void"), 79);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getPresentationTimeDelta", "com.mp4parser.iso23009.part1.EventMessageBox", "", "", "", "long"), 83);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setPresentationTimeDelta", "com.mp4parser.iso23009.part1.EventMessageBox", "long", "presentationTimeDelta", "", "void"), 87);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getEventDuration", "com.mp4parser.iso23009.part1.EventMessageBox", "", "", "", "long"), 91);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setEventDuration", "com.mp4parser.iso23009.part1.EventMessageBox", "long", "eventDuration", "", "void"), 95);
    }

    public bnl() {
        super(TYPE);
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.dzQ = sm.s(byteBuffer);
        this.value = sm.s(byteBuffer);
        this.aLr = sm.n(byteBuffer);
        this.dzR = sm.n(byteBuffer);
        this.dzS = sm.n(byteBuffer);
        this.id = sm.n(byteBuffer);
        this.dzT = new byte[byteBuffer.remaining()];
        byteBuffer.get(this.dzT);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.d(byteBuffer, this.dzQ);
        so.d(byteBuffer, this.value);
        so.b(byteBuffer, this.aLr);
        so.b(byteBuffer, this.dzR);
        so.b(byteBuffer, this.dzS);
        so.b(byteBuffer, this.id);
        byteBuffer.put(this.dzT);
    }

    @Override // def.aal
    protected long BS() {
        return sr.bl(this.dzQ) + 22 + sr.bl(this.value) + this.dzT.length;
    }

    public String aEJ() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.dzQ;
    }

    public void lZ(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.dzQ = str;
    }

    public String getValue() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.value;
    }

    public void setValue(String str) {
        aau.JG().a(chf.a(aKr, this, this, str));
        this.value = str;
    }

    public long CE() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.aLr;
    }

    public void ai(long j) {
        aau.JG().a(chf.a(aKt, this, this, cgs.dU(j)));
        this.aLr = j;
    }

    public long aEK() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.dzR;
    }

    public void dd(long j) {
        aau.JG().a(chf.a(aKA, this, this, cgs.dU(j)));
        this.dzR = j;
    }

    public long aEL() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.dzS;
    }

    public void de(long j) {
        aau.JG().a(chf.a(aKH, this, this, cgs.dU(j)));
        this.dzS = j;
    }

    public long getId() {
        aau.JG().a(chf.a(aLf, this, this));
        return this.id;
    }

    public void setId(long j) {
        aau.JG().a(chf.a(aLg, this, this, cgs.dU(j)));
        this.id = j;
    }

    public byte[] aEM() {
        aau.JG().a(chf.a(aLC, this, this));
        return this.dzT;
    }

    public void ae(byte[] bArr) {
        aau.JG().a(chf.a(aLD, this, this, bArr));
        this.dzT = bArr;
    }
}
