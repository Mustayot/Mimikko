/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.uv
 * 原始类名 : TimeToSampleBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/uv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.lang.ref.SoftReference;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/* compiled from: TimeToSampleBox.java */
/* loaded from: classes.dex */
public class TimeToSampleBox extends AbstractFullBox {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final String TYPE = "stts";
    static Map<List<a>, SoftReference<long[]>> aJK;
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    List<a> aDZ;

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TimeToSampleBox.java", uv.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.coremedia.iso.boxes.TimeToSampleBox", "", "", "", "java.util.List"), 79);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setEntries", "com.coremedia.iso.boxes.TimeToSampleBox", "java.util.List", "entries", "", "void"), 83);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.TimeToSampleBox", "", "", "", "java.lang.String"), 87);
    }

    public uv() {
        super(TYPE);
        this.aDZ = Collections.emptyList();
    }

    @Override // def.aal
    protected long BS() {
        return (this.aDZ.size() * 8) + 8;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        int bA = agv.bA(sm.n(byteBuffer));
        this.aDZ = new ArrayList(bA);
        for (int i = 0; i < bA; i++) {
            this.aDZ.add(new R(sm.n(byteBuffer), sm.n(byteBuffer)));
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.aDZ.size());
        for (a aVar : this.aDZ) {
            so.b(byteBuffer, aVar.getCount());
            so.b(byteBuffer, aVar.DH());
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

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "TimeToSampleBox[entryCount=" + this.aDZ.size() + "]";
    }

    /* compiled from: TimeToSampleBox.java */
    public static class R {
        long aMw;
        long count;

        public a(long j, long j2) {
            this.count = j;
            this.aMw = j2;
        }

        public long getCount() {
            return this.count;
        }

        public long DH() {
            return this.aMw;
        }

        public void at(long j) {
            this.count = j;
        }

        public void au(long j) {
            this.aMw = j;
        }

        public String toString() {
            return "Entry{count=" + this.count + ", delta=" + this.aMw + '}';
        }
    }

    static {
        BT();
        aJK = new WeakHashMap();
    }

    public static synchronized long[] H(List<a> list) {
        long[] jArr;
        synchronized (uv.class) {
            SoftReference<long[]> softReference = aJK.get(list);
            if (softReference != null && (jArr = softReference.get()) != null) {
                return jArr;
            }
            long j = 0;
            Iterator<a> it = list.iterator();
            while (it.hasNext()) {
                j += it.next().getCount();
            }
            long[] jArr2 = new long[(int) j];
            int i = 0;
            for (a aVar : list) {
                int i2 = i;
                int i3 = 0;
                while (i3 < aVar.getCount()) {
                    jArr2[i2] = aVar.DH();
                    i3++;
                    i2++;
                }
                i = i2;
            }
            aJK.put(list, new SoftReference<>(jArr2));
            return jArr2;
        }
    }
}
