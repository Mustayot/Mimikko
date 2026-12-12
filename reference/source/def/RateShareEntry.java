/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afl
 * 原始类名 : RateShareEntry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.nio.ByteBuffer;
import java.util.LinkedList;
import java.util.List;

/* compiled from: RateShareEntry.java */
/* loaded from: classes3.dex */
public class RateShareEntry extends GroupEntry {
    public static final String TYPE = "rash";
    private List<a> aDZ = new LinkedList();
    private short blI;
    private short blJ;
    private int blK;
    private int blL;
    private short blM;

    @Override // def.afk
    public String getType() {
        return TYPE;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    @Override // def.afk
    public void H(ByteBuffer byteBuffer) {
        this.blI = byteBuffer.getShort();
        if (this.blI == 1) {
            this.blJ = byteBuffer.getShort();
        } else {
            short s = this.blI;
            while (true) {
                ?? r1 = s - 1;
                if (s <= 0) {
                    break;
                }
                this.aDZ.add(new R(agv.bA(sm.n(byteBuffer)), byteBuffer.getShort()));
                s = r1;
            }
        }
        this.blK = agv.bA(sm.n(byteBuffer));
        this.blL = agv.bA(sm.n(byteBuffer));
        this.blM = (short) sm.r(byteBuffer);
    }

    @Override // def.afk
    public ByteBuffer Ns() {
        ByteBuffer allocate = ByteBuffer.allocate(this.blI == 1 ? 13 : (this.blI * 6) + 11);
        allocate.putShort(this.blI);
        if (this.blI == 1) {
            allocate.putShort(this.blJ);
        } else {
            for (a aVar : this.aDZ) {
                allocate.putInt(aVar.NB());
                allocate.putShort(aVar.Nx());
            }
        }
        allocate.putInt(this.blK);
        allocate.putInt(this.blL);
        so.f(allocate, this.blM);
        allocate.rewind();
        return allocate;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        afl aflVar = (afl) obj;
        if (this.blM == aflVar.blM && this.blK == aflVar.blK && this.blL == aflVar.blL && this.blI == aflVar.blI && this.blJ == aflVar.blJ) {
            return this.aDZ == null ? aflVar.aDZ == null : this.aDZ.equals(aflVar.aDZ);
        }
        return false;
    }

    public int hashCode() {
        return (((((((((this.blI * 31) + this.blJ) * 31) + (this.aDZ != null ? this.aDZ.hashCode() : 0)) * 31) + this.blK) * 31) + this.blL) * 31) + this.blM;
    }

    public short Nw() {
        return this.blI;
    }

    public void i(short s) {
        this.blI = s;
    }

    public short Nx() {
        return this.blJ;
    }

    public void j(short s) {
        this.blJ = s;
    }

    public List<a> Cg() {
        return this.aDZ;
    }

    public void D(List<a> list) {
        this.aDZ = list;
    }

    public int Ny() {
        return this.blK;
    }

    public void gZ(int i) {
        this.blK = i;
    }

    public int Nz() {
        return this.blL;
    }

    public void ha(int i) {
        this.blL = i;
    }

    public short NA() {
        return this.blM;
    }

    public void k(short s) {
        this.blM = s;
    }

    /* compiled from: RateShareEntry.java */
    public static class R {
        short blJ;
        int blN;

        public a(int i, short s) {
            this.blN = i;
            this.blJ = s;
        }

        public String toString() {
            return "{availableBitrate=" + this.blN + ", targetRateShare=" + ((int) this.blJ) + '}';
        }

        public int NB() {
            return this.blN;
        }

        public void hb(int i) {
            this.blN = i;
        }

        public short Nx() {
            return this.blJ;
        }

        public void j(short s) {
            this.blJ = s;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            return this.blN == aVar.blN && this.blJ == aVar.blJ;
        }

        public int hashCode() {
            return (this.blN * 31) + this.blJ;
        }
    }
}
