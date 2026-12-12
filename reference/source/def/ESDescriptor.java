/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afa
 * 原始类名 : ESDescriptor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Logger;

/* compiled from: ESDescriptor.java */
@aez(Nb = {3})
/* loaded from: classes3.dex */
public class ESDescriptor extends BaseDescriptor {
    private static Logger bjE = Logger.getLogger(afa.class.getName());
    int blc;
    int bld;
    int ble;
    int blf;
    int blg;
    String bli;
    int blj;
    int blk;
    int bll;
    aex blm;
    afh bln;
    int blh = 0;
    List<aeu> blo = new ArrayList();

    @Override // def.aeu
    public void V(ByteBuffer byteBuffer) throws IOException {
        this.blc = sm.p(byteBuffer);
        int r = sm.r(byteBuffer);
        this.bld = r >>> 7;
        this.ble = (r >>> 6) & 1;
        this.blf = (r >>> 5) & 1;
        this.blg = r & 31;
        if (this.bld == 1) {
            this.blk = sm.p(byteBuffer);
        }
        if (this.ble == 1) {
            this.blh = sm.r(byteBuffer);
            this.bli = sm.a(byteBuffer, this.blh);
        }
        if (this.blf == 1) {
            this.bll = sm.p(byteBuffer);
        }
        int MS = MS() + 1 + 2 + 1 + (this.bld == 1 ? 2 : 0) + (this.ble == 1 ? this.blh + 1 : 0) + (this.blf == 1 ? 2 : 0);
        int position = byteBuffer.position();
        if (getSize() > MS + 2) {
            aeu f = aff.f(-1, byteBuffer);
            long position2 = byteBuffer.position() - position;
            Logger logger = bjE;
            StringBuilder sb = new StringBuilder();
            sb.append(f);
            sb.append(" - ESDescriptor1 read: ");
            sb.append(position2);
            sb.append(", size: ");
            sb.append(f != null ? Integer.valueOf(f.getSize()) : null);
            logger.finer(sb.toString());
            if (f != null) {
                int size = f.getSize();
                byteBuffer.position(position + size);
                MS += size;
            } else {
                MS = (int) (MS + position2);
            }
            if (f instanceof DecoderConfigDescriptor) {
                this.blm = (aex) f;
            }
        }
        int position3 = byteBuffer.position();
        if (getSize() > MS + 2) {
            aeu f2 = aff.f(-1, byteBuffer);
            long position4 = byteBuffer.position() - position3;
            Logger logger2 = bjE;
            StringBuilder sb2 = new StringBuilder();
            sb2.append(f2);
            sb2.append(" - ESDescriptor2 read: ");
            sb2.append(position4);
            sb2.append(", size: ");
            sb2.append(f2 != null ? Integer.valueOf(f2.getSize()) : null);
            logger2.finer(sb2.toString());
            if (f2 != null) {
                int size2 = f2.getSize();
                byteBuffer.position(position3 + size2);
                MS += size2;
            } else {
                MS = (int) (MS + position4);
            }
            if (f2 instanceof SLConfigDescriptor) {
                this.bln = (afh) f2;
            }
        } else {
            bjE.warning("SLConfigDescriptor is missing!");
        }
        while (getSize() - MS > 2) {
            int position5 = byteBuffer.position();
            aeu f3 = aff.f(-1, byteBuffer);
            long position6 = byteBuffer.position() - position5;
            Logger logger3 = bjE;
            StringBuilder sb3 = new StringBuilder();
            sb3.append(f3);
            sb3.append(" - ESDescriptor3 read: ");
            sb3.append(position6);
            sb3.append(", size: ");
            sb3.append(f3 != null ? Integer.valueOf(f3.getSize()) : null);
            logger3.finer(sb3.toString());
            if (f3 != null) {
                int size3 = f3.getSize();
                byteBuffer.position(position5 + size3);
                MS += size3;
            } else {
                MS = (int) (MS + position6);
            }
            this.blo.add(f3);
        }
    }

    public int ML() {
        int i = this.bld > 0 ? 7 : 5;
        if (this.ble > 0) {
            i += this.blh + 1;
        }
        if (this.blf > 0) {
            i += 2;
        }
        return i + this.blm.ML() + this.bln.ML();
    }

    public ByteBuffer MM() {
        ByteBuffer allocate = ByteBuffer.allocate(ML());
        so.f(allocate, 3);
        so.f(allocate, ML() - 2);
        so.d(allocate, this.blc);
        so.f(allocate, (this.bld << 7) | (this.ble << 6) | (this.blf << 5) | (this.blg & 31));
        if (this.bld > 0) {
            so.d(allocate, this.blk);
        }
        if (this.ble > 0) {
            so.f(allocate, this.blh);
            so.d(allocate, this.bli);
        }
        if (this.blf > 0) {
            so.d(allocate, this.bll);
        }
        ByteBuffer MM = this.blm.MM();
        ByteBuffer MM2 = this.bln.MM();
        allocate.put(MM.array());
        allocate.put(MM2.array());
        return allocate;
    }

    public aex Nd() {
        return this.blm;
    }

    public afh Ne() {
        return this.bln;
    }

    public void a(aex aexVar) {
        this.blm = aexVar;
    }

    public void a(afh afhVar) {
        this.bln = afhVar;
    }

    public List<aeu> Nf() {
        return this.blo;
    }

    public int Ng() {
        return this.bll;
    }

    public void gO(int i) {
        this.bll = i;
    }

    public int Nh() {
        return this.blc;
    }

    public void gP(int i) {
        this.blc = i;
    }

    public int Ni() {
        return this.bld;
    }

    public void gQ(int i) {
        this.bld = i;
    }

    public int Nj() {
        return this.ble;
    }

    public void gR(int i) {
        this.ble = i;
    }

    public int Nk() {
        return this.blf;
    }

    public void gS(int i) {
        this.blf = i;
    }

    public int Nl() {
        return this.blg;
    }

    public void gT(int i) {
        this.blg = i;
    }

    public int Nm() {
        return this.blh;
    }

    public void gU(int i) {
        this.blh = i;
    }

    public String Nn() {
        return this.bli;
    }

    public void cY(String str) {
        this.bli = str;
    }

    public int No() {
        return this.blj;
    }

    public void gV(int i) {
        this.blj = i;
    }

    public int Np() {
        return this.blk;
    }

    public void gW(int i) {
        this.blk = i;
    }

    @Override // def.aeu
    public String toString() {
        return "ESDescriptor{esId=" + this.blc + ", streamDependenceFlag=" + this.bld + ", URLFlag=" + this.ble + ", oCRstreamFlag=" + this.blf + ", streamPriority=" + this.blg + ", URLLength=" + this.blh + ", URLString='" + this.bli + "', remoteODFlag=" + this.blj + ", dependsOnEsId=" + this.blk + ", oCREsId=" + this.bll + ", decoderConfigDescriptor=" + this.blm + ", slConfigDescriptor=" + this.bln + '}';
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        afa afaVar = (afa) obj;
        if (this.ble != afaVar.ble || this.blh != afaVar.blh || this.blk != afaVar.blk || this.blc != afaVar.blc || this.bll != afaVar.bll || this.blf != afaVar.blf || this.blj != afaVar.blj || this.bld != afaVar.bld || this.blg != afaVar.blg) {
            return false;
        }
        if (this.bli == null ? afaVar.bli != null : !this.bli.equals(afaVar.bli)) {
            return false;
        }
        if (this.blm == null ? afaVar.blm != null : !this.blm.equals(afaVar.blm)) {
            return false;
        }
        if (this.blo == null ? afaVar.blo == null : this.blo.equals(afaVar.blo)) {
            return this.bln == null ? afaVar.bln == null : this.bln.equals(afaVar.bln);
        }
        return false;
    }

    public int hashCode() {
        return (((((((((((((((((((((((this.blc * 31) + this.bld) * 31) + this.ble) * 31) + this.blf) * 31) + this.blg) * 31) + this.blh) * 31) + (this.bli != null ? this.bli.hashCode() : 0)) * 31) + this.blj) * 31) + this.blk) * 31) + this.bll) * 31) + (this.blm != null ? this.blm.hashCode() : 0)) * 31) + (this.bln != null ? this.bln.hashCode() : 0)) * 31) + (this.blo != null ? this.blo.hashCode() : 0);
    }
}
