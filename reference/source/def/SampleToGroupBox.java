/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afo
 * 原始类名 : SampleToGroupBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

/* compiled from: SampleToGroupBox.java */
/* loaded from: classes3.dex */
public class SampleToGroupBox extends AbstractFullBox {
    public static final String TYPE = "sbgp";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    List<a> aDZ;
    private String blR;
    private String blS;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("SampleToGroupBox.java", afo.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getGroupingType", "com.googlecode.mp4parser.boxes.mp4.samplegrouping.SampleToGroupBox", "", "", "", "java.lang.String"), 150);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setGroupingType", "com.googlecode.mp4parser.boxes.mp4.samplegrouping.SampleToGroupBox", "java.lang.String", "groupingType", "", "void"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_PATCH_TINKER_ID_NOT_FOUND);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getGroupingTypeParameter", "com.googlecode.mp4parser.boxes.mp4.samplegrouping.SampleToGroupBox", "", "", "", "java.lang.String"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_TINKERFLAG_NOT_SUPPORT);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setGroupingTypeParameter", "com.googlecode.mp4parser.boxes.mp4.samplegrouping.SampleToGroupBox", "java.lang.String", "groupingTypeParameter", "", "void"), 162);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.googlecode.mp4parser.boxes.mp4.samplegrouping.SampleToGroupBox", "", "", "", "java.util.List"), 166);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setEntries", "com.googlecode.mp4parser.boxes.mp4.samplegrouping.SampleToGroupBox", "java.util.List", "entries", "", "void"), 170);
    }

    public afo() {
        super(TYPE);
        this.aDZ = new LinkedList();
    }

    @Override // def.aal
    protected long BS() {
        return getVersion() == 1 ? (this.aDZ.size() * 8) + 16 : (this.aDZ.size() * 8) + 12;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        byteBuffer.put(this.blR.getBytes());
        if (getVersion() == 1) {
            byteBuffer.put(this.blS.getBytes());
        }
        so.b(byteBuffer, this.aDZ.size());
        Iterator<a> it = this.aDZ.iterator();
        while (it.hasNext()) {
            so.b(byteBuffer, it.next().Di());
            so.b(byteBuffer, r1.NH());
        }
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.blR = sm.y(byteBuffer);
        if (getVersion() == 1) {
            this.blS = sm.y(byteBuffer);
        }
        long n = sm.n(byteBuffer);
        while (true) {
            long j = n - 1;
            if (n <= 0) {
                return;
            }
            this.aDZ.add(new R(agv.bA(sm.n(byteBuffer)), agv.bA(sm.n(byteBuffer))));
            n = j;
        }
    }

    /* compiled from: SampleToGroupBox.java */
    public static class R {
        private long blT;
        private int blU;

        public a(long j, int i) {
            this.blT = j;
            this.blU = i;
        }

        public long Di() {
            return this.blT;
        }

        public void bu(long j) {
            this.blT = j;
        }

        public int NH() {
            return this.blU;
        }

        public void hd(int i) {
            this.blU = i;
        }

        public String toString() {
            return "Entry{sampleCount=" + this.blT + ", groupDescriptionIndex=" + this.blU + '}';
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            return this.blU == aVar.blU && this.blT == aVar.blT;
        }

        public int hashCode() {
            return (((int) (this.blT ^ (this.blT >>> 32))) * 31) + this.blU;
        }
    }

    public String NF() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.blR;
    }

    public void cZ(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.blR = str;
    }

    public String NG() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.blS;
    }

    public void da(String str) {
        aau.JG().a(chf.a(aKr, this, this, str));
        this.blS = str;
    }

    public List<a> Cg() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.aDZ;
    }

    public void D(List<a> list) {
        aau.JG().a(chf.a(aKt, this, this, list));
        this.aDZ = list;
    }
}
