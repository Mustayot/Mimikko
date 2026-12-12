/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.us
 * 原始类名 : SubSampleInformationBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/us.smali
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

/* compiled from: SubSampleInformationBox.java */
/* loaded from: classes.dex */
public class SubSampleInformationBox extends AbstractFullBox {
    public static final String TYPE = "subs";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private List<a> aDZ;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("SubSampleInformationBox.java", us.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.coremedia.iso.boxes.SubSampleInformationBox", "", "", "", "java.util.List"), 50);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setEntries", "com.coremedia.iso.boxes.SubSampleInformationBox", "java.util.List", "entries", "", "void"), 54);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.SubSampleInformationBox", "", "", "", "java.lang.String"), TinkerReport.KEY_APPLIED_INFO_CORRUPTED);
    }

    public us() {
        super(TYPE);
        this.aDZ = new ArrayList();
    }

    public List<a> Cg() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aDZ;
    }

    public void D(List<a> list) {
        aau.JG().a(chf.a(aKp, this, this, list));
        this.aDZ = list;
    }

    @Override // def.aal
    protected long BS() {
        long j = 8;
        for (a aVar : this.aDZ) {
            j = j + 4 + 2;
            for (int i = 0; i < aVar.DB().size(); i++) {
                j = (getVersion() == 1 ? j + 4 : j + 2) + 2 + 4;
            }
        }
        return j;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        long n = sm.n(byteBuffer);
        for (int i = 0; i < n; i++) {
            a aVar = new R();
            aVar.aq(sm.n(byteBuffer));
            int p = sm.p(byteBuffer);
            for (int i2 = 0; i2 < p; i2++) {
                a.C0150a c0150a = new R.C0150a();
                c0150a.ar(getVersion() == 1 ? sm.n(byteBuffer) : sm.p(byteBuffer));
                c0150a.dG(sm.r(byteBuffer));
                c0150a.dH(sm.r(byteBuffer));
                c0150a.as(sm.n(byteBuffer));
                aVar.DB().add(c0150a);
            }
            this.aDZ.add(aVar);
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.aDZ.size());
        for (a aVar : this.aDZ) {
            so.b(byteBuffer, aVar.Dz());
            so.d(byteBuffer, aVar.DA());
            for (a.C0150a c0150a : aVar.DB()) {
                if (getVersion() == 1) {
                    so.b(byteBuffer, c0150a.DC());
                } else {
                    so.d(byteBuffer, agv.bA(c0150a.DC()));
                }
                so.f(byteBuffer, c0150a.DD());
                so.f(byteBuffer, c0150a.DE());
                so.b(byteBuffer, c0150a.DF());
            }
        }
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "SubSampleInformationBox{entryCount=" + this.aDZ.size() + ", entries=" + this.aDZ + '}';
    }

    /* compiled from: SubSampleInformationBox.java */
    public static class R {
        private long aMp;
        private List<C0150a> aMq = new ArrayList();

        public long Dz() {
            return this.aMp;
        }

        public void aq(long j) {
            this.aMp = j;
        }

        public int DA() {
            return this.aMq.size();
        }

        public List<C0150a> DB() {
            return this.aMq;
        }

        /* compiled from: SubSampleInformationBox.java */
        /* renamed from: def.us$a$a, reason: collision with other inner class name */
        public static class C0150a {
            private long aMr;
            private int aMs;
            private int aMt;
            private long aMu;

            public long DC() {
                return this.aMr;
            }

            public void ar(long j) {
                this.aMr = j;
            }

            public int DD() {
                return this.aMs;
            }

            public void dG(int i) {
                this.aMs = i;
            }

            public int DE() {
                return this.aMt;
            }

            public void dH(int i) {
                this.aMt = i;
            }

            public long DF() {
                return this.aMu;
            }

            public void as(long j) {
                this.aMu = j;
            }

            public String toString() {
                return "SubsampleEntry{subsampleSize=" + this.aMr + ", subsamplePriority=" + this.aMs + ", discardable=" + this.aMt + ", reserved=" + this.aMu + '}';
            }
        }

        public String toString() {
            return "SampleEntry{sampleDelta=" + this.aMp + ", subsampleCount=" + this.aMq.size() + ", subsampleEntries=" + this.aMq + '}';
        }
    }
}
