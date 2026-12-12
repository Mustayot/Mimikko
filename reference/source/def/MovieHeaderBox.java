/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ua
 * 原始类名 : MovieHeaderBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ua.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.android.launcher3.allapps.AllAppsGridAdapter;
import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.Date;

/* compiled from: MovieHeaderBox.java */
/* loaded from: classes.dex */
public class MovieHeaderBox extends AbstractFullBox {
    public static final String TYPE = "mvhd";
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
    private int aLA;
    private int aLB;
    private Date aLq;
    private long aLr;
    private double aLs;
    private float aLt;
    private ahe aLu;
    private long aLv;
    private int aLw;
    private int aLx;
    private int aLy;
    private int aLz;
    private Date creationTime;
    private long duration;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("MovieHeaderBox.java", ua.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getCreationTime", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "java.util.Date"), 63);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getModificationTime", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "java.util.Date"), 67);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "setModificationTime", "com.coremedia.iso.boxes.MovieHeaderBox", "java.util.Date", "modificationTime", "", "void"), TinkerReport.KEY_APPLIED_SUCC_COST_60S_LESS);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setTimescale", "com.coremedia.iso.boxes.MovieHeaderBox", "long", "timescale", "", "void"), 211);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "setDuration", "com.coremedia.iso.boxes.MovieHeaderBox", "long", "duration", "", "void"), 215);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "setRate", "com.coremedia.iso.boxes.MovieHeaderBox", "double", "rate", "", "void"), 222);
        aLE = chfVar.a(cfr.eaL, chfVar.b("1", "setVolume", "com.coremedia.iso.boxes.MovieHeaderBox", "float", "volume", "", "void"), 226);
        aLF = chfVar.a(cfr.eaL, chfVar.b("1", "setMatrix", "com.coremedia.iso.boxes.MovieHeaderBox", "com.googlecode.mp4parser.util.Matrix", "matrix", "", "void"), 230);
        aLG = chfVar.a(cfr.eaL, chfVar.b("1", "setNextTrackId", "com.coremedia.iso.boxes.MovieHeaderBox", "long", "nextTrackId", "", "void"), 234);
        aLH = chfVar.a(cfr.eaL, chfVar.b("1", "getPreviewTime", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "int"), 238);
        aLI = chfVar.a(cfr.eaL, chfVar.b("1", "setPreviewTime", "com.coremedia.iso.boxes.MovieHeaderBox", "int", "previewTime", "", "void"), 242);
        aLJ = chfVar.a(cfr.eaL, chfVar.b("1", "getPreviewDuration", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "int"), 246);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getTimescale", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "long"), 71);
        aLK = chfVar.a(cfr.eaL, chfVar.b("1", "setPreviewDuration", "com.coremedia.iso.boxes.MovieHeaderBox", "int", "previewDuration", "", "void"), 250);
        aLL = chfVar.a(cfr.eaL, chfVar.b("1", "getPosterTime", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "int"), TinkerReport.KEY_LOADED_EXCEPTION_RESOURCE);
        aLM = chfVar.a(cfr.eaL, chfVar.b("1", "setPosterTime", "com.coremedia.iso.boxes.MovieHeaderBox", "int", "posterTime", "", "void"), 258);
        aLN = chfVar.a(cfr.eaL, chfVar.b("1", "getSelectionTime", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "int"), AllAppsGridAdapter.OH);
        aLO = chfVar.a(cfr.eaL, chfVar.b("1", "setSelectionTime", "com.coremedia.iso.boxes.MovieHeaderBox", "int", "selectionTime", "", "void"), 266);
        aLP = chfVar.a(cfr.eaL, chfVar.b("1", "getSelectionDuration", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "int"), 270);
        aLQ = chfVar.a(cfr.eaL, chfVar.b("1", "setSelectionDuration", "com.coremedia.iso.boxes.MovieHeaderBox", "int", "selectionDuration", "", "void"), 274);
        aLR = chfVar.a(cfr.eaL, chfVar.b("1", "getCurrentTime", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "int"), 278);
        aLS = chfVar.a(cfr.eaL, chfVar.b("1", "setCurrentTime", "com.coremedia.iso.boxes.MovieHeaderBox", "int", "currentTime", "", "void"), 282);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getDuration", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "long"), 75);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getRate", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "double"), 79);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getVolume", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "float"), 83);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getMatrix", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "com.googlecode.mp4parser.util.Matrix"), 87);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "getNextTrackId", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "long"), 91);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.MovieHeaderBox", "", "", "", "java.lang.String"), 139);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setCreationTime", "com.coremedia.iso.boxes.MovieHeaderBox", "java.util.Date", "creationTime", "", "void"), 195);
    }

    public ua() {
        super(TYPE);
        this.aLs = 1.0d;
        this.aLt = 1.0f;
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

    public long CE() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aLr;
    }

    public long getDuration() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.duration;
    }

    public double CJ() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.aLs;
    }

    public float getVolume() {
        aau.JG().a(chf.a(aKt, this, this));
        return this.aLt;
    }

    public ahe CK() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.aLu;
    }

    public long CL() {
        aau.JG().a(chf.a(aKA, this, this));
        return this.aLv;
    }

    @Override // def.aal
    protected long BS() {
        return (getVersion() == 1 ? 32L : 20L) + 80;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        if (getVersion() == 1) {
            this.creationTime = agx.bB(sm.t(byteBuffer));
            this.aLq = agx.bB(sm.t(byteBuffer));
            this.aLr = sm.n(byteBuffer);
            this.duration = sm.t(byteBuffer);
        } else {
            this.creationTime = agx.bB(sm.n(byteBuffer));
            this.aLq = agx.bB(sm.n(byteBuffer));
            this.aLr = sm.n(byteBuffer);
            this.duration = sm.n(byteBuffer);
        }
        this.aLs = sm.u(byteBuffer);
        this.aLt = sm.w(byteBuffer);
        sm.p(byteBuffer);
        sm.n(byteBuffer);
        sm.n(byteBuffer);
        this.aLu = ahe.X(byteBuffer);
        this.aLw = byteBuffer.getInt();
        this.aLx = byteBuffer.getInt();
        this.aLy = byteBuffer.getInt();
        this.aLz = byteBuffer.getInt();
        this.aLA = byteBuffer.getInt();
        this.aLB = byteBuffer.getInt();
        this.aLv = sm.n(byteBuffer);
    }

    public String toString() {
        aau.JG().a(chf.a(aKB, this, this));
        return "MovieHeaderBox[creationTime=" + getCreationTime() + ";modificationTime=" + CD() + ";timescale=" + CE() + ";duration=" + getDuration() + ";rate=" + CJ() + ";volume=" + getVolume() + ";matrix=" + this.aLu + ";nextTrackId=" + CL() + "]";
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        if (getVersion() == 1) {
            so.a(byteBuffer, agx.c(this.creationTime));
            so.a(byteBuffer, agx.c(this.aLq));
            so.b(byteBuffer, this.aLr);
            so.a(byteBuffer, this.duration);
        } else {
            so.b(byteBuffer, agx.c(this.creationTime));
            so.b(byteBuffer, agx.c(this.aLq));
            so.b(byteBuffer, this.aLr);
            so.b(byteBuffer, this.duration);
        }
        so.a(byteBuffer, this.aLs);
        so.c(byteBuffer, this.aLt);
        so.d(byteBuffer, 0);
        so.b(byteBuffer, 0L);
        so.b(byteBuffer, 0L);
        this.aLu.B(byteBuffer);
        byteBuffer.putInt(this.aLw);
        byteBuffer.putInt(this.aLx);
        byteBuffer.putInt(this.aLy);
        byteBuffer.putInt(this.aLz);
        byteBuffer.putInt(this.aLA);
        byteBuffer.putInt(this.aLB);
        so.b(byteBuffer, this.aLv);
    }

    public void setCreationTime(Date date) {
        aau.JG().a(chf.a(aKH, this, this, date));
        this.creationTime = date;
        if (agx.c(date) >= 4294967296L) {
            setVersion(1);
        }
    }

    public void b(Date date) {
        aau.JG().a(chf.a(aLf, this, this, date));
        this.aLq = date;
        if (agx.c(date) >= 4294967296L) {
            setVersion(1);
        }
    }

    public void ai(long j) {
        aau.JG().a(chf.a(aLg, this, this, cgs.dU(j)));
        this.aLr = j;
    }

    public void setDuration(long j) {
        aau.JG().a(chf.a(aLC, this, this, cgs.dU(j)));
        this.duration = j;
        if (j >= 4294967296L) {
            setVersion(1);
        }
    }

    public void k(double d) {
        aau.JG().a(chf.a(aLD, this, this, cgs.ab(d)));
        this.aLs = d;
    }

    public void setVolume(float f) {
        aau.JG().a(chf.a(aLE, this, this, cgs.cu(f)));
        this.aLt = f;
    }

    public void a(ahe aheVar) {
        aau.JG().a(chf.a(aLF, this, this, aheVar));
        this.aLu = aheVar;
    }

    public void aj(long j) {
        aau.JG().a(chf.a(aLG, this, this, cgs.dU(j)));
        this.aLv = j;
    }

    public int CM() {
        aau.JG().a(chf.a(aLH, this, this));
        return this.aLw;
    }

    public void dq(int i) {
        aau.JG().a(chf.a(aLI, this, this, cgs.sL(i)));
        this.aLw = i;
    }

    public int CN() {
        aau.JG().a(chf.a(aLJ, this, this));
        return this.aLx;
    }

    public void dr(int i) {
        aau.JG().a(chf.a(aLK, this, this, cgs.sL(i)));
        this.aLx = i;
    }

    public int CO() {
        aau.JG().a(chf.a(aLL, this, this));
        return this.aLy;
    }

    public void ds(int i) {
        aau.JG().a(chf.a(aLM, this, this, cgs.sL(i)));
        this.aLy = i;
    }

    public int CP() {
        aau.JG().a(chf.a(aLN, this, this));
        return this.aLz;
    }

    public void dt(int i) {
        aau.JG().a(chf.a(aLO, this, this, cgs.sL(i)));
        this.aLz = i;
    }

    public int CQ() {
        aau.JG().a(chf.a(aLP, this, this));
        return this.aLA;
    }

    public void du(int i) {
        aau.JG().a(chf.a(aLQ, this, this, cgs.sL(i)));
        this.aLA = i;
    }

    public int CR() {
        aau.JG().a(chf.a(aLR, this, this));
        return this.aLB;
    }

    public void dv(int i) {
        aau.JG().a(chf.a(aLS, this, this, cgs.sL(i)));
        this.aLB = i;
    }
}
