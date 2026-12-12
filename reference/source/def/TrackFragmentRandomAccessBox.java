/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wa
 * 原始类名 : TrackFragmentRandomAccessBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.android.launcher3.pageindicators.PageIndicatorLineCaret;
import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* compiled from: TrackFragmentRandomAccessBox.java */
/* loaded from: classes.dex */
public class TrackFragmentRandomAccessBox extends AbstractFullBox {
    public static final String TYPE = "tfra";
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
    private List<a> aDZ;
    private long aMy;
    private int aNp;
    private int aNq;
    private int aNr;
    private int aNs;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TrackFragmentRandomAccessBox.java", wa.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "setTrackId", "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox", "long", "trackId", "", "void"), 145);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setLengthSizeOfTrafNum", "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox", "int", "lengthSizeOfTrafNum", "", "void"), 149);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox", "", "", "", "java.util.List"), 185);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setEntries", "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox", "java.util.List", "entries", "", "void"), 189);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox", "", "", "", "java.lang.String"), 290);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "setLengthSizeOfTrunNum", "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox", "int", "lengthSizeOfTrunNum", "", "void"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_APK_TINKER_ID_NOT_FOUND);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setLengthSizeOfSampleNum", "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox", "int", "lengthSizeOfSampleNum", "", "void"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_RES_META);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getTrackId", "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox", "", "", "", "long"), 161);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getReserved", "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox", "", "", "", "int"), PageIndicatorLineCaret.aha);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getLengthSizeOfTrafNum", "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox", "", "", "", "int"), 169);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "getLengthSizeOfTrunNum", "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox", "", "", "", "int"), 173);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getLengthSizeOfSampleNum", "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox", "", "", "", "int"), 177);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "getNumberOfEntries", "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox", "", "", "", "long"), TinkerReport.KEY_APPLIED_PATCH_FILE_EXTRACT);
    }

    public wa() {
        super(TYPE);
        this.aNq = 2;
        this.aNr = 2;
        this.aNs = 2;
        this.aDZ = Collections.emptyList();
    }

    @Override // def.aal
    protected long BS() {
        long size;
        if (getVersion() == 1) {
            size = 16 + (this.aDZ.size() * 16);
        } else {
            size = 16 + (this.aDZ.size() * 8);
        }
        return size + (this.aNq * this.aDZ.size()) + (this.aNr * this.aDZ.size()) + (this.aNs * this.aDZ.size());
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aMy = sm.n(byteBuffer);
        long n = sm.n(byteBuffer);
        this.aNp = (int) (n >> 6);
        this.aNq = (((int) (63 & n)) >> 4) + 1;
        this.aNr = (((int) (12 & n)) >> 2) + 1;
        this.aNs = ((int) (n & 3)) + 1;
        long n2 = sm.n(byteBuffer);
        this.aDZ = new ArrayList();
        for (int i = 0; i < n2; i++) {
            a aVar = new R();
            if (getVersion() == 1) {
                aVar.time = sm.t(byteBuffer);
                aVar.aNt = sm.t(byteBuffer);
            } else {
                aVar.time = sm.n(byteBuffer);
                aVar.aNt = sm.n(byteBuffer);
            }
            aVar.aNu = sn.b(byteBuffer, this.aNq);
            aVar.aNv = sn.b(byteBuffer, this.aNr);
            aVar.aNw = sn.b(byteBuffer, this.aNs);
            this.aDZ.add(aVar);
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.aMy);
        so.b(byteBuffer, (this.aNp << 6) | (((this.aNq - 1) & 3) << 4) | (((this.aNr - 1) & 3) << 2) | ((this.aNs - 1) & 3));
        so.b(byteBuffer, this.aDZ.size());
        for (a aVar : this.aDZ) {
            if (getVersion() == 1) {
                so.a(byteBuffer, aVar.time);
                so.a(byteBuffer, aVar.aNt);
            } else {
                so.b(byteBuffer, aVar.time);
                so.b(byteBuffer, aVar.aNt);
            }
            sp.a(aVar.aNu, byteBuffer, this.aNq);
            sp.a(aVar.aNv, byteBuffer, this.aNr);
            sp.a(aVar.aNw, byteBuffer, this.aNs);
        }
    }

    public void av(long j) {
        aau.JG().a(chf.a(aKo, this, this, cgs.dU(j)));
        this.aMy = j;
    }

    public void eb(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.aNq = i;
    }

    public void ec(int i) {
        aau.JG().a(chf.a(aKq, this, this, cgs.sL(i)));
        this.aNr = i;
    }

    public void ed(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.aNs = i;
    }

    public long DK() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.aMy;
    }

    public int Dd() {
        aau.JG().a(chf.a(aKt, this, this));
        return this.aNp;
    }

    public int EJ() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.aNq;
    }

    public int EK() {
        aau.JG().a(chf.a(aKA, this, this));
        return this.aNr;
    }

    public int EL() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.aNs;
    }

    public long EM() {
        aau.JG().a(chf.a(aKH, this, this));
        return this.aDZ.size();
    }

    public List<a> Cg() {
        aau.JG().a(chf.a(aLf, this, this));
        return Collections.unmodifiableList(this.aDZ);
    }

    public void D(List<a> list) {
        aau.JG().a(chf.a(aLg, this, this, list));
        this.aDZ = list;
    }

    /* compiled from: TrackFragmentRandomAccessBox.java */
    public static class R {
        private long aNt;
        private long aNu;
        private long aNv;
        private long aNw;
        private long time;

        public a() {
        }

        public a(long j, long j2, long j3, long j4, long j5) {
            this.aNt = j2;
            this.aNw = j5;
            this.time = j;
            this.aNu = j3;
            this.aNv = j4;
        }

        public long getTime() {
            return this.time;
        }

        public long EN() {
            return this.aNt;
        }

        public long EO() {
            return this.aNu;
        }

        public long EP() {
            return this.aNv;
        }

        public long EQ() {
            return this.aNw;
        }

        public void setTime(long j) {
            this.time = j;
        }

        public void aD(long j) {
            this.aNt = j;
        }

        public void aE(long j) {
            this.aNu = j;
        }

        public void aF(long j) {
            this.aNv = j;
        }

        public void aG(long j) {
            this.aNw = j;
        }

        public String toString() {
            return "Entry{time=" + this.time + ", moofOffset=" + this.aNt + ", trafNumber=" + this.aNu + ", trunNumber=" + this.aNv + ", sampleNumber=" + this.aNw + '}';
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            return this.aNt == aVar.aNt && this.aNw == aVar.aNw && this.time == aVar.time && this.aNu == aVar.aNu && this.aNv == aVar.aNv;
        }

        public int hashCode() {
            return (((((((((int) (this.time ^ (this.time >>> 32))) * 31) + ((int) (this.aNt ^ (this.aNt >>> 32)))) * 31) + ((int) (this.aNu ^ (this.aNu >>> 32)))) * 31) + ((int) (this.aNv ^ (this.aNv >>> 32)))) * 31) + ((int) (this.aNw ^ (this.aNw >>> 32)));
        }
    }

    public String toString() {
        aau.JG().a(chf.a(aLC, this, this));
        return "TrackFragmentRandomAccessBox{trackId=" + this.aMy + ", entries=" + this.aDZ + '}';
    }
}
