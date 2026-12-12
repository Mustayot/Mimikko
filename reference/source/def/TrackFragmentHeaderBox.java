/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.vz
 * 原始类名 : TrackFragmentHeaderBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/vz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.android.launcher3.pageindicators.PageIndicatorLineCaret;
import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: TrackFragmentHeaderBox.java */
/* loaded from: classes.dex */
public class TrackFragmentHeaderBox extends AbstractFullBox {
    public static final String TYPE = "tfhd";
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
    private static final /* synthetic */ cfr.b aLf = null;
    private static final /* synthetic */ cfr.b aLg = null;
    private long aMk;
    private long aMy;
    private long aNi;
    private long aNj;
    private vu aNk;
    private long aNm;
    private boolean aNn;
    private boolean aNo;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TrackFragmentHeaderBox.java", vz.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "hasBaseDataOffset", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "", "", "", "boolean"), 126);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "hasSampleDescriptionIndex", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "", "", "", "boolean"), avd.bTV);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getDefaultSampleFlags", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "", "", "", "com.coremedia.iso.boxes.fragment.SampleFlags"), 166);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "isDurationIsEmpty", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "", "", "", "boolean"), 170);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "isDefaultBaseIsMoof", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "", "", "", "boolean"), 174);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "setTrackId", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "long", "trackId", "", "void"), PageIndicatorLineCaret.agZ);
        aLE = chfVar.a(cfr.eaL, chfVar.b("1", "setBaseDataOffset", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "long", "baseDataOffset", "", "void"), TinkerReport.KEY_APPLIED_DEX_EXTRACT);
        aLF = chfVar.a(cfr.eaL, chfVar.b("1", "setSampleDescriptionIndex", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "long", "sampleDescriptionIndex", "", "void"), 191);
        aLG = chfVar.a(cfr.eaL, chfVar.b("1", "setDefaultSampleDuration", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "long", "defaultSampleDuration", "", "void"), 200);
        aLH = chfVar.a(cfr.eaL, chfVar.b("1", "setDefaultSampleSize", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "long", "defaultSampleSize", "", "void"), TinkerReport.KEY_APPLIED_FAIL_COST_5S_LESS);
        aLI = chfVar.a(cfr.eaL, chfVar.b("1", "setDefaultSampleFlags", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "com.coremedia.iso.boxes.fragment.SampleFlags", "defaultSampleFlags", "", "void"), 210);
        aLJ = chfVar.a(cfr.eaL, chfVar.b("1", "setDurationIsEmpty", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "boolean", "durationIsEmpty", "", "void"), 215);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "hasDefaultSampleDuration", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "", "", "", "boolean"), 134);
        aLK = chfVar.a(cfr.eaL, chfVar.b("1", "setDefaultBaseIsMoof", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "boolean", "defaultBaseIsMoof", "", "void"), 220);
        aLL = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "", "", "", "java.lang.String"), 226);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "hasDefaultSampleSize", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "", "", "", "boolean"), 138);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "hasDefaultSampleFlags", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "", "", "", "boolean"), 142);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getTrackId", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "", "", "", "long"), 146);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getBaseDataOffset", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "", "", "", "long"), 150);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "getSampleDescriptionIndex", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "", "", "", "long"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_PATCH_TINKER_ID_NOT_FOUND);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getDefaultSampleDuration", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "", "", "", "long"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_TINKERFLAG_NOT_SUPPORT);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "getDefaultSampleSize", "com.coremedia.iso.boxes.fragment.TrackFragmentHeaderBox", "", "", "", "long"), 162);
    }

    public vz() {
        super(TYPE);
        this.aNm = -1L;
        this.aNi = -1L;
        this.aNj = -1L;
    }

    @Override // def.aal
    protected long BS() {
        int flags = getFlags();
        long j = (flags & 1) == 1 ? 16L : 8L;
        if ((flags & 2) == 2) {
            j += 4;
        }
        if ((flags & 8) == 8) {
            j += 4;
        }
        if ((flags & 16) == 16) {
            j += 4;
        }
        return (flags & 32) == 32 ? j + 4 : j;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.aMy);
        if ((getFlags() & 1) == 1) {
            so.a(byteBuffer, EG());
        }
        if ((getFlags() & 2) == 2) {
            so.b(byteBuffer, Du());
        }
        if ((getFlags() & 8) == 8) {
            so.b(byteBuffer, Ev());
        }
        if ((getFlags() & 16) == 16) {
            so.b(byteBuffer, Ew());
        }
        if ((getFlags() & 32) == 32) {
            this.aNk.B(byteBuffer);
        }
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aMy = sm.n(byteBuffer);
        if ((getFlags() & 1) == 1) {
            this.aNm = sm.t(byteBuffer);
        }
        if ((getFlags() & 2) == 2) {
            this.aMk = sm.n(byteBuffer);
        }
        if ((getFlags() & 8) == 8) {
            this.aNi = sm.n(byteBuffer);
        }
        if ((getFlags() & 16) == 16) {
            this.aNj = sm.n(byteBuffer);
        }
        if ((getFlags() & 32) == 32) {
            this.aNk = new SampleFlags(byteBuffer);
        }
        if ((getFlags() & 65536) == 65536) {
            this.aNn = true;
        }
        if ((getFlags() & 131072) == 131072) {
            this.aNo = true;
        }
    }

    public boolean EB() {
        aau.JG().a(chf.a(aKo, this, this));
        return (getFlags() & 1) != 0;
    }

    public boolean EC() {
        aau.JG().a(chf.a(aKp, this, this));
        return (getFlags() & 2) != 0;
    }

    public boolean ED() {
        aau.JG().a(chf.a(aKq, this, this));
        return (getFlags() & 8) != 0;
    }

    public boolean EE() {
        aau.JG().a(chf.a(aKr, this, this));
        return (getFlags() & 16) != 0;
    }

    public boolean EF() {
        aau.JG().a(chf.a(aKs, this, this));
        return (getFlags() & 32) != 0;
    }

    public long DK() {
        aau.JG().a(chf.a(aKt, this, this));
        return this.aMy;
    }

    public long EG() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.aNm;
    }

    public long Du() {
        aau.JG().a(chf.a(aKA, this, this));
        return this.aMk;
    }

    public long Ev() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.aNi;
    }

    public long Ew() {
        aau.JG().a(chf.a(aKH, this, this));
        return this.aNj;
    }

    public vu Ex() {
        aau.JG().a(chf.a(aLf, this, this));
        return this.aNk;
    }

    public boolean EH() {
        aau.JG().a(chf.a(aLg, this, this));
        return this.aNn;
    }

    public boolean EI() {
        aau.JG().a(chf.a(aLC, this, this));
        return this.aNo;
    }

    public void av(long j) {
        aau.JG().a(chf.a(aLD, this, this, cgs.dU(j)));
        this.aMy = j;
    }

    public void aC(long j) {
        aau.JG().a(chf.a(aLE, this, this, cgs.dU(j)));
        if (j == -1) {
            setFlags(getFlags() & 2147483646);
        } else {
            setFlags(getFlags() | 1);
        }
        this.aNm = j;
    }

    public void ap(long j) {
        aau.JG().a(chf.a(aLF, this, this, cgs.dU(j)));
        if (j == -1) {
            setFlags(getFlags() & 2147483645);
        } else {
            setFlags(getFlags() | 2);
        }
        this.aMk = j;
    }

    public void az(long j) {
        aau.JG().a(chf.a(aLG, this, this, cgs.dU(j)));
        setFlags(getFlags() | 8);
        this.aNi = j;
    }

    public void aA(long j) {
        aau.JG().a(chf.a(aLH, this, this, cgs.dU(j)));
        setFlags(getFlags() | 16);
        this.aNj = j;
    }

    public void a(vu vuVar) {
        aau.JG().a(chf.a(aLI, this, this, vuVar));
        setFlags(getFlags() | 32);
        this.aNk = vuVar;
    }

    public void bu(boolean z) {
        aau.JG().a(chf.a(aLJ, this, this, cgs.gP(z)));
        setFlags(getFlags() | 65536);
        this.aNn = z;
    }

    public void bv(boolean z) {
        aau.JG().a(chf.a(aLK, this, this, cgs.gP(z)));
        setFlags(getFlags() | 131072);
        this.aNo = z;
    }

    public String toString() {
        aau.JG().a(chf.a(aLL, this, this));
        return "TrackFragmentHeaderBox{trackId=" + this.aMy + ", baseDataOffset=" + this.aNm + ", sampleDescriptionIndex=" + this.aMk + ", defaultSampleDuration=" + this.aNi + ", defaultSampleSize=" + this.aNj + ", defaultSampleFlags=" + this.aNk + ", durationIsEmpty=" + this.aNn + ", defaultBaseIsMoof=" + this.aNo + '}';
    }
}
