/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.abl
 * 原始类名 : FragmentedMp4Builder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/abl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.SampleToGroupBox;
import def.CompositionTimeToSample;
import def.EditListBox;
import def.SampleDependencyTypeBox;
import def.TrackRunBox;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.logging.Logger;

/* compiled from: FragmentedMp4Builder.java */
/* loaded from: classes3.dex */
public class FragmentedMp4Builder implements Mp4Builder {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final Logger aKc = Logger.getLogger(abl.class.getName());
    protected abk bbc;

    public Date getDate() {
        return new Date();
    }

    public sv e(abb abbVar) {
        LinkedList linkedList = new LinkedList();
        linkedList.add("isom");
        linkedList.add("iso2");
        linkedList.add(wl.aNK);
        return new FileTypeBox("isom", 0L, linkedList);
    }

    protected List<abf> a(List<abf> list, final int i, final Map<abf, long[]> map) {
        LinkedList linkedList = new LinkedList(list);
        Collections.sort(linkedList, new Comparator<abf>() { // from class: def.abl.1
            @Override // java.util.Comparator
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public int compare(abf abfVar, abf abfVar2) {
                long j = ((long[]) map.get(abfVar))[i];
                long j2 = ((long[]) map.get(abfVar2))[i];
                long[] JZ = abfVar.JZ();
                long[] JZ2 = abfVar2.JZ();
                long j3 = 0;
                for (int i2 = 1; i2 < j; i2++) {
                    j3 += JZ[i2 - 1];
                }
                long j4 = 0;
                for (int i3 = 1; i3 < j2; i3++) {
                    j4 += JZ2[i3 - 1];
                }
                double d = j3;
                double CE = abfVar.Ka().CE();
                Double.isNaN(d);
                Double.isNaN(CE);
                double d2 = d / CE;
                double d3 = j4;
                double CE2 = abfVar2.Ka().CE();
                Double.isNaN(d3);
                Double.isNaN(CE2);
                return (int) ((d2 - (d3 / CE2)) * 100.0d);
            }
        });
        return linkedList;
    }

    protected List<sv> f(abb abbVar) {
        List<sv> linkedList = new LinkedList<>();
        HashMap hashMap = new HashMap();
        int i = 0;
        for (abf abfVar : abbVar.JX()) {
            long[] b = this.bbc.b(abfVar);
            hashMap.put(abfVar, b);
            i = Math.max(i, b.length);
        }
        int i2 = 1;
        int i3 = 0;
        while (i3 < i) {
            int i4 = i2;
            for (abf abfVar2 : a(abbVar.JX(), i3, hashMap)) {
                i4 = a(linkedList, abfVar2, (long[]) hashMap.get(abfVar2), i3, i4);
            }
            i3++;
            i2 = i4;
        }
        return linkedList;
    }

    protected int a(List<sv> list, abf abfVar, long[] jArr, int i, int i2) {
        if (i >= jArr.length) {
            return i2;
        }
        long j = jArr[i];
        int i3 = i + 1;
        long size = i3 < jArr.length ? jArr[i3] : abfVar.JY().size() + 1;
        if (j == size) {
            return i2;
        }
        long j2 = size;
        list.add(d(j, j2, abfVar, i2));
        int i4 = i2 + 1;
        list.add(a(j, j2, abfVar, i2));
        return i4;
    }

    @Override // def.abm
    public tb a(abb abbVar) {
        aKc.fine("Creating movie " + abbVar);
        if (this.bbc == null) {
            abf abfVar = null;
            Iterator<abf> it = abbVar.JX().iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                abf next = it.next();
                if (next.getHandler().equals("vide")) {
                    abfVar = next;
                    break;
                }
            }
            this.bbc = new SyncSampleIntersectFinderImpl(abbVar, abfVar, -1);
        }
        aao aaoVar = new BasicContainer();
        aaoVar.b(e(abbVar));
        aaoVar.b(h(abbVar));
        Iterator<sv> it2 = f(abbVar).iterator();
        while (it2.hasNext()) {
            aaoVar.b(it2.next());
        }
        aaoVar.b(a(abbVar, aaoVar));
        return aaoVar;
    }

    /* compiled from: FragmentedMp4Builder.java */
    class R implements Box {
        tb aKR;
        long bbj = -1;
        private final /* synthetic */ long bbk;
        private final /* synthetic */ long bbl;
        private final /* synthetic */ abf bbm;
        private final /* synthetic */ int bbn;

        @Override // def.sv
        public void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        }

        @Override // def.sv
        public String getType() {
            return wc.TYPE;
        }

        a(long j, long j2, abf abfVar, int i) {
            this.bbk = j;
            this.bbl = j2;
            this.bbm = abfVar;
            this.bbn = i;
        }

        @Override // def.sv
        public tb BV() {
            return this.aKR;
        }

        @Override // def.sv
        public void a(tb tbVar) {
            this.aKR = tbVar;
        }

        @Override // def.sv
        public long BW() {
            throw new RuntimeException("Doesn't have any meaning for programmatically created boxes");
        }

        @Override // def.sv
        public long getSize() {
            if (this.bbj != -1) {
                return this.bbj;
            }
            long j = 8;
            Iterator<abd> it = abl.this.b(this.bbk, this.bbl, this.bbm, this.bbn).iterator();
            while (it.hasNext()) {
                j += it.next().getSize();
            }
            this.bbj = j;
            return j;
        }

        @Override // def.sv
        public void a(WritableByteChannel writableByteChannel) throws IOException {
            ByteBuffer allocate = ByteBuffer.allocate(8);
            so.b(allocate, agv.bA(getSize()));
            allocate.put(sl.bk(getType()));
            allocate.rewind();
            writableByteChannel.write(allocate);
            Iterator<abd> it = abl.this.b(this.bbk, this.bbl, this.bbm, this.bbn).iterator();
            while (it.hasNext()) {
                it.next().c(writableByteChannel);
            }
        }
    }

    protected sv a(long j, long j2, abf abfVar, int i) {
        return new R(j, j2, abfVar, i);
    }

    protected void a(long j, long j2, abf abfVar, int i, vy vyVar) {
        vz vzVar = new TrackFragmentHeaderBox();
        vzVar.a(new SampleFlags());
        vzVar.aC(-1L);
        vzVar.av(abfVar.Ka().DK());
        vzVar.bv(true);
        vyVar.b(vzVar);
    }

    protected void a(long j, long j2, abf abfVar, int i, vq vqVar) {
        vr vrVar = new MovieFragmentHeaderBox();
        vrVar.setSequenceNumber(i);
        vqVar.b(vrVar);
    }

    protected void b(long j, long j2, abf abfVar, int i, vq vqVar) {
        vy vyVar = new TrackFragmentBox();
        vqVar.b(vyVar);
        a(j, j2, abfVar, i, vyVar);
        a(j, abfVar, vyVar);
        b(j, j2, abfVar, i, vyVar);
        if (abfVar instanceof com.googlecode.mp4parser.authoring.tracks.h) {
            com.googlecode.mp4parser.authoring.tracks.h hVar = (com.googlecode.mp4parser.authoring.tracks.h) abfVar;
            c(j, j2, hVar, i, vyVar);
            a(j, j2, hVar, i, vyVar);
            b(j, j2, hVar, i, vyVar);
        }
        HashMap hashMap = new HashMap();
        for (Map.Entry<afk, long[]> entry : abfVar.JO().entrySet()) {
            String type = entry.getKey().getType();
            List list = (List) hashMap.get(type);
            if (list == null) {
                list = new ArrayList();
                hashMap.put(type, list);
            }
            list.add(entry.getKey());
        }
        Iterator it = hashMap.entrySet().iterator();
        while (it.hasNext()) {
            Map.Entry entry2 = (Map.Entry) it.next();
            afn afnVar = new SampleGroupDescriptionBox();
            String str = (String) entry2.getKey();
            afnVar.T((List) entry2.getValue());
            afo afoVar = new SampleToGroupBox();
            afoVar.cZ(str);
            long j3 = 1;
            afo.a aVar = null;
            for (int bA = agv.bA(j - 1); bA < agv.bA(j2 - j3); bA++) {
                int i2 = 0;
                int i3 = 0;
                while (i2 < ((List) entry2.getValue()).size()) {
                    Iterator it2 = it;
                    i3 = Arrays.binarySearch(abfVar.JO().get((afk) ((List) entry2.getValue()).get(i2)), (long) bA) >= 0 ? i2 + 1 : i3;
                    i2++;
                    it = it2;
                }
                if (aVar == null || aVar.NH() != i3) {
                    j3 = 1;
                    afo.a aVar2 = new SampleToGroupBox.a(1L, i3);
                    afoVar.Cg().add(aVar2);
                    aVar = aVar2;
                } else {
                    j3 = 1;
                    aVar.bu(aVar.Di() + 1);
                }
            }
            vyVar.b(afnVar);
            vyVar.b(afoVar);
        }
    }

    protected void a(long j, long j2, com.googlecode.mp4parser.authoring.tracks.h hVar, int i, vy vyVar) {
        aeo aeoVar = new SampleEncryptionBox();
        aeoVar.bR(hVar.JQ());
        aeoVar.D(hVar.JR().subList(agv.bA(j - 1), agv.bA(j2 - 1)));
        vyVar.b(aeoVar);
    }

    protected void b(long j, long j2, com.googlecode.mp4parser.authoring.tracks.h hVar, int i, vy vyVar) {
        sv next;
        bmq bmqVar = new SampleAuxiliaryInformationOffsetsBox();
        vyVar.b(bmqVar);
        bmqVar.lS("cenc");
        bmqVar.setFlags(1);
        long j3 = 8;
        Iterator<sv> it = vyVar.Ch().iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            sv next2 = it.next();
            if (next2 instanceof SampleEncryptionBox) {
                j3 += ((aeo) next2).KO();
                break;
            }
            j3 += next2.getSize();
        }
        long j4 = j3 + 16;
        Iterator<sv> it2 = ((vq) vyVar.BV()).Ch().iterator();
        while (it2.hasNext() && (next = it2.next()) != vyVar) {
            j4 += next.getSize();
        }
        bmqVar.i(new long[]{j4});
    }

    protected void c(long j, long j2, com.googlecode.mp4parser.authoring.tracks.h hVar, int i, vy vyVar) {
        uk Dk = hVar.Dk();
        bnk bnkVar = (bnk) ahf.a((aam) Dk, "enc.[0]/sinf[0]/schi[0]/tenc[0]");
        bmr bmrVar = new SampleAuxiliaryInformationSizesBox();
        bmrVar.lS("cenc");
        bmrVar.setFlags(1);
        if (hVar.JQ()) {
            short[] sArr = new short[agv.bA(j2 - j)];
            List<bni> subList = hVar.JR().subList(agv.bA(j - 1), agv.bA(j2 - 1));
            for (int i2 = 0; i2 < sArr.length; i2++) {
                sArr[i2] = (short) subList.get(i2).getSize();
            }
            bmrVar.c(sArr);
        } else {
            bmrVar.pA(bnkVar.KT());
            bmrVar.pB(agv.bA(j2 - j));
        }
        vyVar.b(bmrVar);
    }

    protected List<abd> b(long j, long j2, abf abfVar, int i) {
        return abfVar.JY().subList(agv.bA(j) - 1, agv.bA(j2) - 1);
    }

    protected long[] c(long j, long j2, abf abfVar, int i) {
        List<abd> b = b(j, j2, abfVar, i);
        long[] jArr = new long[b.size()];
        for (int i2 = 0; i2 < jArr.length; i2++) {
            jArr[i2] = b.get(i2).getSize();
        }
        return jArr;
    }

    protected void a(long j, abf abfVar, vy vyVar) {
        vx vxVar = new TrackFragmentBaseMediaDecodeTimeBox();
        vxVar.setVersion(1);
        long[] JZ = abfVar.JZ();
        long j2 = 0;
        for (int i = 1; i < j; i++) {
            j2 += JZ[i - 1];
        }
        vxVar.aB(j2);
        vyVar.b(vxVar);
    }

    protected void b(long j, long j2, abf abfVar, int i, vy vyVar) {
        boolean z;
        long j3;
        wb wbVar = new TrackRunBox();
        wbVar.setVersion(1);
        long[] c = c(j, j2, abfVar, i);
        wbVar.by(true);
        wbVar.bx(true);
        ArrayList arrayList = new ArrayList(agv.bA(j2 - j));
        List<ta.a> JJ = abfVar.JJ();
        ta.a[] aVarArr = (JJ == null || JJ.size() <= 0) ? null : (ta.a[]) JJ.toArray(new CompositionTimeToSample.a[JJ.size()]);
        long count = aVarArr != null ? aVarArr[0].getCount() : -1;
        wbVar.bA(count > 0);
        long j4 = count;
        int i2 = 0;
        for (long j5 = 1; j5 < j; j5++) {
            if (aVarArr != null) {
                j4--;
                j3 = 0;
                if (j4 == 0) {
                    if (aVarArr.length - i2 > 1) {
                        i2++;
                        j4 = aVarArr[i2].getCount();
                    }
                }
            } else {
                j3 = 0;
            }
        }
        boolean z2 = ((abfVar.JL() == null || abfVar.JL().isEmpty()) && (abfVar.JK() == null || abfVar.JK().length == 0)) ? false : true;
        wbVar.bz(z2);
        int i3 = 0;
        while (i3 < c.length) {
            wb.a aVar = new TrackRunBox.a();
            aVar.am(c[i3]);
            if (z2) {
                vu vuVar = new SampleFlags();
                if (abfVar.JL() != null && !abfVar.JL().isEmpty()) {
                    uj.a aVar2 = abfVar.JL().get(i3);
                    vuVar.dA(aVar2.De());
                    vuVar.dY(aVar2.Df());
                    vuVar.dC(aVar2.Dg());
                }
                if (abfVar.JK() == null || abfVar.JK().length <= 0) {
                    z = z2;
                } else {
                    z = z2;
                    if (Arrays.binarySearch(abfVar.JK(), j + i3) >= 0) {
                        vuVar.bt(false);
                        vuVar.dA(2);
                    } else {
                        vuVar.bt(true);
                        vuVar.dA(1);
                    }
                }
                aVar.c(vuVar);
            } else {
                z = z2;
            }
            aVar.aH(abfVar.JZ()[agv.bA((j + i3) - 1)]);
            if (aVarArr != null) {
                aVar.ef(aVarArr[i2].getOffset());
                j4--;
                if (j4 == 0 && aVarArr.length - i2 > 1) {
                    i2++;
                    j4 = aVarArr[i2].getCount();
                }
            }
            arrayList.add(aVar);
            i3++;
            z2 = z;
        }
        wbVar.D(arrayList);
        vyVar.b(wbVar);
    }

    protected sv d(long j, long j2, abf abfVar, int i) {
        vq vqVar = new MovieFragmentBox();
        a(j, j2, abfVar, i, vqVar);
        b(j, j2, abfVar, i, vqVar);
        wb wbVar = vqVar.En().get(0);
        wbVar.ee(1);
        wbVar.ee((int) (vqVar.getSize() + 8));
        return vqVar;
    }

    protected sv g(abb abbVar) {
        ua uaVar = new MovieHeaderBox();
        uaVar.setVersion(1);
        uaVar.setCreationTime(getDate());
        uaVar.b(getDate());
        long j = 0;
        uaVar.setDuration(0L);
        uaVar.ai(abbVar.CE());
        for (abf abfVar : abbVar.JX()) {
            if (j < abfVar.Ka().DK()) {
                j = abfVar.Ka().DK();
            }
        }
        uaVar.aj(j + 1);
        return uaVar;
    }

    protected sv h(abb abbVar) {
        tz tzVar = new MovieBox();
        tzVar.b(g(abbVar));
        Iterator<abf> it = abbVar.JX().iterator();
        while (it.hasNext()) {
            tzVar.b(f(it.next(), abbVar));
        }
        tzVar.b(i(abbVar));
        return tzVar;
    }

    /*  JADX ERROR: Type inference failed
        jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:77)
        */
    protected def.Box a(def.Track r34, def.Container r35) {
        /*
            Method dump skipped, instructions count: 481
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: def.abl.a(def.abf, def.tb):def.sv");
    }

    protected sv a(abb abbVar, tb tbVar) {
        vs vsVar = new MovieFragmentRandomAccessBox();
        Iterator<abf> it = abbVar.JX().iterator();
        while (it.hasNext()) {
            vsVar.b(a(it.next(), tbVar));
        }
        vt vtVar = new MovieFragmentRandomAccessOffsetBox();
        vsVar.b(vtVar);
        vtVar.ax(vsVar.getSize());
        return vsVar;
    }

    protected sv a(abb abbVar, abf abfVar) {
        vw vwVar = new TrackExtendsBox();
        vwVar.av(abfVar.Ka().DK());
        vwVar.ay(1L);
        vwVar.az(0L);
        vwVar.aA(0L);
        vu vuVar = new SampleFlags();
        if ("soun".equals(abfVar.getHandler()) || "subt".equals(abfVar.getHandler())) {
            vuVar.dA(2);
            vuVar.dY(2);
        }
        vwVar.a(vuVar);
        return vwVar;
    }

    protected sv i(abb abbVar) {
        vo voVar = new MovieExtendsBox();
        vp vpVar = new MovieExtendsHeaderBox();
        vpVar.setVersion(1);
        Iterator<abf> it = abbVar.JX().iterator();
        while (it.hasNext()) {
            long c = c(abbVar, it.next());
            if (vpVar.El() < c) {
                vpVar.aw(c);
            }
        }
        voVar.b(vpVar);
        Iterator<abf> it2 = abbVar.JX().iterator();
        while (it2.hasNext()) {
            voVar.b(a(abbVar, it2.next()));
        }
        return voVar;
    }

    protected sv b(abb abbVar, abf abfVar) {
        uy uyVar = new TrackHeaderBox();
        uyVar.setVersion(1);
        uyVar.setFlags(7);
        uyVar.dJ(abfVar.Ka().getGroup());
        uyVar.setCreationTime(abfVar.Ka().getCreationTime());
        uyVar.setDuration(0L);
        uyVar.m(abfVar.Ka().DM());
        uyVar.l(abfVar.Ka().cw());
        uyVar.dI(abfVar.Ka().getLayer());
        uyVar.b(getDate());
        uyVar.av(abfVar.Ka().DK());
        uyVar.setVolume(abfVar.Ka().getVolume());
        return uyVar;
    }

    private long c(abb abbVar, abf abfVar) {
        return (abfVar.getDuration() * abbVar.CE()) / abfVar.Ka().CE();
    }

    protected sv d(abb abbVar, abf abfVar) {
        tw twVar = new MediaHeaderBox();
        twVar.setCreationTime(abfVar.Ka().getCreationTime());
        twVar.b(getDate());
        twVar.setDuration(0L);
        twVar.ai(abfVar.Ka().CE());
        twVar.setLanguage(abfVar.Ka().getLanguage());
        return twVar;
    }

    protected sv e(abb abbVar, abf abfVar) {
        um umVar = new SampleTableBox();
        b(abfVar, umVar);
        umVar.b(new TimeToSampleBox());
        umVar.b(new SampleToChunkBox());
        umVar.b(new SampleSizeBox());
        umVar.b(new StaticChunkOffsetBox());
        return umVar;
    }

    protected void b(abf abfVar, um umVar) {
        umVar.b(abfVar.Dk());
    }

    protected sv c(abf abfVar, abb abbVar) {
        tx txVar = new MediaInformationBox();
        if (abfVar.getHandler().equals("vide")) {
            txVar.b(new VideoMediaHeaderBox());
        } else if (abfVar.getHandler().equals("soun")) {
            txVar.b(new SoundMediaHeaderBox());
        } else if (abfVar.getHandler().equals("text")) {
            txVar.b(new NullMediaHeaderBox());
        } else if (abfVar.getHandler().equals("subt")) {
            txVar.b(new SubtitleMediaHeaderBox());
        } else if (abfVar.getHandler().equals(va.aMD)) {
            txVar.b(new HintMediaHeaderBox());
        } else if (abfVar.getHandler().equals("sbtl")) {
            txVar.b(new NullMediaHeaderBox());
        }
        txVar.b(f(abbVar, abfVar));
        txVar.b(e(abbVar, abfVar));
        return txVar;
    }

    protected sv d(abf abfVar, abb abbVar) {
        tp tpVar = new HandlerBox();
        tpVar.bt(abfVar.getHandler());
        return tpVar;
    }

    protected sv e(abf abfVar, abb abbVar) {
        tv tvVar = new MediaBox();
        tvVar.b(d(abbVar, abfVar));
        tvVar.b(d(abfVar, abbVar));
        tvVar.b(c(abfVar, abbVar));
        return tvVar;
    }

    protected sv f(abf abfVar, abb abbVar) {
        aKc.fine("Creating Track " + abfVar);
        ux uxVar = new TrackBox();
        uxVar.b(b(abbVar, abfVar));
        sv a2 = a(abfVar, abbVar);
        if (a2 != null) {
            uxVar.b(a2);
        }
        uxVar.b(e(abfVar, abbVar));
        return uxVar;
    }

    protected sv a(abf abfVar, abb abbVar) {
        if (abfVar.JN() == null || abfVar.JN().size() <= 0) {
            return null;
        }
        tj tjVar = new EditListBox();
        tjVar.setVersion(1);
        ArrayList arrayList = new ArrayList();
        for (aba abaVar : abfVar.JN()) {
            double JW = abaVar.JW();
            double CE = abbVar.CE();
            Double.isNaN(CE);
            arrayList.add(new EditListBox.a(tjVar, Math.round(JW * CE), (abaVar.Ck() * abfVar.Ka().CE()) / abaVar.JV(), abaVar.Cl()));
        }
        tjVar.D(arrayList);
        ti tiVar = new EditBox();
        tiVar.b(tjVar);
        return tiVar;
    }

    protected tf f(abb abbVar, abf abfVar) {
        tf tfVar = new DataInformationBox();
        tg tgVar = new DataReferenceBox();
        tfVar.b(tgVar);
        td tdVar = new DataEntryUrlBox();
        tdVar.setFlags(1);
        tgVar.b(tdVar);
        return tfVar;
    }

    public abk Kd() {
        return this.bbc;
    }

    public void a(abk abkVar) {
        this.bbc = abkVar;
    }
}
