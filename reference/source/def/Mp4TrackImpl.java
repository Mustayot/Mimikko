/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.abc
 * 原始类名 : Mp4TrackImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/abc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.SampleToGroupBox;
import def.CompositionTimeToSample;
import def.EditListBox;
import def.SampleDependencyTypeBox;
import def.SubSampleInformationBox;
import def.TimeToSampleBox;
import def.TrackRunBox;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;

/* compiled from: Mp4TrackImpl.java */
/* loaded from: classes3.dex */
public class Mp4TrackImpl extends AbstractTrack {
    private List<abd> aNE;
    ux baM;
    sl[] baN;
    private uk baO;
    private long[] baP;
    private List<ta.a> baQ;
    private long[] baR;
    private List<uj.a> baS;
    private abg baT;
    private us baU;
    private String handler;

    public abc(String str, ux uxVar, sl... slVarArr) {
        super(str);
        Iterator it;
        long j;
        Iterator it2;
        Iterator it3;
        Iterator it4;
        ArrayList arrayList;
        Iterator it5;
        boolean z;
        vu Ex;
        int i = 0;
        this.baR = new long[0];
        this.baT = new TrackMetaData();
        this.baU = null;
        long DK = uxVar.DI().DK();
        this.aNE = new SampleList(uxVar, slVarArr);
        um CF = uxVar.DJ().CA().CF();
        this.handler = uxVar.DJ().CC().Cp();
        ArrayList arrayList2 = new ArrayList();
        this.baQ = new ArrayList();
        this.baS = new ArrayList();
        arrayList2.addAll(CF.Do().Cg());
        if (CF.Dq() != null) {
            this.baQ.addAll(CF.Dq().Cg());
        }
        if (CF.Dr() != null) {
            this.baS.addAll(CF.Dr().Cg());
        }
        if (CF.Dp() != null) {
            this.baR = CF.Dp().DG();
        }
        this.baU = (us) ahf.a((aam) CF, us.TYPE);
        ArrayList arrayList3 = new ArrayList();
        arrayList3.addAll(((sv) uxVar.BV()).BV().G(vq.class));
        int length = slVarArr.length;
        int i2 = 0;
        while (i2 < length) {
            ArrayList arrayList4 = arrayList3;
            arrayList4.addAll(slVarArr[i2].G(vq.class));
            i2++;
            arrayList3 = arrayList4;
            DK = DK;
            i = 0;
        }
        this.baO = CF.Dk();
        List G = uxVar.BV().G(vo.class);
        if (G.size() > 0) {
            Iterator it6 = G.iterator();
            while (it6.hasNext()) {
                Iterator it7 = ((vo) it6.next()).G(vw.class).iterator();
                while (it7.hasNext()) {
                    vw vwVar = (vw) it7.next();
                    if (vwVar.DK() == DK) {
                        if (ahf.b(((sv) uxVar.BV()).BV(), "/moof/traf/subs").size() > 0) {
                            this.baU = new SubSampleInformationBox();
                        }
                        LinkedList linkedList = new LinkedList();
                        Iterator it8 = arrayList3.iterator();
                        long j2 = 1;
                        while (it8.hasNext()) {
                            Iterator it9 = ((vq) it8.next()).G(vy.class).iterator();
                            while (it9.hasNext()) {
                                vy vyVar = (vy) it9.next();
                                if (vyVar.EA().DK() == DK) {
                                    us usVar = (us) ahf.a((aam) vyVar, us.TYPE);
                                    if (usVar != null) {
                                        j = DK;
                                        it2 = it8;
                                        it3 = it9;
                                        long j3 = (j2 - 0) - 1;
                                        Iterator<us.a> it10 = usVar.Cg().iterator();
                                        while (it10.hasNext()) {
                                            us.a next = it10.next();
                                            us.a aVar = new SubSampleInformationBox.a();
                                            Iterator it11 = it6;
                                            Iterator<us.a> it12 = it10;
                                            aVar.DB().addAll(next.DB());
                                            if (j3 != 0) {
                                                aVar.aq(j3 + next.Dz());
                                                j3 = 0;
                                            } else {
                                                aVar.aq(next.Dz());
                                            }
                                            this.baU.Cg().add(aVar);
                                            it6 = it11;
                                            it10 = it12;
                                        }
                                        it = it6;
                                    } else {
                                        it = it6;
                                        j = DK;
                                        it2 = it8;
                                        it3 = it9;
                                    }
                                    Iterator it13 = vyVar.G(wb.class).iterator();
                                    while (it13.hasNext()) {
                                        wb wbVar = (wb) it13.next();
                                        vz EA = ((vy) wbVar.BV()).EA();
                                        int i3 = 1;
                                        boolean z2 = true;
                                        for (wb.a aVar2 : wbVar.Cg()) {
                                            if (wbVar.EV()) {
                                                if (arrayList2.size() != 0) {
                                                    it4 = it13;
                                                    if (((uv.a) arrayList2.get(arrayList2.size() - 1)).DH() == aVar2.Fa()) {
                                                        uv.a aVar3 = (uv.a) arrayList2.get(arrayList2.size() - i3);
                                                        arrayList = arrayList3;
                                                        it5 = it7;
                                                        z = z2;
                                                        aVar3.at(aVar3.getCount() + 1);
                                                    }
                                                } else {
                                                    it4 = it13;
                                                }
                                                arrayList = arrayList3;
                                                it5 = it7;
                                                z = z2;
                                                arrayList2.add(new TimeToSampleBox.a(1L, aVar2.Fa()));
                                            } else {
                                                it4 = it13;
                                                arrayList = arrayList3;
                                                it5 = it7;
                                                z = z2;
                                                if (EA.ED()) {
                                                    arrayList2.add(new TimeToSampleBox.a(1L, EA.Ev()));
                                                } else {
                                                    arrayList2.add(new TimeToSampleBox.a(1L, vwVar.Ev()));
                                                }
                                            }
                                            if (wbVar.EX()) {
                                                if (this.baQ.size() == 0 || this.baQ.get(this.baQ.size() - 1).getOffset() != aVar2.Fc()) {
                                                    this.baQ.add(new CompositionTimeToSample.a(1, agv.bA(aVar2.Fc())));
                                                } else {
                                                    ta.a aVar4 = this.baQ.get(this.baQ.size() - 1);
                                                    aVar4.setCount(aVar4.getCount() + 1);
                                                }
                                            }
                                            if (wbVar.EW()) {
                                                Ex = aVar2.Fb();
                                            } else if (z && wbVar.ET()) {
                                                Ex = wbVar.EZ();
                                            } else if (EA.EF()) {
                                                Ex = EA.Ex();
                                            } else {
                                                Ex = vwVar.Ex();
                                            }
                                            if (Ex != null && !Ex.Es()) {
                                                linkedList.add(Long.valueOf(j2));
                                            }
                                            j2++;
                                            it13 = it4;
                                            arrayList3 = arrayList;
                                            it7 = it5;
                                            i3 = 1;
                                            z2 = false;
                                        }
                                    }
                                    DK = j;
                                    it8 = it2;
                                    it9 = it3;
                                    it6 = it;
                                    i = 0;
                                }
                            }
                        }
                        long[] jArr = this.baR;
                        this.baR = new long[this.baR.length + linkedList.size()];
                        System.arraycopy(jArr, i, this.baR, i, jArr.length);
                        Iterator it14 = linkedList.iterator();
                        int length2 = jArr.length;
                        while (it14.hasNext()) {
                            this.baR[length2] = ((Long) it14.next()).longValue();
                            length2++;
                        }
                    }
                }
            }
            new ArrayList();
            new ArrayList();
            Iterator it15 = arrayList3.iterator();
            while (it15.hasNext()) {
                for (vy vyVar2 : ((vq) it15.next()).G(vy.class)) {
                    if (vyVar2.EA().DK() == DK) {
                        this.baC = a(ahf.b((tb) vyVar2, afn.TYPE), ahf.b((tb) vyVar2, afo.TYPE), this.baC);
                    }
                }
            }
        } else {
            this.baC = a(CF.G(afn.class), CF.G(afo.class), this.baC);
        }
        this.baP = uv.H(arrayList2);
        tw CB = uxVar.DJ().CB();
        uy DI = uxVar.DI();
        this.baT.av(DI.DK());
        this.baT.setCreationTime(CB.getCreationTime());
        this.baT.setLanguage(CB.getLanguage());
        this.baT.b(CB.CD());
        this.baT.ai(CB.CE());
        this.baT.m(DI.DM());
        this.baT.l(DI.cw());
        this.baT.dI(DI.getLayer());
        this.baT.a(DI.CK());
        tj tjVar = (tj) ahf.a((aam) uxVar, "edts/elst");
        ua uaVar = (ua) ahf.a((aam) uxVar, "../mvhd");
        if (tjVar != null) {
            for (Iterator<tj.a> it16 = tjVar.Cg().iterator(); it16.hasNext(); it16 = it16) {
                tj.a next2 = it16.next();
                List<aba> list = this.baB;
                long Ck = next2.Ck();
                long CE = CB.CE();
                double Cl = next2.Cl();
                double Cj = next2.Cj();
                tw twVar = CB;
                double CE2 = uaVar.CE();
                Double.isNaN(Cj);
                Double.isNaN(CE2);
                list.add(new Edit(Ck, CE, Cl, Cj / CE2));
                CB = twVar;
            }
        }
    }

    private Map<afk, long[]> a(List<afn> list, List<afo> list2, Map<afk, long[]> map) {
        for (afn afnVar : list) {
            boolean z = false;
            for (afo afoVar : list2) {
                if (afoVar.NF().equals(afnVar.NE().get(0).getType())) {
                    int i = 0;
                    for (afo.a aVar : afoVar.Cg()) {
                        if (aVar.NH() > 0) {
                            afk afkVar = afnVar.NE().get(aVar.NH() - 1);
                            long[] jArr = map.get(afkVar);
                            if (jArr == null) {
                                jArr = new long[0];
                            }
                            long[] jArr2 = new long[agv.bA(aVar.Di()) + jArr.length];
                            System.arraycopy(jArr, 0, jArr2, 0, jArr.length);
                            for (int i2 = 0; i2 < aVar.Di(); i2++) {
                                jArr2[jArr.length + i2] = i + i2;
                            }
                            map.put(afkVar, jArr2);
                        }
                        i = (int) (i + aVar.Di());
                    }
                    z = true;
                }
            }
            if (!z) {
                throw new RuntimeException("Could not find SampleToGroupBox for " + afnVar.NE().get(0).getType() + ".");
            }
        }
        return map;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        tb BV = this.baM.BV();
        if (BV instanceof BasicContainer) {
            ((aao) BV).close();
        }
        for (sl slVar : this.baN) {
            slVar.close();
        }
    }

    @Override // def.abf
    public List<abd> JY() {
        return this.aNE;
    }

    @Override // def.abf
    public synchronized long[] JZ() {
        return this.baP;
    }

    @Override // def.abf
    public uk Dk() {
        return this.baO;
    }

    @Override // def.aay, def.abf
    public List<ta.a> JJ() {
        return this.baQ;
    }

    @Override // def.aay, def.abf
    public long[] JK() {
        if (this.baR.length == this.aNE.size()) {
            return null;
        }
        return this.baR;
    }

    @Override // def.aay, def.abf
    public List<uj.a> JL() {
        return this.baS;
    }

    @Override // def.abf
    public abg Ka() {
        return this.baT;
    }

    @Override // def.abf
    public String getHandler() {
        return this.handler;
    }

    @Override // def.aay, def.abf
    public us JM() {
        return this.baU;
    }
}
