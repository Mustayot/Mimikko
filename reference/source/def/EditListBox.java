/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.tj
 * 原始类名 : EditListBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/tj.smali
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

/* compiled from: EditListBox.java */
/* loaded from: classes.dex */
public class EditListBox extends AbstractFullBox {
    public static final String TYPE = "elst";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private List<a> aDZ;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("EditListBox.java", tj.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.coremedia.iso.boxes.EditListBox", "", "", "", "java.util.List"), 68);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setEntries", "com.coremedia.iso.boxes.EditListBox", "java.util.List", "entries", "", "void"), 72);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.EditListBox", "", "", "", "java.lang.String"), 108);
    }

    public tj() {
        super(TYPE);
        this.aDZ = new LinkedList();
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
        if (getVersion() == 1) {
            return (this.aDZ.size() * 20) + 8;
        }
        return (this.aDZ.size() * 12) + 8;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        int bA = agv.bA(sm.n(byteBuffer));
        this.aDZ = new LinkedList();
        for (int i = 0; i < bA; i++) {
            this.aDZ.add(new R(this, byteBuffer));
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.aDZ.size());
        Iterator<a> it = this.aDZ.iterator();
        while (it.hasNext()) {
            it.next().B(byteBuffer);
        }
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "EditListBox{entries=" + this.aDZ + '}';
    }

    /* compiled from: EditListBox.java */
    public static class R {
        tj aKJ;
        private long aKK;
        private long aKL;
        private double aKM;

        public a(tj tjVar, long j, long j2, double d) {
            this.aKK = j;
            this.aKL = j2;
            this.aKM = d;
            this.aKJ = tjVar;
        }

        public a(tj tjVar, ByteBuffer byteBuffer) {
            if (tjVar.getVersion() == 1) {
                this.aKK = sm.t(byteBuffer);
                this.aKL = byteBuffer.getLong();
                this.aKM = sm.u(byteBuffer);
            } else {
                this.aKK = sm.n(byteBuffer);
                this.aKL = byteBuffer.getInt();
                this.aKM = sm.u(byteBuffer);
            }
            this.aKJ = tjVar;
        }

        public long Cj() {
            return this.aKK;
        }

        public void ae(long j) {
            this.aKK = j;
        }

        public long Ck() {
            return this.aKL;
        }

        public void af(long j) {
            this.aKL = j;
        }

        public double Cl() {
            return this.aKM;
        }

        public void j(double d) {
            this.aKM = d;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            return this.aKL == aVar.aKL && this.aKK == aVar.aKK;
        }

        public int hashCode() {
            return (((int) (this.aKK ^ (this.aKK >>> 32))) * 31) + ((int) (this.aKL ^ (this.aKL >>> 32)));
        }

        public void B(ByteBuffer byteBuffer) {
            if (this.aKJ.getVersion() == 1) {
                so.a(byteBuffer, this.aKK);
                byteBuffer.putLong(this.aKL);
            } else {
                so.b(byteBuffer, agv.bA(this.aKK));
                byteBuffer.putInt(agv.bA(this.aKL));
            }
            so.a(byteBuffer, this.aKM);
        }

        public String toString() {
            return "Entry{segmentDuration=" + this.aKK + ", mediaTime=" + this.aKL + ", mediaRate=" + this.aKM + '}';
        }
    }
}
