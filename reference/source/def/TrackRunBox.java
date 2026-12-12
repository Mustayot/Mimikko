/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wb
 * 原始类名 : TrackRunBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;

/* compiled from: TrackRunBox.java */
/* loaded from: classes.dex */
public class TrackRunBox extends AbstractFullBox {
    public static final String TYPE = "trun";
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
    private static final /* synthetic */ cfr.b aLf = null;
    private static final /* synthetic */ cfr.b aLg = null;
    private List<a> aDZ;
    private int aNx;
    private vu aNy;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TrackRunBox.java", wb.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.coremedia.iso.boxes.fragment.TrackRunBox", "", "", "", "java.util.List"), 57);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setDataOffset", "com.coremedia.iso.boxes.fragment.TrackRunBox", "int", "dataOffset", "", "void"), 120);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "setDataOffsetPresent", "com.coremedia.iso.boxes.fragment.TrackRunBox", "boolean", "v", "", "void"), 267);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setSampleSizePresent", "com.coremedia.iso.boxes.fragment.TrackRunBox", "boolean", "v", "", "void"), 275);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "setSampleDurationPresent", "com.coremedia.iso.boxes.fragment.TrackRunBox", "boolean", "v", "", "void"), 283);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "setSampleFlagsPresent", "com.coremedia.iso.boxes.fragment.TrackRunBox", "boolean", "v", "", "void"), 292);
        aLE = chfVar.a(cfr.eaL, chfVar.b("1", "setSampleCompositionTimeOffsetPresent", "com.coremedia.iso.boxes.fragment.TrackRunBox", "boolean", "v", "", "void"), 300);
        aLF = chfVar.a(cfr.eaL, chfVar.b("1", "getDataOffset", "com.coremedia.iso.boxes.fragment.TrackRunBox", "", "", "", "int"), TinkerReport.KEY_LOADED_INFO_CORRUPTED);
        aLG = chfVar.a(cfr.eaL, chfVar.b("1", "getFirstSampleFlags", "com.coremedia.iso.boxes.fragment.TrackRunBox", "", "", "", "com.coremedia.iso.boxes.fragment.SampleFlags"), 313);
        aLH = chfVar.a(cfr.eaL, chfVar.b("1", "setFirstSampleFlags", "com.coremedia.iso.boxes.fragment.TrackRunBox", "com.coremedia.iso.boxes.fragment.SampleFlags", "firstSampleFlags", "", "void"), 317);
        aLI = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.fragment.TrackRunBox", "", "", "", "java.lang.String"), 327);
        aLJ = chfVar.a(cfr.eaL, chfVar.b("1", "setEntries", "com.coremedia.iso.boxes.fragment.TrackRunBox", "java.util.List", "entries", "", "void"), 342);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getSampleCompositionTimeOffsets", "com.coremedia.iso.boxes.fragment.TrackRunBox", "", "", "", "[J"), 129);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getSampleCount", "com.coremedia.iso.boxes.fragment.TrackRunBox", "", "", "", "long"), 238);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "isDataOffsetPresent", "com.coremedia.iso.boxes.fragment.TrackRunBox", "", "", "", "boolean"), 242);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "isFirstSampleFlagsPresent", "com.coremedia.iso.boxes.fragment.TrackRunBox", "", "", "", "boolean"), 246);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "isSampleSizePresent", "com.coremedia.iso.boxes.fragment.TrackRunBox", "", "", "", "boolean"), TinkerReport.KEY_LOADED_UNCAUGHT_EXCEPTION);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "isSampleDurationPresent", "com.coremedia.iso.boxes.fragment.TrackRunBox", "", "", "", "boolean"), 255);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "isSampleFlagsPresent", "com.coremedia.iso.boxes.fragment.TrackRunBox", "", "", "", "boolean"), 259);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "isSampleCompositionTimeOffsetPresent", "com.coremedia.iso.boxes.fragment.TrackRunBox", "", "", "", "boolean"), 263);
    }

    public List<a> Cg() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aDZ;
    }

    /* compiled from: TrackRunBox.java */
    public static class R {
        private long aMe;
        private vu aNA;
        private long aNB;
        private long aNz;

        public a() {
        }

        public a(long j, long j2, vu vuVar, int i) {
            this.aNz = j;
            this.aMe = j2;
            this.aNA = vuVar;
            this.aNB = i;
        }

        public long Fa() {
            return this.aNz;
        }

        public long getSampleSize() {
            return this.aMe;
        }

        public vu Fb() {
            return this.aNA;
        }

        public long Fc() {
            return this.aNB;
        }

        public void aH(long j) {
            this.aNz = j;
        }

        public void am(long j) {
            this.aMe = j;
        }

        public void c(vu vuVar) {
            this.aNA = vuVar;
        }

        public void ef(int i) {
            this.aNB = i;
        }

        public String toString() {
            return "Entry{duration=" + this.aNz + ", size=" + this.aMe + ", dlags=" + this.aNA + ", compTimeOffset=" + this.aNB + '}';
        }
    }

    public void ee(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        if (i == -1) {
            setFlags(getFlags() & 16777214);
        } else {
            setFlags(getFlags() | 1);
        }
        this.aNx = i;
    }

    public long[] ER() {
        aau.JG().a(chf.a(aKq, this, this));
        if (!EX()) {
            return null;
        }
        long[] jArr = new long[this.aDZ.size()];
        for (int i = 0; i < jArr.length; i++) {
            jArr[i] = this.aDZ.get(i).Fc();
        }
        return jArr;
    }

    public wb() {
        super(TYPE);
        this.aDZ = new ArrayList();
    }

    @Override // def.aal
    protected long BS() {
        int flags = getFlags();
        long j = (flags & 1) == 1 ? 12L : 8L;
        if ((flags & 4) == 4) {
            j += 4;
        }
        long j2 = (flags & 256) == 256 ? 4L : 0L;
        if ((flags & 512) == 512) {
            j2 += 4;
        }
        if ((flags & 1024) == 1024) {
            j2 += 4;
        }
        if ((flags & 2048) == 2048) {
            j2 += 4;
        }
        return j + (j2 * this.aDZ.size());
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.aDZ.size());
        int flags = getFlags();
        if ((flags & 1) == 1) {
            so.b(byteBuffer, this.aNx);
        }
        if ((flags & 4) == 4) {
            this.aNy.B(byteBuffer);
        }
        for (a aVar : this.aDZ) {
            if ((flags & 256) == 256) {
                so.b(byteBuffer, aVar.aNz);
            }
            if ((flags & 512) == 512) {
                so.b(byteBuffer, aVar.aMe);
            }
            if ((flags & 1024) == 1024) {
                aVar.aNA.B(byteBuffer);
            }
            if ((flags & 2048) == 2048) {
                if (getVersion() == 0) {
                    so.b(byteBuffer, aVar.aNB);
                } else {
                    byteBuffer.putInt((int) aVar.aNB);
                }
            }
        }
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        long n = sm.n(byteBuffer);
        if ((getFlags() & 1) == 1) {
            this.aNx = agv.bA(sm.n(byteBuffer));
        } else {
            this.aNx = -1;
        }
        if ((getFlags() & 4) == 4) {
            this.aNy = new SampleFlags(byteBuffer);
        }
        for (int i = 0; i < n; i++) {
            a aVar = new R();
            if ((getFlags() & 256) == 256) {
                aVar.aNz = sm.n(byteBuffer);
            }
            if ((getFlags() & 512) == 512) {
                aVar.aMe = sm.n(byteBuffer);
            }
            if ((getFlags() & 1024) == 1024) {
                aVar.aNA = new SampleFlags(byteBuffer);
            }
            if ((getFlags() & 2048) == 2048) {
                aVar.aNB = byteBuffer.getInt();
            }
            this.aDZ.add(aVar);
        }
    }

    public long Di() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.aDZ.size();
    }

    public boolean ES() {
        aau.JG().a(chf.a(aKs, this, this));
        return (getFlags() & 1) == 1;
    }

    public boolean ET() {
        aau.JG().a(chf.a(aKt, this, this));
        return (getFlags() & 4) == 4;
    }

    public boolean EU() {
        aau.JG().a(chf.a(aKu, this, this));
        return (getFlags() & 512) == 512;
    }

    public boolean EV() {
        aau.JG().a(chf.a(aKA, this, this));
        return (getFlags() & 256) == 256;
    }

    public boolean EW() {
        aau.JG().a(chf.a(aKB, this, this));
        return (getFlags() & 1024) == 1024;
    }

    public boolean EX() {
        aau.JG().a(chf.a(aKH, this, this));
        return (getFlags() & 2048) == 2048;
    }

    public void bw(boolean z) {
        aau.JG().a(chf.a(aLf, this, this, cgs.gP(z)));
        if (z) {
            setFlags(getFlags() | 1);
        } else {
            setFlags(getFlags() & 16777214);
        }
    }

    public void bx(boolean z) {
        aau.JG().a(chf.a(aLg, this, this, cgs.gP(z)));
        if (z) {
            setFlags(getFlags() | 512);
        } else {
            setFlags(getFlags() & 16776703);
        }
    }

    public void by(boolean z) {
        aau.JG().a(chf.a(aLC, this, this, cgs.gP(z)));
        if (z) {
            setFlags(getFlags() | 256);
        } else {
            setFlags(getFlags() & 16776959);
        }
    }

    public void bz(boolean z) {
        aau.JG().a(chf.a(aLD, this, this, cgs.gP(z)));
        if (z) {
            setFlags(getFlags() | 1024);
        } else {
            setFlags(getFlags() & 16776191);
        }
    }

    public void bA(boolean z) {
        aau.JG().a(chf.a(aLE, this, this, cgs.gP(z)));
        if (z) {
            setFlags(getFlags() | 2048);
        } else {
            setFlags(getFlags() & 16775167);
        }
    }

    public int EY() {
        aau.JG().a(chf.a(aLF, this, this));
        return this.aNx;
    }

    public vu EZ() {
        aau.JG().a(chf.a(aLG, this, this));
        return this.aNy;
    }

    public void b(vu vuVar) {
        aau.JG().a(chf.a(aLH, this, this, vuVar));
        if (vuVar == null) {
            setFlags(getFlags() & 16777211);
        } else {
            setFlags(getFlags() | 4);
        }
        this.aNy = vuVar;
    }

    public String toString() {
        aau.JG().a(chf.a(aLI, this, this));
        return "TrackRunBox{sampleCount=" + this.aDZ.size() + ", dataOffset=" + this.aNx + ", dataOffsetPresent=" + ES() + ", sampleSizePresent=" + EU() + ", sampleDurationPresent=" + EV() + ", sampleFlagsPresentPresent=" + EW() + ", sampleCompositionTimeOffsetPresent=" + EX() + ", firstSampleFlags=" + this.aNy + '}';
    }

    public void D(List<a> list) {
        aau.JG().a(chf.a(aLJ, this, this, list));
        this.aDZ = list;
    }
}
