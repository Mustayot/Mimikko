/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afy
 * 原始类名 : SegmentIndexBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afy.smali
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

/* compiled from: SegmentIndexBox.java */
/* loaded from: classes3.dex */
public class SegmentIndexBox extends AbstractFullBox {
    public static final String TYPE = "sidx";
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
    List<a> aDZ;
    int aNp;
    long baJ;
    long bmf;
    long bmg;
    long bmh;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("SegmentIndexBox.java", afy.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.googlecode.mp4parser.boxes.threegpp26244.SegmentIndexBox", "", "", "", "java.util.List"), 128);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setEntries", "com.googlecode.mp4parser.boxes.threegpp26244.SegmentIndexBox", "java.util.List", "entries", "", "void"), 132);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getReserved", "com.googlecode.mp4parser.boxes.threegpp26244.SegmentIndexBox", "", "", "", "int"), 168);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setReserved", "com.googlecode.mp4parser.boxes.threegpp26244.SegmentIndexBox", "int", "reserved", "", "void"), 172);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.googlecode.mp4parser.boxes.threegpp26244.SegmentIndexBox", "", "", "", "java.lang.String"), 298);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getReferenceId", "com.googlecode.mp4parser.boxes.threegpp26244.SegmentIndexBox", "", "", "", "long"), 136);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setReferenceId", "com.googlecode.mp4parser.boxes.threegpp26244.SegmentIndexBox", "long", "referenceId", "", "void"), 140);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getTimeScale", "com.googlecode.mp4parser.boxes.threegpp26244.SegmentIndexBox", "", "", "", "long"), 144);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setTimeScale", "com.googlecode.mp4parser.boxes.threegpp26244.SegmentIndexBox", "long", "timeScale", "", "void"), 148);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getEarliestPresentationTime", "com.googlecode.mp4parser.boxes.threegpp26244.SegmentIndexBox", "", "", "", "long"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_LIB_META);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setEarliestPresentationTime", "com.googlecode.mp4parser.boxes.threegpp26244.SegmentIndexBox", "long", "earliestPresentationTime", "", "void"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_TINKER_ID_NOT_EQUAL);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getFirstOffset", "com.googlecode.mp4parser.boxes.threegpp26244.SegmentIndexBox", "", "", "", "long"), 160);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setFirstOffset", "com.googlecode.mp4parser.boxes.threegpp26244.SegmentIndexBox", "long", "firstOffset", "", "void"), 164);
    }

    public afy() {
        super(TYPE);
        this.aDZ = new ArrayList();
    }

    @Override // def.aal
    protected long BS() {
        return 12 + (getVersion() == 0 ? 8 : 16) + 2 + 2 + (this.aDZ.size() * 12);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.bmf);
        so.b(byteBuffer, this.baJ);
        if (getVersion() == 0) {
            so.b(byteBuffer, this.bmg);
            so.b(byteBuffer, this.bmh);
        } else {
            so.a(byteBuffer, this.bmg);
            so.a(byteBuffer, this.bmh);
        }
        so.d(byteBuffer, this.aNp);
        so.d(byteBuffer, this.aDZ.size());
        for (a aVar : this.aDZ) {
            aew aewVar = new BitWriterBuffer(byteBuffer);
            aewVar.aS(aVar.NZ(), 1);
            aewVar.aS(aVar.Oa(), 31);
            so.b(byteBuffer, aVar.Ob());
            aew aewVar2 = new BitWriterBuffer(byteBuffer);
            aewVar2.aS(aVar.Oc(), 1);
            aewVar2.aS(aVar.Od(), 3);
            aewVar2.aS(aVar.Oe(), 28);
        }
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.bmf = sm.n(byteBuffer);
        this.baJ = sm.n(byteBuffer);
        if (getVersion() == 0) {
            this.bmg = sm.n(byteBuffer);
            this.bmh = sm.n(byteBuffer);
        } else {
            this.bmg = sm.t(byteBuffer);
            this.bmh = sm.t(byteBuffer);
        }
        this.aNp = sm.p(byteBuffer);
        int p = sm.p(byteBuffer);
        for (int i = 0; i < p; i++) {
            aev aevVar = new BitReaderBuffer(byteBuffer);
            a aVar = new R();
            aVar.j((byte) aevVar.gK(1));
            aVar.hf(aevVar.gK(31));
            aVar.bz(sm.n(byteBuffer));
            aev aevVar2 = new BitReaderBuffer(byteBuffer);
            aVar.k((byte) aevVar2.gK(1));
            aVar.l((byte) aevVar2.gK(3));
            aVar.hg(aevVar2.gK(28));
            this.aDZ.add(aVar);
        }
    }

    public List<a> Cg() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aDZ;
    }

    public void D(List<a> list) {
        aau.JG().a(chf.a(aKp, this, this, list));
        this.aDZ = list;
    }

    public long NW() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bmf;
    }

    public void bv(long j) {
        aau.JG().a(chf.a(aKr, this, this, cgs.dU(j)));
        this.bmf = j;
    }

    public long JV() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.baJ;
    }

    public void bw(long j) {
        aau.JG().a(chf.a(aKt, this, this, cgs.dU(j)));
        this.baJ = j;
    }

    public long NX() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.bmg;
    }

    public void bx(long j) {
        aau.JG().a(chf.a(aKA, this, this, cgs.dU(j)));
        this.bmg = j;
    }

    public long NY() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.bmh;
    }

    public void by(long j) {
        aau.JG().a(chf.a(aKH, this, this, cgs.dU(j)));
        this.bmh = j;
    }

    public int Dd() {
        aau.JG().a(chf.a(aLf, this, this));
        return this.aNp;
    }

    public void dz(int i) {
        aau.JG().a(chf.a(aLg, this, this, cgs.sL(i)));
        this.aNp = i;
    }

    /* compiled from: SegmentIndexBox.java */
    public static class R {
        byte bmi;
        int bmj;
        long bmk;
        byte bml;
        byte bmm;
        int bmn;

        public a() {
        }

        public a(int i, int i2, long j, boolean z, int i3, int i4) {
            this.bmi = (byte) i;
            this.bmj = i2;
            this.bmk = j;
            this.bml = z ? (byte) 1 : (byte) 0;
            this.bmm = (byte) i3;
            this.bmn = i4;
        }

        public byte NZ() {
            return this.bmi;
        }

        public void j(byte b) {
            this.bmi = b;
        }

        public int Oa() {
            return this.bmj;
        }

        public void hf(int i) {
            this.bmj = i;
        }

        public long Ob() {
            return this.bmk;
        }

        public void bz(long j) {
            this.bmk = j;
        }

        public byte Oc() {
            return this.bml;
        }

        public void k(byte b) {
            this.bml = b;
        }

        public byte Od() {
            return this.bmm;
        }

        public void l(byte b) {
            this.bmm = b;
        }

        public int Oe() {
            return this.bmn;
        }

        public void hg(int i) {
            this.bmn = i;
        }

        public String toString() {
            return "Entry{referenceType=" + ((int) this.bmi) + ", referencedSize=" + this.bmj + ", subsegmentDuration=" + this.bmk + ", startsWithSap=" + ((int) this.bml) + ", sapType=" + ((int) this.bmm) + ", sapDeltaTime=" + this.bmn + '}';
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            return this.bmi == aVar.bmi && this.bmj == aVar.bmj && this.bmn == aVar.bmn && this.bmm == aVar.bmm && this.bml == aVar.bml && this.bmk == aVar.bmk;
        }

        public int hashCode() {
            return (((((((((this.bmi * 31) + this.bmj) * 31) + ((int) (this.bmk ^ (this.bmk >>> 32)))) * 31) + this.bml) * 31) + this.bmm) * 31) + this.bmn;
        }
    }

    public String toString() {
        aau.JG().a(chf.a(aLC, this, this));
        return "SegmentIndexBox{entries=" + this.aDZ + ", referenceId=" + this.bmf + ", timeScale=" + this.baJ + ", earliestPresentationTime=" + this.bmg + ", firstOffset=" + this.bmh + ", reserved=" + this.aNp + '}';
    }
}
