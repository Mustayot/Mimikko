/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aaz
 * 原始类名 : CencMp4TrackImplImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aaz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.CencSampleAuxiliaryDataFormat;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;

/* compiled from: CencMp4TrackImplImpl.java */
/* loaded from: classes3.dex */
public class CencMp4TrackImplImpl extends Mp4TrackImpl implements com.googlecode.mp4parser.authoring.tracks.h {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private List<bni> baD;
    private UUID baE;

    @Override // com.googlecode.mp4parser.authoring.tracks.h
    public boolean JQ() {
        return false;
    }

    public aaz(String str, ux uxVar, sl... slVarArr) throws IOException {
        super(str, uxVar, slVarArr);
        long j;
        int i;
        tb tbVar;
        long j2;
        int i2;
        this.baD = new ArrayList();
        long DK = uxVar.DI().DK();
        if (uxVar.BV().G(vo.class).size() > 0) {
            Iterator it = ((sv) uxVar.BV()).BV().G(vq.class).iterator();
            while (it.hasNext()) {
                vq vqVar = (vq) it.next();
                Iterator it2 = vqVar.G(vy.class).iterator();
                while (it2.hasNext()) {
                    vy vyVar = (vy) it2.next();
                    if (vyVar.EA().DK() == DK) {
                        bnk bnkVar = (bnk) ahf.a((aam) uxVar, "mdia[0]/minf[0]/stbl[0]/stsd[0]/enc.[0]/sinf[0]/schi[0]/tenc[0]");
                        this.baE = bnkVar.KU();
                        if (vyVar.EA().EB()) {
                            tbVar = ((sv) uxVar.BV()).BV();
                            j2 = vyVar.EA().EG();
                        } else {
                            tbVar = vqVar;
                            j2 = 0;
                        }
                        a JU = new R(vyVar).JU();
                        bmq JT = JU.JT();
                        bmr JS = JU.JS();
                        long[] aDs = JT.aDs();
                        List G = vyVar.G(wb.class);
                        int i3 = 0;
                        int i4 = 0;
                        while (i3 < aDs.length) {
                            int size = ((wb) G.get(i3)).Cg().size();
                            long j3 = aDs[i3];
                            long j4 = DK;
                            Iterator it3 = it;
                            long[] jArr = aDs;
                            int i5 = i4;
                            long j5 = 0;
                            while (true) {
                                i2 = i4 + size;
                                if (i5 >= i2) {
                                    break;
                                }
                                j5 += JS.pz(i5);
                                i5++;
                                G = G;
                            }
                            List list = G;
                            ByteBuffer k = tbVar.k(j2 + j3, j5);
                            int i6 = i4;
                            while (i6 < i2) {
                                this.baD.add(a(bnkVar.KT(), k, JS.pz(i6)));
                                i6++;
                                vqVar = vqVar;
                                it2 = it2;
                            }
                            i3++;
                            i4 = i2;
                            DK = j4;
                            it = it3;
                            aDs = jArr;
                            G = list;
                        }
                    }
                }
            }
            return;
        }
        bnk bnkVar2 = (bnk) ahf.a((aam) uxVar, "mdia[0]/minf[0]/stbl[0]/stsd[0]/enc.[0]/sinf[0]/schi[0]/tenc[0]");
        this.baE = bnkVar2.KU();
        sx sxVar = (sx) ahf.a((aam) uxVar, "mdia[0]/minf[0]/stbl[0]/stco[0]");
        long[] dE = uxVar.CF().Dm().dE((sxVar == null ? (sx) ahf.a((aam) uxVar, "mdia[0]/minf[0]/stbl[0]/co64[0]") : sxVar).BX().length);
        a JU2 = new R((tb) ahf.a((aam) uxVar, "mdia[0]/minf[0]/stbl[0]")).JU();
        bmq bmqVar = JU2.baH;
        bmr bmrVar = JU2.baG;
        tb BV = ((tz) uxVar.BV()).BV();
        if (bmqVar.aDs().length == 1) {
            long j6 = bmqVar.aDs()[0];
            if (bmrVar.aDt() > 0) {
                i = (bmrVar.aDv() * bmrVar.aDt()) + 0;
            } else {
                int i7 = 0;
                for (int i8 = 0; i8 < bmrVar.aDv(); i8++) {
                    i7 += bmrVar.aDu()[i8];
                }
                i = i7;
            }
            ByteBuffer k2 = BV.k(j6, i);
            for (int i9 = 0; i9 < bmrVar.aDv(); i9++) {
                this.baD.add(a(bnkVar2.KT(), k2, bmrVar.pz(i9)));
            }
            return;
        }
        if (bmqVar.aDs().length == dE.length) {
            int i10 = 0;
            for (int i11 = 0; i11 < dE.length; i11++) {
                long j7 = bmqVar.aDs()[i11];
                if (bmrVar.aDt() > 0) {
                    j = (bmrVar.aDv() * dE[i11]) + 0;
                } else {
                    j = 0;
                    for (int i12 = 0; i12 < dE[i11]; i12++) {
                        j += bmrVar.pz(i10 + i12);
                    }
                }
                ByteBuffer k3 = BV.k(j7, j);
                for (int i13 = 0; i13 < dE[i11]; i13++) {
                    this.baD.add(a(bnkVar2.KT(), k3, bmrVar.pz(i10 + i13)));
                }
                i10 = (int) (i10 + dE[i11]);
            }
            return;
        }
        throw new RuntimeException("Number of saio offsets must be either 1 or number of chunks");
    }

    private bni a(int i, ByteBuffer byteBuffer, long j) {
        bni bniVar = new CencSampleAuxiliaryDataFormat();
        if (j > 0) {
            bniVar.iv = new byte[i];
            byteBuffer.get(bniVar.iv);
            if (j > i) {
                bniVar.dzD = new CencSampleAuxiliaryDataFormat.j[sm.p(byteBuffer)];
                for (int i2 = 0; i2 < bniVar.dzD.length; i2++) {
                    bniVar.dzD[i2] = bniVar.o(sm.p(byteBuffer), sm.n(byteBuffer));
                }
            }
        }
        return bniVar;
    }

    @Override // com.googlecode.mp4parser.authoring.tracks.h
    public UUID JP() {
        return this.baE;
    }

    @Override // com.googlecode.mp4parser.authoring.tracks.h
    public List<bni> JR() {
        return this.baD;
    }

    public String toString() {
        return "CencMp4TrackImpl{handler='" + getHandler() + "'}";
    }

    @Override // def.aay, def.abf
    public String getName() {
        return "enc(" + super.getName() + ")";
    }

    /* compiled from: CencMp4TrackImplImpl.java */
    private class R {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private tb baF;
        private bmr baG;
        private bmq baH;

        public a(tb tbVar) {
            this.baF = tbVar;
        }

        public bmr JS() {
            return this.baG;
        }

        public bmq JT() {
            return this.baH;
        }

        public a JU() {
            List G = this.baF.G(bmr.class);
            List G2 = this.baF.G(bmq.class);
            this.baG = null;
            this.baH = null;
            for (int i = 0; i < G.size(); i++) {
                if ((this.baG == null && ((bmr) G.get(i)).aDq() == null) || "cenc".equals(((bmr) G.get(i)).aDq())) {
                    this.baG = (bmr) G.get(i);
                } else if (this.baG != null && this.baG.aDq() == null && "cenc".equals(((bmr) G.get(i)).aDq())) {
                    this.baG = (bmr) G.get(i);
                } else {
                    throw new RuntimeException("Are there two cenc labeled saiz?");
                }
                if ((this.baH == null && ((bmq) G2.get(i)).aDq() == null) || "cenc".equals(((bmq) G2.get(i)).aDq())) {
                    this.baH = (bmq) G2.get(i);
                } else if (this.baH != null && this.baH.aDq() == null && "cenc".equals(((bmq) G2.get(i)).aDq())) {
                    this.baH = (bmq) G2.get(i);
                } else {
                    throw new RuntimeException("Are there two cenc labeled saio?");
                }
            }
            return this;
        }
    }
}
