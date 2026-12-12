/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.abj
 * 原始类名 : DefaultMp4Builder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/abj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.SampleToGroupBox;
import def.CompositionTimeToSample;
import def.EditListBox;
import def.SampleToChunkBox;
import def.TimeToSampleBox;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.logging.Level;
import java.util.logging.Logger;

/* compiled from: DefaultMp4Builder.java */
/* loaded from: classes3.dex */
public class DefaultMp4Builder implements Mp4Builder {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static Logger aKc = Logger.getLogger(abj.class.getName());
    Set<ur> baY = new HashSet();
    Set<bmq> baZ = new HashSet();
    HashMap<abf, List<abd>> bba = new HashMap<>();
    HashMap<abf, long[]> bbb = new HashMap<>();
    private abk bbc;

    protected sv c(abb abbVar) {
        return null;
    }

    private static long m(int[] iArr) {
        long j = 0;
        for (int i : iArr) {
            j += i;
        }
        return j;
    }

    private static long h(long[] jArr) {
        long j = 0;
        for (long j2 : jArr) {
            j += j2;
        }
        return j;
    }

    public static long o(long j, long j2) {
        return j2 == 0 ? j : o(j2, j % j2);
    }

    public void a(abk abkVar) {
        this.bbc = abkVar;
    }

    @Override // def.abm
    public tb a(abb abbVar) {
        sv next;
        if (this.bbc == null) {
            this.bbc = new TwoSecondIntersectionFinder(abbVar, 2);
        }
        aKc.fine("Creating movie " + abbVar);
        Iterator<abf> it = abbVar.JX().iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            abf next2 = it.next();
            List<abd> JY = next2.JY();
            a(next2, JY);
            long[] jArr = new long[JY.size()];
            for (int i = 0; i < jArr.length; i++) {
                jArr[i] = JY.get(i).getSize();
            }
            this.bbb.put(next2, jArr);
        }
        aao aaoVar = new BasicContainer();
        aaoVar.b(b(abbVar));
        HashMap hashMap = new HashMap();
        for (abf abfVar : abbVar.JX()) {
            hashMap.put(abfVar, b(abfVar, abbVar));
        }
        tz a2 = a(abbVar, hashMap);
        aaoVar.b(a2);
        Iterator it2 = ahf.c(a2, "trak/mdia/minf/stbl/stsz").iterator();
        long j = 0;
        while (it2.hasNext()) {
            j += h(((ul) it2.next()).Dj());
        }
        a aVar = new R(this, abbVar, hashMap, j, null);
        aaoVar.b(aVar);
        long Kc = aVar.Kc();
        Iterator<ur> it3 = this.baY.iterator();
        while (it3.hasNext()) {
            long[] BX = it3.next().BX();
            for (int i2 = 0; i2 < BX.length; i2++) {
                BX[i2] = BX[i2] + Kc;
            }
        }
        for (bmq bmqVar : this.baZ) {
            long size = bmqVar.getSize() + 44;
            Object obj = bmqVar;
            while (true) {
                Object BV = ((sv) obj).BV();
                Iterator<sv> it4 = ((tb) BV).Ch().iterator();
                while (it4.hasNext() && (next = it4.next()) != obj) {
                    size += next.getSize();
                }
                if (!(BV instanceof Box)) {
                    break;
                }
                obj = BV;
            }
            long[] aDs = bmqVar.aDs();
            for (int i3 = 0; i3 < aDs.length; i3++) {
                aDs[i3] = aDs[i3] + size;
            }
            bmqVar.i(aDs);
        }
        return aaoVar;
    }

    protected List<abd> a(abf abfVar, List<abd> list) {
        return this.bba.put(abfVar, list);
    }

    protected tk b(abb abbVar) {
        LinkedList linkedList = new LinkedList();
        linkedList.add("isom");
        linkedList.add("iso2");
        linkedList.add(wl.aNK);
        return new FileTypeBox("isom", 0L, linkedList);
    }

    protected tz a(abb abbVar, Map<abf, int[]> map) {
        long duration;
        tz tzVar = new MovieBox();
        ua uaVar = new MovieHeaderBox();
        uaVar.setCreationTime(new Date());
        uaVar.b(new Date());
        uaVar.a(abbVar.CK());
        long d = d(abbVar);
        long j = 0;
        for (abf abfVar : abbVar.JX()) {
            if (abfVar.JN() == null || abfVar.JN().isEmpty()) {
                duration = (abfVar.getDuration() * d(abbVar)) / abfVar.Ka().CE();
            } else {
                Iterator<aba> it = abfVar.JN().iterator();
                long j2 = 0;
                while (it.hasNext()) {
                    j2 += (long) it.next().JW();
                }
                duration = j2 * d(abbVar);
            }
            if (duration > j) {
                j = duration;
            }
        }
        uaVar.setDuration(j);
        uaVar.ai(d);
        long j3 = 0;
        for (abf abfVar2 : abbVar.JX()) {
            if (j3 < abfVar2.Ka().DK()) {
                j3 = abfVar2.Ka().DK();
            }
        }
        uaVar.aj(j3 + 1);
        tzVar.b(uaVar);
        Iterator<abf> it2 = abbVar.JX().iterator();
        while (it2.hasNext()) {
            tzVar.b(a(it2.next(), abbVar, map));
        }
        sv c = c(abbVar);
        if (c != null) {
            tzVar.b(c);
        }
        return tzVar;
    }

    protected ux a(abf abfVar, abb abbVar, Map<abf, int[]> map) {
        ux uxVar = new TrackBox();
        uy uyVar = new TrackHeaderBox();
        uyVar.setEnabled(true);
        uyVar.bq(true);
        uyVar.br(true);
        uyVar.bs(true);
        uyVar.a(abfVar.Ka().CK());
        uyVar.dJ(abfVar.Ka().getGroup());
        uyVar.setCreationTime(abfVar.Ka().getCreationTime());
        if (abfVar.JN() == null || abfVar.JN().isEmpty()) {
            uyVar.setDuration((abfVar.getDuration() * d(abbVar)) / abfVar.Ka().CE());
        } else {
            long j = 0;
            Iterator<aba> it = abfVar.JN().iterator();
            while (it.hasNext()) {
                j += (long) it.next().JW();
            }
            uyVar.setDuration(j * abfVar.Ka().CE());
        }
        uyVar.m(abfVar.Ka().DM());
        uyVar.l(abfVar.Ka().cw());
        uyVar.dI(abfVar.Ka().getLayer());
        uyVar.b(new Date());
        uyVar.av(abfVar.Ka().DK());
        uyVar.setVolume(abfVar.Ka().getVolume());
        uxVar.b(uyVar);
        uxVar.b(a(abfVar, abbVar));
        tv tvVar = new MediaBox();
        uxVar.b(tvVar);
        tw twVar = new MediaHeaderBox();
        twVar.setCreationTime(abfVar.Ka().getCreationTime());
        twVar.setDuration(abfVar.getDuration());
        twVar.ai(abfVar.Ka().CE());
        twVar.setLanguage(abfVar.Ka().getLanguage());
        tvVar.b(twVar);
        tp tpVar = new HandlerBox();
        tvVar.b(tpVar);
        tpVar.bt(abfVar.getHandler());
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
        tf tfVar = new DataInformationBox();
        tg tgVar = new DataReferenceBox();
        tfVar.b(tgVar);
        td tdVar = new DataEntryUrlBox();
        tdVar.setFlags(1);
        tgVar.b(tdVar);
        txVar.b(tfVar);
        txVar.b(b(abfVar, abbVar, map));
        tvVar.b(txVar);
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

    protected sv b(abf abfVar, abb abbVar, Map<abf, int[]> map) {
        um umVar = new SampleTableBox();
        b(abfVar, umVar);
        g(abfVar, umVar);
        f(abfVar, umVar);
        e(abfVar, umVar);
        d(abfVar, umVar);
        a(abfVar, map, umVar);
        c(abfVar, umVar);
        a(abfVar, abbVar, map, umVar);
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
        for (Map.Entry entry2 : hashMap.entrySet()) {
            afn afnVar = new SampleGroupDescriptionBox();
            String str = (String) entry2.getKey();
            afnVar.T((List) entry2.getValue());
            afo afoVar = new SampleToGroupBox();
            afoVar.cZ(str);
            afo.a aVar = null;
            for (int i = 0; i < abfVar.JY().size(); i++) {
                int i2 = 0;
                for (int i3 = 0; i3 < ((List) entry2.getValue()).size(); i3++) {
                    if (Arrays.binarySearch(abfVar.JO().get((afk) ((List) entry2.getValue()).get(i3)), i) >= 0) {
                        i2 = i3 + 1;
                    }
                }
                if (aVar == null || aVar.NH() != i2) {
                    afo.a aVar2 = new SampleToGroupBox.a(1L, i2);
                    afoVar.Cg().add(aVar2);
                    aVar = aVar2;
                } else {
                    aVar.bu(aVar.Di() + 1);
                }
            }
            umVar.b(afnVar);
            umVar.b(afoVar);
        }
        if (abfVar instanceof com.googlecode.mp4parser.authoring.tracks.h) {
            a((com.googlecode.mp4parser.authoring.tracks.h) abfVar, umVar, map.get(abfVar));
        }
        a(abfVar, umVar);
        return umVar;
    }

    protected void a(abf abfVar, um umVar) {
        if (abfVar.JM() != null) {
            umVar.b(abfVar.JM());
        }
    }

    protected void a(com.googlecode.mp4parser.authoring.tracks.h hVar, um umVar, int[] iArr) {
        bmr bmrVar = new SampleAuxiliaryInformationSizesBox();
        bmrVar.lS("cenc");
        bmrVar.setFlags(1);
        List<bni> JR = hVar.JR();
        if (hVar.JQ()) {
            short[] sArr = new short[JR.size()];
            for (int i = 0; i < sArr.length; i++) {
                sArr[i] = (short) JR.get(i).getSize();
            }
            bmrVar.c(sArr);
        } else {
            bmrVar.pA(8);
            bmrVar.pB(hVar.JY().size());
        }
        bmq bmqVar = new SampleAuxiliaryInformationOffsetsBox();
        aeo aeoVar = new SampleEncryptionBox();
        aeoVar.bR(hVar.JQ());
        aeoVar.D(JR);
        long KO = aeoVar.KO();
        long[] jArr = new long[iArr.length];
        long j = KO;
        int i2 = 0;
        int i3 = 0;
        while (i2 < iArr.length) {
            jArr[i2] = j;
            int i4 = i3;
            int i5 = 0;
            while (i5 < iArr[i2]) {
                j += JR.get(i4).getSize();
                i5++;
                i4++;
                aeoVar = aeoVar;
            }
            i2++;
            i3 = i4;
        }
        bmqVar.i(jArr);
        umVar.b(bmrVar);
        umVar.b(bmqVar);
        umVar.b(aeoVar);
        this.baZ.add(bmqVar);
    }

    protected void b(abf abfVar, um umVar) {
        umVar.b(abfVar.Dk());
    }

    protected void a(abf abfVar, abb abbVar, Map<abf, int[]> map, um umVar) {
        int[] iArr;
        ur urVar;
        abf abfVar2 = abfVar;
        Map<abf, int[]> map2 = map;
        int[] iArr2 = map2.get(abfVar2);
        ur urVar2 = new StaticChunkOffsetBox();
        this.baY.add(urVar2);
        long[] jArr = new long[iArr2.length];
        if (aKc.isLoggable(Level.FINE)) {
            aKc.fine("Calculating chunk offsets for track_" + abfVar.Ka().DK());
        }
        long j = 0;
        for (int i = 0; i < iArr2.length; i++) {
            if (aKc.isLoggable(Level.FINER)) {
                aKc.finer("Calculating chunk offsets for track_" + abfVar.Ka().DK() + " chunk " + i);
            }
            for (abf abfVar3 : abbVar.JX()) {
                if (aKc.isLoggable(Level.FINEST)) {
                    aKc.finest("Adding offsets of track_" + abfVar3.Ka().DK());
                }
                int[] iArr3 = map2.get(abfVar3);
                int i2 = 0;
                long j2 = 0;
                while (i2 < i) {
                    j2 += iArr3[i2];
                    i2++;
                    abfVar2 = abfVar;
                }
                if (abfVar3 == abfVar2) {
                    jArr[i] = j;
                }
                int bA = agv.bA(j2);
                while (true) {
                    iArr = iArr2;
                    urVar = urVar2;
                    if (bA >= iArr3[i] + j2) {
                        break;
                    }
                    j += this.bbb.get(abfVar3)[bA];
                    bA++;
                    iArr2 = iArr;
                    urVar2 = urVar;
                }
                iArr2 = iArr;
                urVar2 = urVar;
                abfVar2 = abfVar;
                map2 = map;
            }
        }
        urVar2.e(jArr);
        umVar.b(urVar2);
    }

    protected void c(abf abfVar, um umVar) {
        ul ulVar = new SampleSizeBox();
        ulVar.f(this.bbb.get(abfVar));
        umVar.b(ulVar);
    }

    protected void a(abf abfVar, Map<abf, int[]> map, um umVar) {
        int[] iArr = map.get(abfVar);
        un unVar = new SampleToChunkBox();
        unVar.D(new LinkedList());
        long j = -2147483648L;
        for (int i = 0; i < iArr.length; i++) {
            if (j != iArr[i]) {
                unVar.Cg().add(new SampleToChunkBox.a(i + 1, iArr[i], 1L));
                j = iArr[i];
            }
        }
        umVar.b(unVar);
    }

    protected void d(abf abfVar, um umVar) {
        if (abfVar.JL() == null || abfVar.JL().isEmpty()) {
            return;
        }
        uj ujVar = new SampleDependencyTypeBox();
        ujVar.D(abfVar.JL());
        umVar.b(ujVar);
    }

    protected void e(abf abfVar, um umVar) {
        long[] JK = abfVar.JK();
        if (JK == null || JK.length <= 0) {
            return;
        }
        uu uuVar = new SyncSampleBox();
        uuVar.g(JK);
        umVar.b(uuVar);
    }

    protected void f(abf abfVar, um umVar) {
        List<ta.a> JJ = abfVar.JJ();
        if (JJ == null || JJ.isEmpty()) {
            return;
        }
        ta taVar = new CompositionTimeToSample();
        taVar.D(JJ);
        umVar.b(taVar);
    }

    protected void g(abf abfVar, um umVar) {
        ArrayList arrayList = new ArrayList();
        uv.a aVar = null;
        for (long j : abfVar.JZ()) {
            if (aVar != null && aVar.DH() == j) {
                aVar.at(aVar.getCount() + 1);
            } else {
                aVar = new TimeToSampleBox.a(1L, j);
                arrayList.add(aVar);
            }
        }
        uv uvVar = new TimeToSampleBox();
        uvVar.D(arrayList);
        umVar.b(uvVar);
    }

    int[] b(abf abfVar, abb abbVar) {
        long j;
        long[] b = this.bbc.b(abfVar);
        int[] iArr = new int[b.length];
        int i = 0;
        while (i < b.length) {
            long j2 = b[i] - 1;
            int i2 = i + 1;
            if (b.length == i2) {
                j = abfVar.JY().size();
            } else {
                j = b[i2] - 1;
            }
            iArr[i] = agv.bA(j - j2);
            i = i2;
        }
        return iArr;
    }

    public long d(abb abbVar) {
        long CE = abbVar.JX().iterator().next().Ka().CE();
        Iterator<abf> it = abbVar.JX().iterator();
        while (it.hasNext()) {
            CE = o(it.next().Ka().CE(), CE);
        }
        return CE;
    }

    /* compiled from: DefaultMp4Builder.java */
    private class R implements Box {
        tb aKR;
        List<abf> baL;
        List<List<abd>> bbd;
        long bbe;

        private boolean bi(long j) {
            return j + 8 < 4294967296L;
        }

        @Override // def.sv
        public void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        }

        @Override // def.sv
        public String getType() {
            return wc.TYPE;
        }

        private a(abb abbVar, Map<abf, int[]> map, long j) {
            this.bbd = new ArrayList();
            this.bbe = j;
            this.baL = abbVar.JX();
            for (int i = 0; i < map.values().iterator().next().length; i++) {
                for (abf abfVar : this.baL) {
                    int[] iArr = map.get(abfVar);
                    long j2 = 0;
                    for (int i2 = 0; i2 < i; i2++) {
                        j2 += iArr[i2];
                    }
                    this.bbd.add(abj.this.bba.get(abfVar).subList(agv.bA(j2), agv.bA(j2 + iArr[i])));
                }
            }
        }

        /* synthetic */ a(abj abjVar, abb abbVar, Map map, long j, a aVar) {
            this(abbVar, map, j);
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

        public long Kc() {
            sv next;
            long j = 16;
            Object obj = this;
            while (obj instanceof Box) {
                sv svVar = (sv) obj;
                Iterator<sv> it = svVar.BV().Ch().iterator();
                while (it.hasNext() && obj != (next = it.next())) {
                    j += next.getSize();
                }
                obj = svVar.BV();
            }
            return j;
        }

        @Override // def.sv
        public long getSize() {
            return this.bbe + 16;
        }

        @Override // def.sv
        public void a(WritableByteChannel writableByteChannel) throws IOException {
            ByteBuffer allocate = ByteBuffer.allocate(16);
            long size = getSize();
            if (bi(size)) {
                so.b(allocate, size);
            } else {
                so.b(allocate, 1L);
            }
            allocate.put(sl.bk(wc.TYPE));
            if (bi(size)) {
                allocate.put(new byte[8]);
            } else {
                so.a(allocate, size);
            }
            allocate.rewind();
            writableByteChannel.write(allocate);
            Iterator<List<abd>> it = this.bbd.iterator();
            while (it.hasNext()) {
                Iterator<abd> it2 = it.next().iterator();
                while (it2.hasNext()) {
                    it2.next().c(writableByteChannel);
                }
            }
        }
    }
}
