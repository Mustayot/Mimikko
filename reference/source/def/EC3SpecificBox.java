/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.acf
 * 原始类名 : EC3SpecificBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/acf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

/* compiled from: EC3SpecificBox.java */
/* loaded from: classes3.dex */
public class EC3SpecificBox extends AbstractBox {
    public static final String TYPE = "dec3";
    private static final /* synthetic */ cfr.b aKA = null;
    private static final /* synthetic */ cfr.b aKB = null;
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    List<a> aDZ;
    int bhJ;
    int bhK;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("EC3SpecificBox.java", acf.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getContentSize", "com.googlecode.mp4parser.boxes.EC3SpecificBox", "", "", "", "long"), 25);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getContent", "com.googlecode.mp4parser.boxes.EC3SpecificBox", "java.nio.ByteBuffer", "byteBuffer", "", "void"), 65);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.googlecode.mp4parser.boxes.EC3SpecificBox", "", "", "", "java.util.List"), 86);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setEntries", "com.googlecode.mp4parser.boxes.EC3SpecificBox", "java.util.List", "entries", "", "void"), 90);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "addEntry", "com.googlecode.mp4parser.boxes.EC3SpecificBox", "com.googlecode.mp4parser.boxes.EC3SpecificBox$Entry", "entry", "", "void"), 94);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getDataRate", "com.googlecode.mp4parser.boxes.EC3SpecificBox", "", "", "", "int"), 98);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "setDataRate", "com.googlecode.mp4parser.boxes.EC3SpecificBox", "int", "dataRate", "", "void"), 102);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "getNumIndSub", "com.googlecode.mp4parser.boxes.EC3SpecificBox", "", "", "", "int"), 106);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "setNumIndSub", "com.googlecode.mp4parser.boxes.EC3SpecificBox", "int", "numIndSub", "", "void"), 110);
    }

    public acf() {
        super(TYPE);
        this.aDZ = new LinkedList();
    }

    @Override // def.aal
    public long BS() {
        aau.JG().a(chf.a(aKo, this, this));
        Iterator<a> it = this.aDZ.iterator();
        long j = 2;
        while (it.hasNext()) {
            j = it.next().bhL > 0 ? j + 4 : j + 3;
        }
        return j;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        aev aevVar = new BitReaderBuffer(byteBuffer);
        this.bhJ = aevVar.gK(13);
        this.bhK = aevVar.gK(3) + 1;
        for (int i = 0; i < this.bhK; i++) {
            a aVar = new R();
            aVar.bhi = aevVar.gK(2);
            aVar.bhj = aevVar.gK(5);
            aVar.bhk = aevVar.gK(5);
            aVar.bhl = aevVar.gK(3);
            aVar.bhm = aevVar.gK(1);
            aVar.aNp = aevVar.gK(3);
            aVar.bhL = aevVar.gK(4);
            if (aVar.bhL > 0) {
                aVar.bhM = aevVar.gK(9);
            } else {
                aVar.bhN = aevVar.gK(1);
            }
            this.aDZ.add(aVar);
        }
    }

    @Override // def.aal
    public void B(ByteBuffer byteBuffer) {
        aau.JG().a(chf.a(aKp, this, this, byteBuffer));
        aew aewVar = new BitWriterBuffer(byteBuffer);
        aewVar.aS(this.bhJ, 13);
        aewVar.aS(this.aDZ.size() - 1, 3);
        for (a aVar : this.aDZ) {
            aewVar.aS(aVar.bhi, 2);
            aewVar.aS(aVar.bhj, 5);
            aewVar.aS(aVar.bhk, 5);
            aewVar.aS(aVar.bhl, 3);
            aewVar.aS(aVar.bhm, 1);
            aewVar.aS(aVar.aNp, 3);
            aewVar.aS(aVar.bhL, 4);
            if (aVar.bhL > 0) {
                aewVar.aS(aVar.bhM, 9);
            } else {
                aewVar.aS(aVar.bhN, 1);
            }
        }
    }

    public List<a> Cg() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aDZ;
    }

    public void D(List<a> list) {
        aau.JG().a(chf.a(aKr, this, this, list));
        this.aDZ = list;
    }

    public void a(a aVar) {
        aau.JG().a(chf.a(aKs, this, this, aVar));
        this.aDZ.add(aVar);
    }

    public int Ll() {
        aau.JG().a(chf.a(aKt, this, this));
        return this.bhJ;
    }

    public void fU(int i) {
        aau.JG().a(chf.a(aKu, this, this, cgs.sL(i)));
        this.bhJ = i;
    }

    public int Lm() {
        aau.JG().a(chf.a(aKA, this, this));
        return this.bhK;
    }

    public void fV(int i) {
        aau.JG().a(chf.a(aKB, this, this, cgs.sL(i)));
        this.bhK = i;
    }

    /* compiled from: EC3SpecificBox.java */
    public static class R {
        public int aNp;
        public int bhL;
        public int bhM;
        public int bhN;
        public int bhi;
        public int bhj;
        public int bhk;
        public int bhl;
        public int bhm;

        public String toString() {
            return "Entry{fscod=" + this.bhi + ", bsid=" + this.bhj + ", bsmod=" + this.bhk + ", acmod=" + this.bhl + ", lfeon=" + this.bhm + ", reserved=" + this.aNp + ", num_dep_sub=" + this.bhL + ", chan_loc=" + this.bhM + ", reserved2=" + this.bhN + '}';
        }
    }
}
