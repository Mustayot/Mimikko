/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aet
 * 原始类名 : AudioSpecificConfig
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aet.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

/* compiled from: AudioSpecificConfig.java */
@aez(Nb = {5}, Nc = 64)
/* loaded from: classes3.dex */
public class AudioSpecificConfig extends BaseDescriptor {
    public static Map<Integer, Integer> bbP = new HashMap();
    public static Map<Integer, String> bjI = new HashMap();
    byte[] bjG;
    public a bjH;
    public int bjJ;
    public int bjK;
    public int bjL;
    public int bjM;
    public int bjN;
    public boolean bjO;
    public boolean bjP;
    public int bjQ;
    public int bjR;
    public int bjS;
    public int bjT;
    public int bjU;
    public int bjV;
    public int bjW;
    public int bjX;
    public int bjY;
    public int bjZ;
    public int bka;
    public int bkb;
    public int bkc;
    public int bkd;
    public int bke;
    public boolean bkf;
    public boolean bkg;
    public boolean bkh;
    public int bki;
    public boolean bkj;
    public int bkk;
    public int bkl;
    public int bkm;
    public int bkn;
    public int bko;
    public int bkp;
    public int bkq;
    public int bkr;
    public int bks;
    public int bkt;
    public int bku;
    public int bkv;
    public int bkw;
    public int bkx;
    public boolean bky;

    private int MK() {
        return 0;
    }

    static {
        bbP.put(0, 96000);
        bbP.put(1, 88200);
        bbP.put(2, 64000);
        bbP.put(3, 48000);
        bbP.put(4, 44100);
        bbP.put(5, 32000);
        bbP.put(6, 24000);
        bbP.put(7, 22050);
        bbP.put(8, 16000);
        bbP.put(9, 12000);
        bbP.put(10, 11025);
        bbP.put(11, 8000);
        bjI.put(1, "AAC main");
        bjI.put(2, "AAC LC");
        bjI.put(3, "AAC SSR");
        bjI.put(4, "AAC LTP");
        bjI.put(5, "SBR");
        bjI.put(6, "AAC Scalable");
        bjI.put(7, "TwinVQ");
        bjI.put(8, "CELP");
        bjI.put(9, "HVXC");
        bjI.put(10, "(reserved)");
        bjI.put(11, "(reserved)");
        bjI.put(12, "TTSI");
        bjI.put(13, "Main synthetic");
        bjI.put(14, "Wavetable synthesis");
        bjI.put(15, "General MIDI");
        bjI.put(16, "Algorithmic Synthesis and Audio FX");
        bjI.put(17, "ER AAC LC");
        bjI.put(18, "(reserved)");
        bjI.put(19, "ER AAC LTP");
        bjI.put(20, "ER AAC Scalable");
        bjI.put(21, "ER TwinVQ");
        bjI.put(22, "ER BSAC");
        bjI.put(23, "ER AAC LD");
        bjI.put(24, "ER CELP");
        bjI.put(25, "ER HVXC");
        bjI.put(26, "ER HILN");
        bjI.put(27, "ER Parametric");
        bjI.put(28, "SSC");
        bjI.put(29, "PS");
        bjI.put(30, "MPEG Surround");
        bjI.put(31, "(escape)");
        bjI.put(32, "Layer-1");
        bjI.put(33, "Layer-2");
        bjI.put(34, "Layer-3");
        bjI.put(35, "DST");
        bjI.put(36, "ALS");
        bjI.put(37, "SLS");
        bjI.put(38, "SLS non-core");
        bjI.put(39, "ER AAC ELD");
        bjI.put(40, "SMR Simple");
        bjI.put(41, "SMR Main");
    }

    @Override // def.aeu
    public void V(ByteBuffer byteBuffer) throws IOException {
        ByteBuffer slice = byteBuffer.slice();
        slice.limit(this.bkT);
        byteBuffer.position(byteBuffer.position() + this.bkT);
        this.bjG = new byte[this.bkT];
        slice.get(this.bjG);
        slice.rewind();
        aev aevVar = new BitReaderBuffer(slice);
        this.bjJ = a(aevVar);
        this.bjK = aevVar.gK(4);
        if (this.bjK == 15) {
            this.bjL = aevVar.gK(24);
        }
        this.bjM = aevVar.gK(4);
        if (this.bjJ == 5 || this.bjJ == 29) {
            this.bjN = 5;
            this.bjO = true;
            if (this.bjJ == 29) {
                this.bjP = true;
            }
            this.bjQ = aevVar.gK(4);
            if (this.bjQ == 15) {
                this.bjR = aevVar.gK(24);
            }
            this.bjJ = a(aevVar);
            if (this.bjJ == 22) {
                this.bjS = aevVar.gK(4);
            }
        } else {
            this.bjN = 0;
        }
        switch (this.bjJ) {
            case 1:
            case 2:
            case 3:
            case 4:
            case 6:
            case 7:
            case 17:
            case 19:
            case 20:
            case 21:
            case 22:
            case 23:
                a(this.bjK, this.bjM, this.bjJ, aevVar);
                break;
            case 8:
                throw new UnsupportedOperationException("can't parse CelpSpecificConfig yet");
            case 9:
                throw new UnsupportedOperationException("can't parse HvxcSpecificConfig yet");
            case 12:
                throw new UnsupportedOperationException("can't parse TTSSpecificConfig yet");
            case 13:
            case 14:
            case 15:
            case 16:
                throw new UnsupportedOperationException("can't parse StructuredAudioSpecificConfig yet");
            case 24:
                throw new UnsupportedOperationException("can't parse ErrorResilientCelpSpecificConfig yet");
            case 25:
                throw new UnsupportedOperationException("can't parse ErrorResilientHvxcSpecificConfig yet");
            case 26:
            case 27:
                b(this.bjK, this.bjM, this.bjJ, aevVar);
                break;
            case 28:
                throw new UnsupportedOperationException("can't parse SSCSpecificConfig yet");
            case 30:
                this.bjT = aevVar.gK(1);
                throw new UnsupportedOperationException("can't parse SpatialSpecificConfig yet");
            case 32:
            case 33:
            case 34:
                throw new UnsupportedOperationException("can't parse MPEG_1_2_SpecificConfig yet");
            case 35:
                throw new UnsupportedOperationException("can't parse DSTSpecificConfig yet");
            case 36:
                this.bjU = aevVar.gK(5);
                throw new UnsupportedOperationException("can't parse ALSSpecificConfig yet");
            case 37:
            case 38:
                throw new UnsupportedOperationException("can't parse SLSSpecificConfig yet");
            case 39:
                this.bjH = new R(this.bjM, aevVar);
                break;
            case 40:
            case 41:
                throw new UnsupportedOperationException("can't parse SymbolicMusicSpecificConfig yet");
        }
        int i = this.bjJ;
        if (i != 17 && i != 39) {
            switch (i) {
            }
            if (this.bjN != 5 || aevVar.MU() < 16) {
            }
            this.bjX = aevVar.gK(11);
            if (this.bjX == 695) {
                this.bjN = a(aevVar);
                if (this.bjN == 5) {
                    this.bjO = aevVar.IY();
                    if (this.bjO) {
                        this.bjQ = aevVar.gK(4);
                        if (this.bjQ == 15) {
                            this.bjR = aevVar.gK(24);
                        }
                        if (aevVar.MU() >= 12) {
                            this.bjX = aevVar.gK(11);
                            if (this.bjX == 1352) {
                                this.bjP = aevVar.IY();
                            }
                        }
                    }
                }
                if (this.bjN == 22) {
                    this.bjO = aevVar.IY();
                    if (this.bjO) {
                        this.bjQ = aevVar.gK(4);
                        if (this.bjQ == 15) {
                            this.bjR = aevVar.gK(24);
                        }
                    }
                    this.bjS = aevVar.gK(4);
                    return;
                }
                return;
            }
            return;
        }
        this.bjV = aevVar.gK(2);
        if (this.bjV == 2 || this.bjV == 3) {
            throw new UnsupportedOperationException("can't parse ErrorProtectionSpecificConfig yet");
        }
        if (this.bjV == 3) {
            this.bjW = aevVar.gK(1);
            if (this.bjW == 0) {
                throw new RuntimeException("not implemented");
            }
        }
        if (this.bjN != 5) {
        }
    }

    /* compiled from: AudioSpecificConfig.java */
    public class R {
        private static final int bkz = 0;
        public boolean bkA;
        public boolean bkB;
        public boolean bkC;
        public boolean bkD;
        public boolean bkf;
        public boolean bkg;
        public boolean bkh;

        public a(int i, aev aevVar) {
            int i2;
            this.bkA = aevVar.IY();
            this.bkf = aevVar.IY();
            this.bkg = aevVar.IY();
            this.bkh = aevVar.IY();
            this.bkB = aevVar.IY();
            if (this.bkB) {
                this.bkC = aevVar.IY();
                this.bkD = aevVar.IY();
                a(i, aevVar);
            }
            while (aevVar.gK(4) != 0) {
                int gK = aevVar.gK(4);
                if (gK == 15) {
                    i2 = aevVar.gK(8);
                    gK += i2;
                } else {
                    i2 = 0;
                }
                if (i2 == 255) {
                    gK += aevVar.gK(16);
                }
                for (int i3 = 0; i3 < gK; i3++) {
                    aevVar.gK(8);
                }
            }
        }

        public void a(int i, aev aevVar) {
            int i2;
            switch (i) {
                case 1:
                case 2:
                    i2 = 1;
                    break;
                case 3:
                    i2 = 2;
                    break;
                case 4:
                case 5:
                case 6:
                    i2 = 3;
                    break;
                case 7:
                    i2 = 4;
                    break;
                default:
                    i2 = 0;
                    break;
            }
            for (int i3 = 0; i3 < i2; i3++) {
                aet.this.new ArchTaskExecutor(aevVar);
            }
        }
    }

    /* compiled from: AudioSpecificConfig.java */
    public class ArchTaskExecutor {
        public boolean bkF;
        public int bkG;
        public int bkH;
        public int bkI;
        public int bkJ;
        public boolean bkK;
        public boolean bkL;
        public int bkM;
        public boolean bkN;
        public int bkO;
        public int bkP;
        public int bkQ;
        public boolean bkR;
        public boolean bkS;

        public b(aev aevVar) {
            this.bkF = aevVar.IY();
            this.bkG = aevVar.gK(4);
            this.bkH = aevVar.gK(4);
            this.bkI = aevVar.gK(3);
            this.bkJ = aevVar.gK(2);
            this.bkK = aevVar.IY();
            this.bkL = aevVar.IY();
            if (this.bkK) {
                this.bkM = aevVar.gK(2);
                this.bkN = aevVar.IY();
                this.bkO = aevVar.gK(2);
            }
            if (this.bkL) {
                this.bkP = aevVar.gK(2);
                this.bkQ = aevVar.gK(2);
                this.bkR = aevVar.IY();
            }
            this.bkS = aevVar.IY();
        }
    }

    public int ML() {
        if (this.bjJ == 2) {
            return MK() + 4;
        }
        throw new UnsupportedOperationException("can't serialize that yet");
    }

    public ByteBuffer MM() {
        ByteBuffer allocate = ByteBuffer.allocate(ML());
        so.f(allocate, 5);
        so.f(allocate, ML() - 2);
        aew aewVar = new BitWriterBuffer(allocate);
        aewVar.aS(this.bjJ, 5);
        aewVar.aS(this.bjK, 4);
        if (this.bjK == 15) {
            throw new UnsupportedOperationException("can't serialize that yet");
        }
        aewVar.aS(this.bjM, 4);
        return allocate;
    }

    private int a(aev aevVar) throws IOException {
        int gK = aevVar.gK(5);
        return gK == 31 ? aevVar.gK(6) + 32 : gK;
    }

    private void a(int i, int i2, int i3, aev aevVar) throws IOException {
        this.bjY = aevVar.gK(1);
        this.bjZ = aevVar.gK(1);
        if (this.bjZ == 1) {
            this.bka = aevVar.gK(14);
        }
        this.bkb = aevVar.gK(1);
        if (i2 == 0) {
            throw new UnsupportedOperationException("can't parse program_config_element yet");
        }
        if (i3 == 6 || i3 == 20) {
            this.bkc = aevVar.gK(3);
        }
        if (this.bkb == 1) {
            if (i3 == 22) {
                this.bkd = aevVar.gK(5);
                this.bke = aevVar.gK(11);
            }
            if (i3 == 17 || i3 == 19 || i3 == 20 || i3 == 23) {
                this.bkf = aevVar.IY();
                this.bkg = aevVar.IY();
                this.bkh = aevVar.IY();
            }
            this.bki = aevVar.gK(1);
        }
        this.bkj = true;
    }

    private void b(int i, int i2, int i3, aev aevVar) throws IOException {
        this.bkk = aevVar.gK(1);
        if (this.bkk == 1) {
            c(i, i2, i3, aevVar);
        } else {
            f(i, i2, i3, aevVar);
        }
    }

    private void c(int i, int i2, int i3, aev aevVar) throws IOException {
        this.bkl = aevVar.gK(2);
        if (this.bkl != 1) {
            d(i, i2, i3, aevVar);
        }
        if (this.bkl != 0) {
            e(i, i2, i3, aevVar);
        }
        this.bkm = aevVar.gK(1);
        this.bky = true;
    }

    private void d(int i, int i2, int i3, aev aevVar) throws IOException {
        this.bkn = aevVar.gK(1);
        this.bko = aevVar.gK(2);
        this.bkp = aevVar.gK(1);
        if (this.bkp == 1) {
            this.bkq = aevVar.gK(1);
        }
    }

    private void e(int i, int i2, int i3, aev aevVar) throws IOException {
        this.bkr = aevVar.gK(1);
        this.bks = aevVar.gK(8);
        this.bkt = aevVar.gK(4);
        this.bku = aevVar.gK(12);
        this.bkv = aevVar.gK(2);
    }

    private void f(int i, int i2, int i3, aev aevVar) throws IOException {
        this.bkw = aevVar.gK(1);
        if (this.bkw == 1) {
            this.bkx = aevVar.gK(2);
        }
    }

    public byte[] MN() {
        return this.bjG;
    }

    public int MO() {
        return this.bjJ;
    }

    public int MP() {
        return this.bjN;
    }

    public void gG(int i) {
        this.bjJ = i;
    }

    public void gH(int i) {
        this.bjK = i;
    }

    public void gI(int i) {
        this.bjL = i;
    }

    public void gJ(int i) {
        this.bjM = i;
    }

    @Override // def.aeu
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("AudioSpecificConfig");
        sb.append("{configBytes=");
        sb.append(sk.z(this.bjG));
        sb.append(", audioObjectType=");
        sb.append(this.bjJ);
        sb.append(" (");
        sb.append(bjI.get(Integer.valueOf(this.bjJ)));
        sb.append(")");
        sb.append(", samplingFrequencyIndex=");
        sb.append(this.bjK);
        sb.append(" (");
        sb.append(bbP.get(Integer.valueOf(this.bjK)));
        sb.append(")");
        sb.append(", samplingFrequency=");
        sb.append(this.bjL);
        sb.append(", channelConfiguration=");
        sb.append(this.bjM);
        if (this.bjN > 0) {
            sb.append(", extensionAudioObjectType=");
            sb.append(this.bjN);
            sb.append(" (");
            sb.append(bjI.get(Integer.valueOf(this.bjN)));
            sb.append(")");
            sb.append(", sbrPresentFlag=");
            sb.append(this.bjO);
            sb.append(", psPresentFlag=");
            sb.append(this.bjP);
            sb.append(", extensionSamplingFrequencyIndex=");
            sb.append(this.bjQ);
            sb.append(" (");
            sb.append(bbP.get(Integer.valueOf(this.bjQ)));
            sb.append(")");
            sb.append(", extensionSamplingFrequency=");
            sb.append(this.bjR);
            sb.append(", extensionChannelConfiguration=");
            sb.append(this.bjS);
        }
        sb.append(", syncExtensionType=");
        sb.append(this.bjX);
        if (this.bkj) {
            sb.append(", frameLengthFlag=");
            sb.append(this.bjY);
            sb.append(", dependsOnCoreCoder=");
            sb.append(this.bjZ);
            sb.append(", coreCoderDelay=");
            sb.append(this.bka);
            sb.append(", extensionFlag=");
            sb.append(this.bkb);
            sb.append(", layerNr=");
            sb.append(this.bkc);
            sb.append(", numOfSubFrame=");
            sb.append(this.bkd);
            sb.append(", layer_length=");
            sb.append(this.bke);
            sb.append(", aacSectionDataResilienceFlag=");
            sb.append(this.bkf);
            sb.append(", aacScalefactorDataResilienceFlag=");
            sb.append(this.bkg);
            sb.append(", aacSpectralDataResilienceFlag=");
            sb.append(this.bkh);
            sb.append(", extensionFlag3=");
            sb.append(this.bki);
        }
        if (this.bky) {
            sb.append(", isBaseLayer=");
            sb.append(this.bkk);
            sb.append(", paraMode=");
            sb.append(this.bkl);
            sb.append(", paraExtensionFlag=");
            sb.append(this.bkm);
            sb.append(", hvxcVarMode=");
            sb.append(this.bkn);
            sb.append(", hvxcRateMode=");
            sb.append(this.bko);
            sb.append(", erHvxcExtensionFlag=");
            sb.append(this.bkp);
            sb.append(", var_ScalableFlag=");
            sb.append(this.bkq);
            sb.append(", hilnQuantMode=");
            sb.append(this.bkr);
            sb.append(", hilnMaxNumLine=");
            sb.append(this.bks);
            sb.append(", hilnSampleRateCode=");
            sb.append(this.bkt);
            sb.append(", hilnFrameLength=");
            sb.append(this.bku);
            sb.append(", hilnContMode=");
            sb.append(this.bkv);
            sb.append(", hilnEnhaLayer=");
            sb.append(this.bkw);
            sb.append(", hilnEnhaQuantMode=");
            sb.append(this.bkx);
        }
        sb.append('}');
        return sb.toString();
    }

    public int MQ() {
        return this.bjK == 15 ? this.bjL : bbP.get(Integer.valueOf(this.bjK)).intValue();
    }

    public int getChannelConfiguration() {
        return this.bjM;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        aet aetVar = (aet) obj;
        return this.bkg == aetVar.bkg && this.bkf == aetVar.bkf && this.bkh == aetVar.bkh && this.bjJ == aetVar.bjJ && this.bjM == aetVar.bjM && this.bka == aetVar.bka && this.bjZ == aetVar.bjZ && this.bjW == aetVar.bjW && this.bjV == aetVar.bjV && this.bkp == aetVar.bkp && this.bjN == aetVar.bjN && this.bjS == aetVar.bjS && this.bkb == aetVar.bkb && this.bki == aetVar.bki && this.bjR == aetVar.bjR && this.bjQ == aetVar.bjQ && this.bjU == aetVar.bjU && this.bjY == aetVar.bjY && this.bkj == aetVar.bkj && this.bkv == aetVar.bkv && this.bkw == aetVar.bkw && this.bkx == aetVar.bkx && this.bku == aetVar.bku && this.bks == aetVar.bks && this.bkr == aetVar.bkr && this.bkt == aetVar.bkt && this.bko == aetVar.bko && this.bkn == aetVar.bkn && this.bkk == aetVar.bkk && this.bkc == aetVar.bkc && this.bke == aetVar.bke && this.bkd == aetVar.bkd && this.bkm == aetVar.bkm && this.bkl == aetVar.bkl && this.bky == aetVar.bky && this.bjP == aetVar.bjP && this.bjT == aetVar.bjT && this.bjL == aetVar.bjL && this.bjK == aetVar.bjK && this.bjO == aetVar.bjO && this.bjX == aetVar.bjX && this.bkq == aetVar.bkq && Arrays.equals(this.bjG, aetVar.bjG);
    }

    public int hashCode() {
        return ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((this.bjG != null ? Arrays.hashCode(this.bjG) : 0) * 31) + this.bjJ) * 31) + this.bjK) * 31) + this.bjL) * 31) + this.bjM) * 31) + this.bjN) * 31) + (this.bjO ? 1 : 0)) * 31) + (this.bjP ? 1 : 0)) * 31) + this.bjQ) * 31) + this.bjR) * 31) + this.bjS) * 31) + this.bjT) * 31) + this.bjU) * 31) + this.bjV) * 31) + this.bjW) * 31) + this.bjX) * 31) + this.bjY) * 31) + this.bjZ) * 31) + this.bka) * 31) + this.bkb) * 31) + this.bkc) * 31) + this.bkd) * 31) + this.bke) * 31) + (this.bkf ? 1 : 0)) * 31) + (this.bkg ? 1 : 0)) * 31) + (this.bkh ? 1 : 0)) * 31) + this.bki) * 31) + (this.bkj ? 1 : 0)) * 31) + this.bkk) * 31) + this.bkl) * 31) + this.bkm) * 31) + this.bkn) * 31) + this.bko) * 31) + this.bkp) * 31) + this.bkq) * 31) + this.bkr) * 31) + this.bks) * 31) + this.bkt) * 31) + this.bku) * 31) + this.bkv) * 31) + this.bkw) * 31) + this.bkx) * 31) + (this.bky ? 1 : 0);
    }
}
