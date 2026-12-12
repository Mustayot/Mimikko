/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.uy
 * 原始类名 : TrackHeaderBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/uy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import com.umeng.socialize.net.utils.SocializeProtocolConstants;
import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.Date;

/* compiled from: TrackHeaderBox.java */
/* loaded from: classes.dex */
public class TrackHeaderBox extends AbstractFullBox {
    public static final String TYPE = "tkhd";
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
    private static final /* synthetic */ cfr.b aLI = null;
    private static final /* synthetic */ cfr.b aLJ = null;
    private static final /* synthetic */ cfr.b aLK = null;
    private static final /* synthetic */ cfr.b aLL = null;
    private static final /* synthetic */ cfr.b aLM = null;
    private static final /* synthetic */ cfr.b aLN = null;
    private static final /* synthetic */ cfr.b aLO = null;
    private static final /* synthetic */ cfr.b aLP = null;
    private static final /* synthetic */ cfr.b aLQ = null;
    private static final /* synthetic */ cfr.b aLR = null;
    private static final /* synthetic */ cfr.b aLS = null;
    private static final /* synthetic */ cfr.b aLf = null;
    private static final /* synthetic */ cfr.b aLg = null;
    private static final /* synthetic */ cfr.b aMC = null;
    private Date aLq;
    private float aLt;
    private ahe aLu;
    private int aMA;
    private double aMB;
    private long aMy;
    private int aMz;
    private Date creationTime;
    private long duration;
    private double ix;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TrackHeaderBox.java", uy.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getCreationTime", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "java.util.Date"), 60);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getModificationTime", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "java.util.Date"), 64);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getContent", "com.coremedia.iso.boxes.TrackHeaderBox", "java.nio.ByteBuffer", "byteBuffer", "", "void"), 142);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "java.lang.String"), 170);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "setCreationTime", "com.coremedia.iso.boxes.TrackHeaderBox", "java.util.Date", "creationTime", "", "void"), 196);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "setModificationTime", "com.coremedia.iso.boxes.TrackHeaderBox", "java.util.Date", "modificationTime", "", "void"), TinkerReport.KEY_APPLIED_SUCC_COST_60S_LESS);
        aLE = chfVar.a(cfr.eaL, chfVar.b("1", "setTrackId", "com.coremedia.iso.boxes.TrackHeaderBox", "long", "trackId", "", "void"), 211);
        aLF = chfVar.a(cfr.eaL, chfVar.b("1", "setDuration", "com.coremedia.iso.boxes.TrackHeaderBox", "long", "duration", "", "void"), 215);
        aLG = chfVar.a(cfr.eaL, chfVar.b("1", "setLayer", "com.coremedia.iso.boxes.TrackHeaderBox", "int", "layer", "", "void"), 222);
        aLH = chfVar.a(cfr.eaL, chfVar.b("1", "setAlternateGroup", "com.coremedia.iso.boxes.TrackHeaderBox", "int", "alternateGroup", "", "void"), 226);
        aLI = chfVar.a(cfr.eaL, chfVar.b("1", "setVolume", "com.coremedia.iso.boxes.TrackHeaderBox", "float", "volume", "", "void"), 230);
        aLJ = chfVar.a(cfr.eaL, chfVar.b("1", "setMatrix", "com.coremedia.iso.boxes.TrackHeaderBox", "com.googlecode.mp4parser.util.Matrix", "matrix", "", "void"), 234);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getTrackId", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "long"), 68);
        aLK = chfVar.a(cfr.eaL, chfVar.b("1", "setWidth", "com.coremedia.iso.boxes.TrackHeaderBox", "double", SocializeProtocolConstants.WIDTH, "", "void"), 238);
        aLL = chfVar.a(cfr.eaL, chfVar.b("1", "setHeight", "com.coremedia.iso.boxes.TrackHeaderBox", "double", SocializeProtocolConstants.HEIGHT, "", "void"), 242);
        aLM = chfVar.a(cfr.eaL, chfVar.b("1", "isEnabled", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "boolean"), 247);
        aLN = chfVar.a(cfr.eaL, chfVar.b("1", "isInMovie", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "boolean"), TinkerReport.KEY_LOADED_UNCAUGHT_EXCEPTION);
        aLO = chfVar.a(cfr.eaL, chfVar.b("1", "isInPreview", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "boolean"), 255);
        aLP = chfVar.a(cfr.eaL, chfVar.b("1", "isInPoster", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "boolean"), 259);
        aLQ = chfVar.a(cfr.eaL, chfVar.b("1", "setEnabled", "com.coremedia.iso.boxes.TrackHeaderBox", "boolean", "enabled", "", "void"), 263);
        aLR = chfVar.a(cfr.eaL, chfVar.b("1", "setInMovie", "com.coremedia.iso.boxes.TrackHeaderBox", "boolean", "inMovie", "", "void"), 271);
        aLS = chfVar.a(cfr.eaL, chfVar.b("1", "setInPreview", "com.coremedia.iso.boxes.TrackHeaderBox", "boolean", "inPreview", "", "void"), 279);
        aMC = chfVar.a(cfr.eaL, chfVar.b("1", "setInPoster", "com.coremedia.iso.boxes.TrackHeaderBox", "boolean", "inPoster", "", "void"), 287);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getDuration", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "long"), 72);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getLayer", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "int"), 76);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getAlternateGroup", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "int"), 80);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getVolume", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "float"), 84);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "getMatrix", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "com.googlecode.mp4parser.util.Matrix"), 88);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getWidth", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "double"), 92);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "getHeight", "com.coremedia.iso.boxes.TrackHeaderBox", "", "", "", "double"), 96);
    }

    public uy() {
        super(TYPE);
        this.aLu = ahe.boY;
    }

    public Date getCreationTime() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.creationTime;
    }

    public Date CD() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aLq;
    }

    public long DK() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aMy;
    }

    public long getDuration() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.duration;
    }

    public int getLayer() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.aMz;
    }

    public int DL() {
        aau.JG().a(chf.a(aKt, this, this));
        return this.aMA;
    }

    public float getVolume() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.aLt;
    }

    public ahe CK() {
        aau.JG().a(chf.a(aKA, this, this));
        return this.aLu;
    }

    public double cw() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.ix;
    }

    public double DM() {
        aau.JG().a(chf.a(aKH, this, this));
        return this.aMB;
    }

    @Override // def.aal
    protected long BS() {
        return (getVersion() == 1 ? 36L : 24L) + 60;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        if (getVersion() == 1) {
            this.creationTime = agx.bB(sm.t(byteBuffer));
            this.aLq = agx.bB(sm.t(byteBuffer));
            this.aMy = sm.n(byteBuffer);
            sm.n(byteBuffer);
            this.duration = byteBuffer.getLong();
            if (this.duration < -1) {
                throw new RuntimeException("The tracks duration is bigger than Long.MAX_VALUE");
            }
        } else {
            this.creationTime = agx.bB(sm.n(byteBuffer));
            this.aLq = agx.bB(sm.n(byteBuffer));
            this.aMy = sm.n(byteBuffer);
            sm.n(byteBuffer);
            this.duration = sm.n(byteBuffer);
        }
        sm.n(byteBuffer);
        sm.n(byteBuffer);
        this.aMz = sm.p(byteBuffer);
        this.aMA = sm.p(byteBuffer);
        this.aLt = sm.w(byteBuffer);
        sm.p(byteBuffer);
        this.aLu = ahe.X(byteBuffer);
        this.ix = sm.u(byteBuffer);
        this.aMB = sm.u(byteBuffer);
    }

    @Override // def.aal
    public void B(ByteBuffer byteBuffer) {
        aau.JG().a(chf.a(aLf, this, this, byteBuffer));
        G(byteBuffer);
        if (getVersion() == 1) {
            so.a(byteBuffer, agx.c(this.creationTime));
            so.a(byteBuffer, agx.c(this.aLq));
            so.b(byteBuffer, this.aMy);
            so.b(byteBuffer, 0L);
            so.a(byteBuffer, this.duration);
        } else {
            so.b(byteBuffer, agx.c(this.creationTime));
            so.b(byteBuffer, agx.c(this.aLq));
            so.b(byteBuffer, this.aMy);
            so.b(byteBuffer, 0L);
            so.b(byteBuffer, this.duration);
        }
        so.b(byteBuffer, 0L);
        so.b(byteBuffer, 0L);
        so.d(byteBuffer, this.aMz);
        so.d(byteBuffer, this.aMA);
        so.c(byteBuffer, this.aLt);
        so.d(byteBuffer, 0);
        this.aLu.B(byteBuffer);
        so.a(byteBuffer, this.ix);
        so.a(byteBuffer, this.aMB);
    }

    public String toString() {
        aau.JG().a(chf.a(aLg, this, this));
        return "TrackHeaderBox[creationTime=" + getCreationTime() + ";modificationTime=" + CD() + ";trackId=" + DK() + ";duration=" + getDuration() + ";layer=" + getLayer() + ";alternateGroup=" + DL() + ";volume=" + getVolume() + ";matrix=" + this.aLu + ";width=" + cw() + ";height=" + DM() + "]";
    }

    public void setCreationTime(Date date) {
        aau.JG().a(chf.a(aLC, this, this, date));
        this.creationTime = date;
        if (agx.c(date) >= 4294967296L) {
            setVersion(1);
        }
    }

    public void b(Date date) {
        aau.JG().a(chf.a(aLD, this, this, date));
        this.aLq = date;
        if (agx.c(date) >= 4294967296L) {
            setVersion(1);
        }
    }

    public void av(long j) {
        aau.JG().a(chf.a(aLE, this, this, cgs.dU(j)));
        this.aMy = j;
    }

    public void setDuration(long j) {
        aau.JG().a(chf.a(aLF, this, this, cgs.dU(j)));
        this.duration = j;
        if (j >= 4294967296L) {
            setFlags(1);
        }
    }

    public void dI(int i) {
        aau.JG().a(chf.a(aLG, this, this, cgs.sL(i)));
        this.aMz = i;
    }

    public void dJ(int i) {
        aau.JG().a(chf.a(aLH, this, this, cgs.sL(i)));
        this.aMA = i;
    }

    public void setVolume(float f) {
        aau.JG().a(chf.a(aLI, this, this, cgs.cu(f)));
        this.aLt = f;
    }

    public void a(ahe aheVar) {
        aau.JG().a(chf.a(aLJ, this, this, aheVar));
        this.aLu = aheVar;
    }

    public void l(double d) {
        aau.JG().a(chf.a(aLK, this, this, cgs.ab(d)));
        this.ix = d;
    }

    public void m(double d) {
        aau.JG().a(chf.a(aLL, this, this, cgs.ab(d)));
        this.aMB = d;
    }

    public boolean isEnabled() {
        aau.JG().a(chf.a(aLM, this, this));
        return (getFlags() & 1) > 0;
    }

    public boolean DN() {
        aau.JG().a(chf.a(aLN, this, this));
        return (getFlags() & 2) > 0;
    }

    public boolean DO() {
        aau.JG().a(chf.a(aLO, this, this));
        return (getFlags() & 4) > 0;
    }

    public boolean DP() {
        aau.JG().a(chf.a(aLP, this, this));
        return (getFlags() & 8) > 0;
    }

    public void setEnabled(boolean z) {
        aau.JG().a(chf.a(aLQ, this, this, cgs.gP(z)));
        if (z) {
            setFlags(getFlags() | 1);
        } else {
            setFlags(getFlags() & (-2));
        }
    }

    public void bq(boolean z) {
        aau.JG().a(chf.a(aLR, this, this, cgs.gP(z)));
        if (z) {
            setFlags(getFlags() | 2);
        } else {
            setFlags(getFlags() & (-3));
        }
    }

    public void br(boolean z) {
        aau.JG().a(chf.a(aLS, this, this, cgs.gP(z)));
        if (z) {
            setFlags(getFlags() | 4);
        } else {
            setFlags(getFlags() & (-5));
        }
    }

    public void bs(boolean z) {
        aau.JG().a(chf.a(aMC, this, this, cgs.gP(z)));
        if (z) {
            setFlags(getFlags() | 8);
        } else {
            setFlags(getFlags() & (-9));
        }
    }
}
