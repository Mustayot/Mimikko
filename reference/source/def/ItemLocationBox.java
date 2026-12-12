/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ts
 * 原始类名 : ItemLocationBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ts.smali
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

/* compiled from: ItemLocationBox.java */
/* loaded from: classes.dex */
public class ItemLocationBox extends AbstractFullBox {
    public static final String TYPE = "iloc";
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
    private static final /* synthetic */ cfr.b aLf = null;
    private static final /* synthetic */ cfr.b aLg = null;
    public int aLb;
    public int aLc;
    public int aLd;
    public int aLe;
    public List<b> items;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("ItemLocationBox.java", ts.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getOffsetSize", "com.coremedia.iso.boxes.ItemLocationBox", "", "", "", "int"), 119);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setOffsetSize", "com.coremedia.iso.boxes.ItemLocationBox", "int", "offsetSize", "", "void"), TinkerReport.KEY_APPLIED_DEXOPT_FORMAT);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "createItem", "com.coremedia.iso.boxes.ItemLocationBox", "int:int:int:long:java.util.List", "itemId:constructionMethod:dataReferenceIndex:baseOffset:extents", "", "com.coremedia.iso.boxes.ItemLocationBox$Item"), 160);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "createExtent", "com.coremedia.iso.boxes.ItemLocationBox", "long:long:long", "extentOffset:extentLength:extentIndex", "", "com.coremedia.iso.boxes.ItemLocationBox$Extent"), 285);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getLengthSize", "com.coremedia.iso.boxes.ItemLocationBox", "", "", "", "int"), 127);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setLengthSize", "com.coremedia.iso.boxes.ItemLocationBox", "int", "lengthSize", "", "void"), avd.bTW);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getBaseOffsetSize", "com.coremedia.iso.boxes.ItemLocationBox", "", "", "", "int"), 135);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setBaseOffsetSize", "com.coremedia.iso.boxes.ItemLocationBox", "int", "baseOffsetSize", "", "void"), 139);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getIndexSize", "com.coremedia.iso.boxes.ItemLocationBox", "", "", "", "int"), 143);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setIndexSize", "com.coremedia.iso.boxes.ItemLocationBox", "int", "indexSize", "", "void"), 147);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getItems", "com.coremedia.iso.boxes.ItemLocationBox", "", "", "", "java.util.List"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_DEX_META);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setItems", "com.coremedia.iso.boxes.ItemLocationBox", "java.util.List", "items", "", "void"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_META_NOT_FOUND);
    }

    public ts() {
        super(TYPE);
        this.aLb = 8;
        this.aLc = 8;
        this.aLd = 8;
        this.aLe = 0;
        this.items = new LinkedList();
    }

    @Override // def.aal
    protected long BS() {
        long j = 8;
        while (this.items.iterator().hasNext()) {
            j += r0.next().getSize();
        }
        return j;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.f(byteBuffer, (this.aLb << 4) | this.aLc);
        if (getVersion() == 1) {
            so.f(byteBuffer, (this.aLd << 4) | this.aLe);
        } else {
            so.f(byteBuffer, this.aLd << 4);
        }
        so.d(byteBuffer, this.items.size());
        Iterator<b> it = this.items.iterator();
        while (it.hasNext()) {
            it.next().B(byteBuffer);
        }
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        int r = sm.r(byteBuffer);
        this.aLb = r >>> 4;
        this.aLc = r & 15;
        int r2 = sm.r(byteBuffer);
        this.aLd = r2 >>> 4;
        if (getVersion() == 1) {
            this.aLe = r2 & 15;
        }
        int p = sm.p(byteBuffer);
        for (int i = 0; i < p; i++) {
            this.items.add(new ArchTaskExecutor(byteBuffer));
        }
    }

    public int Cv() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aLb;
    }

    public void dm(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.aLb = i;
    }

    public int Cw() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aLc;
    }

    public void dn(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.aLc = i;
    }

    public int Cx() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.aLd;
    }

    /* renamed from: do, reason: not valid java name */
    public void m380do(int i) {
        aau.JG().a(chf.a(aKt, this, this, cgs.sL(i)));
        this.aLd = i;
    }

    public int Cy() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.aLe;
    }

    public void dp(int i) {
        aau.JG().a(chf.a(aKA, this, this, cgs.sL(i)));
        this.aLe = i;
    }

    public List<b> getItems() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.items;
    }

    public void setItems(List<b> list) {
        aau.JG().a(chf.a(aKH, this, this, list));
        this.items = list;
    }

    public b a(int i, int i2, int i3, long j, List<a> list) {
        aau.JG().a(chf.a(aLf, (Object) this, (Object) this, new Object[]{cgs.sL(i), cgs.sL(i2), cgs.sL(i3), cgs.dU(j), list}));
        return new ArchTaskExecutor(i, i2, i3, j, list);
    }

    b D(ByteBuffer byteBuffer) {
        return new ArchTaskExecutor(byteBuffer);
    }

    /* compiled from: ItemLocationBox.java */
    public class ArchTaskExecutor {
        public int aLl;
        public int aLm;
        public long aLn;
        public List<a> aLo;
        public int itemId;

        public b(ByteBuffer byteBuffer) {
            this.aLo = new LinkedList();
            this.itemId = sm.p(byteBuffer);
            if (ts.this.getVersion() == 1) {
                this.aLl = sm.p(byteBuffer) & 15;
            }
            this.aLm = sm.p(byteBuffer);
            if (ts.this.aLd > 0) {
                this.aLn = sn.b(byteBuffer, ts.this.aLd);
            } else {
                this.aLn = 0L;
            }
            int p = sm.p(byteBuffer);
            for (int i = 0; i < p; i++) {
                this.aLo.add(ts.this.new R(byteBuffer));
            }
        }

        public b(int i, int i2, int i3, long j, List<a> list) {
            this.aLo = new LinkedList();
            this.itemId = i;
            this.aLl = i2;
            this.aLm = i3;
            this.aLn = j;
            this.aLo = list;
        }

        public int getSize() {
            int i = (ts.this.getVersion() == 1 ? 4 : 2) + 2 + ts.this.aLd + 2;
            Iterator<a> it = this.aLo.iterator();
            while (it.hasNext()) {
                i += it.next().getSize();
            }
            return i;
        }

        public void ah(long j) {
            this.aLn = j;
        }

        public void B(ByteBuffer byteBuffer) {
            so.d(byteBuffer, this.itemId);
            if (ts.this.getVersion() == 1) {
                so.d(byteBuffer, this.aLl);
            }
            so.d(byteBuffer, this.aLm);
            if (ts.this.aLd > 0) {
                sp.a(this.aLn, byteBuffer, ts.this.aLd);
            }
            so.d(byteBuffer, this.aLo.size());
            Iterator<a> it = this.aLo.iterator();
            while (it.hasNext()) {
                it.next().B(byteBuffer);
            }
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            b bVar = (b) obj;
            if (this.aLn == bVar.aLn && this.aLl == bVar.aLl && this.aLm == bVar.aLm && this.itemId == bVar.itemId) {
                return this.aLo == null ? bVar.aLo == null : this.aLo.equals(bVar.aLo);
            }
            return false;
        }

        public int hashCode() {
            return (((((((this.itemId * 31) + this.aLl) * 31) + this.aLm) * 31) + ((int) (this.aLn ^ (this.aLn >>> 32)))) * 31) + (this.aLo != null ? this.aLo.hashCode() : 0);
        }

        public String toString() {
            return "Item{baseOffset=" + this.aLn + ", itemId=" + this.itemId + ", constructionMethod=" + this.aLl + ", dataReferenceIndex=" + this.aLm + ", extents=" + this.aLo + '}';
        }
    }

    public a c(long j, long j2, long j3) {
        aau.JG().a(chf.a(aLg, (Object) this, (Object) this, new Object[]{cgs.dU(j), cgs.dU(j2), cgs.dU(j3)}));
        return new R(j, j2, j3);
    }

    a E(ByteBuffer byteBuffer) {
        return new R(byteBuffer);
    }

    /* compiled from: ItemLocationBox.java */
    public class R {
        public long aLh;
        public long aLi;
        public long aLj;

        public a(long j, long j2, long j3) {
            this.aLh = j;
            this.aLi = j2;
            this.aLj = j3;
        }

        public a(ByteBuffer byteBuffer) {
            if (ts.this.getVersion() == 1 && ts.this.aLe > 0) {
                this.aLj = sn.b(byteBuffer, ts.this.aLe);
            }
            this.aLh = sn.b(byteBuffer, ts.this.aLb);
            this.aLi = sn.b(byteBuffer, ts.this.aLc);
        }

        public void B(ByteBuffer byteBuffer) {
            if (ts.this.getVersion() == 1 && ts.this.aLe > 0) {
                sp.a(this.aLj, byteBuffer, ts.this.aLe);
            }
            sp.a(this.aLh, byteBuffer, ts.this.aLb);
            sp.a(this.aLi, byteBuffer, ts.this.aLc);
        }

        public int getSize() {
            return (ts.this.aLe > 0 ? ts.this.aLe : 0) + ts.this.aLb + ts.this.aLc;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            return this.aLj == aVar.aLj && this.aLi == aVar.aLi && this.aLh == aVar.aLh;
        }

        public int hashCode() {
            return (((((int) (this.aLh ^ (this.aLh >>> 32))) * 31) + ((int) (this.aLi ^ (this.aLi >>> 32)))) * 31) + ((int) (this.aLj ^ (this.aLj >>> 32)));
        }

        public String toString() {
            return "Extent{extentOffset=" + this.aLh + ", extentLength=" + this.aLi + ", extentIndex=" + this.aLj + '}';
        }
    }
}
