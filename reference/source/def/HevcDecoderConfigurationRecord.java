/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmv
 * 原始类名 : HevcDecoderConfigurationRecord
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;

/* compiled from: HevcDecoderConfigurationRecord.java */
/* loaded from: classes3.dex */
public class HevcDecoderConfigurationRecord {
    int dyB;
    boolean dyC;
    int dyD;
    long dyE;
    long dyF;
    int dyG;
    int dyH;
    int dyI;
    int dyM;
    int dyN;
    int dyO;
    boolean dyP;
    boolean dyR;
    boolean dyS;
    boolean dyT;
    boolean dyU;
    int dyj;
    int dyn;
    int dyr;
    int dys;
    int dyt;
    int aOd = 15;
    int bhN = 63;
    int dyJ = 63;
    int dyK = 31;
    int dyL = 31;
    List<a> dyQ = new ArrayList();

    public void H(ByteBuffer byteBuffer) {
        this.dyj = sm.r(byteBuffer);
        int r = sm.r(byteBuffer);
        this.dyB = (r & 192) >> 6;
        this.dyC = (r & 32) > 0;
        this.dyD = r & 31;
        this.dyE = sm.n(byteBuffer);
        this.dyF = sm.z(byteBuffer);
        this.dyR = ((this.dyF >> 44) & 8) > 0;
        this.dyS = ((this.dyF >> 44) & 4) > 0;
        this.dyT = ((this.dyF >> 44) & 2) > 0;
        this.dyU = ((this.dyF >> 44) & 1) > 0;
        this.dyF &= 140737488355327L;
        this.dyG = sm.r(byteBuffer);
        int p = sm.p(byteBuffer);
        this.aOd = (61440 & p) >> 12;
        this.dyH = p & 4095;
        int r2 = sm.r(byteBuffer);
        this.bhN = (r2 & TinkerReport.KEY_LOADED_EXCEPTION_DEX) >> 2;
        this.dyI = r2 & 3;
        int r3 = sm.r(byteBuffer);
        this.dyJ = (r3 & TinkerReport.KEY_LOADED_EXCEPTION_DEX) >> 2;
        this.dyr = r3 & 3;
        int r4 = sm.r(byteBuffer);
        this.dyK = (r4 & 248) >> 3;
        this.dys = r4 & 7;
        int r5 = sm.r(byteBuffer);
        this.dyL = (r5 & 248) >> 3;
        this.dyt = r5 & 7;
        this.dyM = sm.p(byteBuffer);
        int r6 = sm.r(byteBuffer);
        this.dyN = (r6 & 192) >> 6;
        this.dyO = (r6 & 56) >> 3;
        this.dyP = (r6 & 4) > 0;
        this.dyn = r6 & 3;
        int r7 = sm.r(byteBuffer);
        this.dyQ = new ArrayList();
        for (int i = 0; i < r7; i++) {
            a aVar = new R();
            int r8 = sm.r(byteBuffer);
            aVar.dyV = (r8 & 128) > 0;
            aVar.dyW = (r8 & 64) > 0;
            aVar.dyX = r8 & 63;
            int p2 = sm.p(byteBuffer);
            aVar.dyY = new ArrayList();
            for (int i2 = 0; i2 < p2; i2++) {
                byte[] bArr = new byte[sm.p(byteBuffer)];
                byteBuffer.get(bArr);
                aVar.dyY.add(bArr);
            }
            this.dyQ.add(aVar);
        }
    }

    public void ah(ByteBuffer byteBuffer) {
        so.f(byteBuffer, this.dyj);
        so.f(byteBuffer, (this.dyB << 6) + (this.dyC ? 32 : 0) + this.dyD);
        so.b(byteBuffer, this.dyE);
        long j = this.dyF;
        if (this.dyR) {
            j |= 140737488355328L;
        }
        if (this.dyS) {
            j |= 70368744177664L;
        }
        if (this.dyT) {
            j |= 35184372088832L;
        }
        if (this.dyU) {
            j |= 17592186044416L;
        }
        so.d(byteBuffer, j);
        so.f(byteBuffer, this.dyG);
        so.d(byteBuffer, (this.aOd << 12) + this.dyH);
        so.f(byteBuffer, (this.bhN << 2) + this.dyI);
        so.f(byteBuffer, (this.dyJ << 2) + this.dyr);
        so.f(byteBuffer, (this.dyK << 3) + this.dys);
        so.f(byteBuffer, (this.dyL << 3) + this.dyt);
        so.d(byteBuffer, this.dyM);
        so.f(byteBuffer, (this.dyN << 6) + (this.dyO << 3) + (this.dyP ? 4 : 0) + this.dyn);
        so.f(byteBuffer, this.dyQ.size());
        for (a aVar : this.dyQ) {
            so.f(byteBuffer, (aVar.dyV ? 128 : 0) + (aVar.dyW ? 64 : 0) + aVar.dyX);
            so.d(byteBuffer, aVar.dyY.size());
            for (byte[] bArr : aVar.dyY) {
                so.d(byteBuffer, bArr.length);
                byteBuffer.put(bArr);
            }
        }
    }

    public int getSize() {
        Iterator<a> it = this.dyQ.iterator();
        int i = 23;
        while (it.hasNext()) {
            i += 3;
            Iterator<byte[]> it2 = it.next().dyY.iterator();
            while (it2.hasNext()) {
                i = i + 2 + it2.next().length;
            }
        }
        return i;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        bmv bmvVar = (bmv) obj;
        if (this.dyM == bmvVar.dyM && this.dyt == bmvVar.dyt && this.dys == bmvVar.dys && this.dyr == bmvVar.dyr && this.dyj == bmvVar.dyj && this.dyN == bmvVar.dyN && this.dyF == bmvVar.dyF && this.dyG == bmvVar.dyG && this.dyE == bmvVar.dyE && this.dyD == bmvVar.dyD && this.dyB == bmvVar.dyB && this.dyC == bmvVar.dyC && this.dyn == bmvVar.dyn && this.dyH == bmvVar.dyH && this.dyO == bmvVar.dyO && this.dyI == bmvVar.dyI && this.aOd == bmvVar.aOd && this.bhN == bmvVar.bhN && this.dyJ == bmvVar.dyJ && this.dyK == bmvVar.dyK && this.dyL == bmvVar.dyL && this.dyP == bmvVar.dyP) {
            return this.dyQ == null ? bmvVar.dyQ == null : this.dyQ.equals(bmvVar.dyQ);
        }
        return false;
    }

    public int hashCode() {
        return (((((((((((((((((((((((((((((((((((((((((((this.dyj * 31) + this.dyB) * 31) + (this.dyC ? 1 : 0)) * 31) + this.dyD) * 31) + ((int) (this.dyE ^ (this.dyE >>> 32)))) * 31) + ((int) (this.dyF ^ (this.dyF >>> 32)))) * 31) + this.dyG) * 31) + this.aOd) * 31) + this.dyH) * 31) + this.bhN) * 31) + this.dyI) * 31) + this.dyJ) * 31) + this.dyr) * 31) + this.dyK) * 31) + this.dys) * 31) + this.dyL) * 31) + this.dyt) * 31) + this.dyM) * 31) + this.dyN) * 31) + this.dyO) * 31) + (this.dyP ? 1 : 0)) * 31) + this.dyn) * 31) + (this.dyQ != null ? this.dyQ.hashCode() : 0);
    }

    public String toString() {
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        StringBuilder sb = new StringBuilder("HEVCDecoderConfigurationRecord{configurationVersion=");
        sb.append(this.dyj);
        sb.append(", general_profile_space=");
        sb.append(this.dyB);
        sb.append(", general_tier_flag=");
        sb.append(this.dyC);
        sb.append(", general_profile_idc=");
        sb.append(this.dyD);
        sb.append(", general_profile_compatibility_flags=");
        sb.append(this.dyE);
        sb.append(", general_constraint_indicator_flags=");
        sb.append(this.dyF);
        sb.append(", general_level_idc=");
        sb.append(this.dyG);
        if (this.aOd != 15) {
            str = ", reserved1=" + this.aOd;
        } else {
            str = "";
        }
        sb.append(str);
        sb.append(", min_spatial_segmentation_idc=");
        sb.append(this.dyH);
        if (this.bhN != 63) {
            str2 = ", reserved2=" + this.bhN;
        } else {
            str2 = "";
        }
        sb.append(str2);
        sb.append(", parallelismType=");
        sb.append(this.dyI);
        if (this.dyJ != 63) {
            str3 = ", reserved3=" + this.dyJ;
        } else {
            str3 = "";
        }
        sb.append(str3);
        sb.append(", chromaFormat=");
        sb.append(this.dyr);
        if (this.dyK != 31) {
            str4 = ", reserved4=" + this.dyK;
        } else {
            str4 = "";
        }
        sb.append(str4);
        sb.append(", bitDepthLumaMinus8=");
        sb.append(this.dys);
        if (this.dyL != 31) {
            str5 = ", reserved5=" + this.dyL;
        } else {
            str5 = "";
        }
        sb.append(str5);
        sb.append(", bitDepthChromaMinus8=");
        sb.append(this.dyt);
        sb.append(", avgFrameRate=");
        sb.append(this.dyM);
        sb.append(", constantFrameRate=");
        sb.append(this.dyN);
        sb.append(", numTemporalLayers=");
        sb.append(this.dyO);
        sb.append(", temporalIdNested=");
        sb.append(this.dyP);
        sb.append(", lengthSizeMinusOne=");
        sb.append(this.dyn);
        sb.append(", arrays=");
        sb.append(this.dyQ);
        sb.append('}');
        return sb.toString();
    }

    public int aDw() {
        return this.dyj;
    }

    public void pC(int i) {
        this.dyj = i;
    }

    public int aDJ() {
        return this.dyB;
    }

    public void pK(int i) {
        this.dyB = i;
    }

    public boolean aDK() {
        return this.dyC;
    }

    public void fK(boolean z) {
        this.dyC = z;
    }

    public int aDL() {
        return this.dyD;
    }

    public void pL(int i) {
        this.dyD = i;
    }

    public long aDM() {
        return this.dyE;
    }

    public void cV(long j) {
        this.dyE = j;
    }

    public long aDN() {
        return this.dyF;
    }

    public void cW(long j) {
        this.dyF = j;
    }

    public int aDO() {
        return this.dyG;
    }

    public void pM(int i) {
        this.dyG = i;
    }

    public int aDP() {
        return this.dyH;
    }

    public void pN(int i) {
        this.dyH = i;
    }

    public int aDQ() {
        return this.dyI;
    }

    public void pO(int i) {
        this.dyI = i;
    }

    public int aDC() {
        return this.dyr;
    }

    public void pH(int i) {
        this.dyr = i;
    }

    public int aDD() {
        return this.dys;
    }

    public void pI(int i) {
        this.dys = i;
    }

    public int aDE() {
        return this.dyt;
    }

    public void pJ(int i) {
        this.dyt = i;
    }

    public int aDR() {
        return this.dyM;
    }

    public void pP(int i) {
        this.dyM = i;
    }

    public int aDS() {
        return this.dyO;
    }

    public void pQ(int i) {
        this.dyO = i;
    }

    public int Mn() {
        return this.dyn;
    }

    public void pG(int i) {
        this.dyn = i;
    }

    public boolean aDT() {
        return this.dyP;
    }

    public void fL(boolean z) {
        this.dyP = z;
    }

    public int aDU() {
        return this.dyN;
    }

    public void pR(int i) {
        this.dyN = i;
    }

    public List<a> KB() {
        return this.dyQ;
    }

    public void bL(List<a> list) {
        this.dyQ = list;
    }

    public boolean aDV() {
        return this.dyR;
    }

    public void fM(boolean z) {
        this.dyR = z;
    }

    public boolean aDW() {
        return this.dyS;
    }

    public void fN(boolean z) {
        this.dyS = z;
    }

    public boolean aDX() {
        return this.dyT;
    }

    public void fO(boolean z) {
        this.dyT = z;
    }

    public boolean aDY() {
        return this.dyU;
    }

    public void fP(boolean z) {
        this.dyU = z;
    }

    /* compiled from: HevcDecoderConfigurationRecord.java */
    public static class R {
        public boolean dyV;
        public boolean dyW;
        public int dyX;
        public List<byte[]> dyY;

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            if (this.dyV != aVar.dyV || this.dyX != aVar.dyX || this.dyW != aVar.dyW) {
                return false;
            }
            ListIterator<byte[]> listIterator = this.dyY.listIterator();
            ListIterator<byte[]> listIterator2 = aVar.dyY.listIterator();
            while (listIterator.hasNext() && listIterator2.hasNext()) {
                byte[] next = listIterator.next();
                byte[] next2 = listIterator2.next();
                if (next == null) {
                    if (next2 != null) {
                        return false;
                    }
                } else if (!Arrays.equals(next, next2)) {
                    return false;
                }
            }
            return (listIterator.hasNext() || listIterator2.hasNext()) ? false : true;
        }

        public int hashCode() {
            return ((((((this.dyV ? 1 : 0) * 31) + (this.dyW ? 1 : 0)) * 31) + this.dyX) * 31) + (this.dyY != null ? this.dyY.hashCode() : 0);
        }

        public String toString() {
            return "Array{nal_unit_type=" + this.dyX + ", reserved=" + this.dyW + ", array_completeness=" + this.dyV + ", num_nals=" + this.dyY.size() + '}';
        }
    }
}
