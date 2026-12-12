/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.vw
 * 原始类名 : TrackExtendsBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/vw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: TrackExtendsBox.java */
/* loaded from: classes.dex */
public class TrackExtendsBox extends AbstractFullBox {
    public static final String TYPE = "trex";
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
    private static final /* synthetic */ cfr.b aLf = null;
    private long aMy;
    private long aNh;
    private long aNi;
    private long aNj;
    private vu aNk;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TrackExtendsBox.java", vw.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getTrackId", "com.coremedia.iso.boxes.fragment.TrackExtendsBox", "", "", "", "long"), 72);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getDefaultSampleDescriptionIndex", "com.coremedia.iso.boxes.fragment.TrackExtendsBox", "", "", "", "long"), 76);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "setDefaultSampleFlags", "com.coremedia.iso.boxes.fragment.TrackExtendsBox", "com.coremedia.iso.boxes.fragment.SampleFlags", "defaultSampleFlags", "", "void"), 112);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getDefaultSampleDuration", "com.coremedia.iso.boxes.fragment.TrackExtendsBox", "", "", "", "long"), 80);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getDefaultSampleSize", "com.coremedia.iso.boxes.fragment.TrackExtendsBox", "", "", "", "long"), 84);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getDefaultSampleFlags", "com.coremedia.iso.boxes.fragment.TrackExtendsBox", "", "", "", "com.coremedia.iso.boxes.fragment.SampleFlags"), 88);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getDefaultSampleFlagsStr", "com.coremedia.iso.boxes.fragment.TrackExtendsBox", "", "", "", "java.lang.String"), 92);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "setTrackId", "com.coremedia.iso.boxes.fragment.TrackExtendsBox", "long", "trackId", "", "void"), 96);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setDefaultSampleDescriptionIndex", "com.coremedia.iso.boxes.fragment.TrackExtendsBox", "long", "defaultSampleDescriptionIndex", "", "void"), 100);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "setDefaultSampleDuration", "com.coremedia.iso.boxes.fragment.TrackExtendsBox", "long", "defaultSampleDuration", "", "void"), 104);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setDefaultSampleSize", "com.coremedia.iso.boxes.fragment.TrackExtendsBox", "long", "defaultSampleSize", "", "void"), 108);
    }

    @Override // def.aal
    protected long BS() {
        return 24L;
    }

    public vw() {
        super(TYPE);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.aMy);
        so.b(byteBuffer, this.aNh);
        so.b(byteBuffer, this.aNi);
        so.b(byteBuffer, this.aNj);
        this.aNk.B(byteBuffer);
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aMy = sm.n(byteBuffer);
        this.aNh = sm.n(byteBuffer);
        this.aNi = sm.n(byteBuffer);
        this.aNj = sm.n(byteBuffer);
        this.aNk = new SampleFlags(byteBuffer);
    }

    public long DK() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aMy;
    }

    public long Eu() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aNh;
    }

    public long Ev() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aNi;
    }

    public long Ew() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.aNj;
    }

    public vu Ex() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.aNk;
    }

    public String Ey() {
        aau.JG().a(chf.a(aKt, this, this));
        return this.aNk.toString();
    }

    public void av(long j) {
        aau.JG().a(chf.a(aKu, this, this, cgs.dU(j)));
        this.aMy = j;
    }

    public void ay(long j) {
        aau.JG().a(chf.a(aKA, this, this, cgs.dU(j)));
        this.aNh = j;
    }

    public void az(long j) {
        aau.JG().a(chf.a(aKB, this, this, cgs.dU(j)));
        this.aNi = j;
    }

    public void aA(long j) {
        aau.JG().a(chf.a(aKH, this, this, cgs.dU(j)));
        this.aNj = j;
    }

    public void a(vu vuVar) {
        aau.JG().a(chf.a(aLf, this, this, vuVar));
        this.aNk = vuVar;
    }
}
