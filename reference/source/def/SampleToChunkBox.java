/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.un
 * 原始类名 : SampleToChunkBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/un.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

/* compiled from: SampleToChunkBox.java */
/* loaded from: classes.dex */
public class SampleToChunkBox extends AbstractFullBox {
    public static final String TYPE = "stsc";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    List<a> aDZ;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("SampleToChunkBox.java", un.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.coremedia.iso.boxes.SampleToChunkBox", "", "", "", "java.util.List"), 47);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setEntries", "com.coremedia.iso.boxes.SampleToChunkBox", "java.util.List", "entries", "", "void"), 51);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.SampleToChunkBox", "", "", "", "java.lang.String"), 84);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "blowup", "com.coremedia.iso.boxes.SampleToChunkBox", "int", "chunkCount", "", "[J"), 95);
    }

    public un() {
        super(TYPE);
        this.aDZ = Collections.emptyList();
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
        return (this.aDZ.size() * 12) + 8;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        int bA = agv.bA(sm.n(byteBuffer));
        this.aDZ = new ArrayList(bA);
        for (int i = 0; i < bA; i++) {
            this.aDZ.add(new R(sm.n(byteBuffer), sm.n(byteBuffer), sm.n(byteBuffer)));
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.aDZ.size());
        for (a aVar : this.aDZ) {
            so.b(byteBuffer, aVar.Ds());
            so.b(byteBuffer, aVar.Dt());
            so.b(byteBuffer, aVar.Du());
        }
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "SampleToChunkBox[entryCount=" + this.aDZ.size() + "]";
    }

    public long[] dE(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        long[] jArr = new long[i];
        LinkedList linkedList = new LinkedList(this.aDZ);
        Collections.reverse(linkedList);
        Iterator it = linkedList.iterator();
        a aVar = (a) it.next();
        for (int length = jArr.length; length > 1; length--) {
            jArr[length - 1] = aVar.Dt();
            if (length == aVar.Ds()) {
                aVar = (a) it.next();
            }
        }
        jArr[0] = aVar.Dt();
        return jArr;
    }

    /* compiled from: SampleToChunkBox.java */
    public static class R {
        long aMi;
        long aMj;
        long aMk;

        public a(long j, long j2, long j3) {
            this.aMi = j;
            this.aMj = j2;
            this.aMk = j3;
        }

        public long Ds() {
            return this.aMi;
        }

        public void an(long j) {
            this.aMi = j;
        }

        public long Dt() {
            return this.aMj;
        }

        public void ao(long j) {
            this.aMj = j;
        }

        public long Du() {
            return this.aMk;
        }

        public void ap(long j) {
            this.aMk = j;
        }

        public String toString() {
            return "Entry{firstChunk=" + this.aMi + ", samplesPerChunk=" + this.aMj + ", sampleDescriptionIndex=" + this.aMk + '}';
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            return this.aMi == aVar.aMi && this.aMk == aVar.aMk && this.aMj == aVar.aMj;
        }

        public int hashCode() {
            return (((((int) (this.aMi ^ (this.aMi >>> 32))) * 31) + ((int) (this.aMj ^ (this.aMj >>> 32)))) * 31) + ((int) (this.aMk ^ (this.aMk >>> 32)));
        }
    }
}
