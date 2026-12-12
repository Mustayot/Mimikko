package com.googlecode.mp4parser.authoring.tracks;

import com.googlecode.mp4parser.authoring.tracks.c;
import def.aap;
import def.abd;
import def.agj;
import def.agm;
import def.agp;
import def.ahg;
import def.bms;
import def.ta;
import def.uj;
import def.uk;
import def.wl;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.logging.Logger;

/* loaded from: classes.dex */
public class H264TrackImpl extends com.googlecode.mp4parser.authoring.tracks.c {
    private static final Logger aKc = Logger.getLogger(H264TrackImpl.class.getName());
    private long aLr;
    private List<abd> aNE;
    uk baO;
    Map<Integer, byte[]> bdE;
    Map<Integer, agm> bdF;
    Map<Integer, byte[]> bdG;
    Map<Integer, agj> bdH;
    agm bdI;
    agj bdJ;
    agm bdK;
    agj bdL;
    ahg<Integer, byte[]> bdM;
    ahg<Integer, byte[]> bdN;
    private int bdO;
    private c bdP;
    int bdQ;
    private boolean bdR;
    private int height;
    private String lang;
    private int width;

    @Override // def.abf
    public String getHandler() {
        return "vide";
    }

    public H264TrackImpl(aap aapVar, String str, long j, int i) throws IOException {
        super(aapVar);
        this.bdE = new HashMap();
        this.bdF = new HashMap();
        this.bdG = new HashMap();
        this.bdH = new HashMap();
        this.bdI = null;
        this.bdJ = null;
        this.bdK = null;
        this.bdL = null;
        this.bdM = new ahg<>();
        this.bdN = new ahg<>();
        this.bdQ = 0;
        this.bdR = true;
        this.lang = "eng";
        this.lang = str;
        this.aLr = j;
        this.bdO = i;
        if (j > 0 && i > 0) {
            this.bdR = false;
        }
        b(new c.a(aapVar));
    }

    public H264TrackImpl(aap aapVar, String str) throws IOException {
        this(aapVar, str, -1L, -1);
    }

    public H264TrackImpl(aap aapVar) throws IOException {
        this(aapVar, "eng");
    }

    private void b(c.a aVar) throws IOException {
        this.aNE = new LinkedList();
        if (!c(aVar)) {
            throw new IOException();
        }
        if (!Ko()) {
            throw new IOException();
        }
        this.baO = new uk();
        wl wlVar = new wl(wl.aNK);
        wlVar.eh(1);
        wlVar.eq(24);
        wlVar.ep(1);
        wlVar.n(72.0d);
        wlVar.o(72.0d);
        wlVar.setWidth(this.width);
        wlVar.setHeight(this.height);
        wlVar.bC("AVC Coding");
        bms bmsVar = new bms();
        bmsVar.bI(new ArrayList(this.bdE.values()));
        bmsVar.bJ(new ArrayList(this.bdG.values()));
        bmsVar.pF(this.bdI.bnJ);
        bmsVar.pD(this.bdI.bnB);
        bmsVar.pI(this.bdI.bny);
        bmsVar.pJ(this.bdI.bnz);
        bmsVar.pH(this.bdI.bnt.getId());
        bmsVar.pC(1);
        bmsVar.pG(3);
        bmsVar.pE((this.bdI.bnD ? 128 : 0) + (this.bdI.bnE ? 64 : 0) + (this.bdI.bnF ? 32 : 0) + (this.bdI.bnG ? 16 : 0) + (this.bdI.bnH ? 8 : 0) + ((int) (this.bdI.bnC & 3)));
        wlVar.b(bmsVar);
        this.baO.b(wlVar);
        this.baT.setCreationTime(new Date());
        this.baT.b(new Date());
        this.baT.setLanguage(this.lang);
        this.baT.ai(this.aLr);
        this.baT.l(this.width);
        this.baT.m(this.height);
    }

    @Override // def.abf
    public uk Dk() {
        return this.baO;
    }

    @Override // def.abf
    public List<abd> JY() {
        return this.aNE;
    }

    private boolean Ko() {
        int i;
        this.width = (this.bdI.bnx + 1) * 16;
        int i2 = this.bdI.bnP ? 1 : 2;
        this.height = (this.bdI.bnw + 1) * 16 * i2;
        if (this.bdI.bnQ) {
            if ((this.bdI.bnK ? 0 : this.bdI.bnt.getId()) != 0) {
                i = this.bdI.bnt.Oi();
                i2 *= this.bdI.bnt.Oj();
            } else {
                i = 1;
            }
            this.width -= i * (this.bdI.bnR + this.bdI.bnS);
            this.height -= i2 * (this.bdI.bnT + this.bdI.bnU);
        }
        return true;
    }

    private boolean c(c.a aVar) throws IOException {
        ArrayList arrayList = new ArrayList();
        a aVar2 = null;
        while (true) {
            ByteBuffer a2 = a(aVar);
            if (a2 != null) {
                byte b2 = a2.get(0);
                int i = (b2 >> 5) & 3;
                int i2 = b2 & 31;
                switch (i2) {
                    case 1:
                    case 2:
                    case 3:
                    case 4:
                    case 5:
                        a aVar3 = new a(a2, i, i2);
                        if (aVar2 != null) {
                            if (aVar2.a(aVar3)) {
                                R(arrayList);
                            }
                            arrayList.add((ByteBuffer) a2.rewind());
                            continue;
                        }
                        aVar2 = aVar3;
                        arrayList.add((ByteBuffer) a2.rewind());
                        continue;
                    case 6:
                        if (aVar2 != null) {
                            R(arrayList);
                            aVar2 = null;
                        }
                        this.bdP = new c(p(new b(a2)), this.bdK);
                        arrayList.add(a2);
                        continue;
                    case 7:
                        if (aVar2 != null) {
                            R(arrayList);
                            aVar2 = null;
                        }
                        O((ByteBuffer) a2.rewind());
                        continue;
                    case 8:
                        if (aVar2 != null) {
                            R(arrayList);
                            aVar2 = null;
                        }
                        N((ByteBuffer) a2.rewind());
                        continue;
                    case 9:
                        if (aVar2 != null) {
                            R(arrayList);
                            aVar2 = null;
                        }
                        arrayList.add(a2);
                        continue;
                    case 10:
                    case 11:
                        break;
                    case 12:
                    default:
                        System.err.println("Unknown NAL unit type: " + i2);
                        continue;
                    case 13:
                        throw new RuntimeException("Sequence parameter set extension is not yet handled. Needs TLC.");
                }
            }
        }
        R(arrayList);
        this.baP = new long[this.aNE.size()];
        Arrays.fill(this.baP, this.bdO);
        return true;
    }

    class a {
        int bdS;
        int bdT;
        boolean bdU;
        boolean bdV;
        int bdW;
        int bdX;
        int bdY;
        int bdZ;
        int bea;
        int beb;
        boolean bec;
        int bed;

        public a(ByteBuffer byteBuffer, int i, int i2) {
            SliceHeader sliceHeader = new SliceHeader(H264TrackImpl.p(H264TrackImpl.this.new b(byteBuffer)), H264TrackImpl.this.bdF, H264TrackImpl.this.bdH, i2 == 5);
            this.bdS = sliceHeader.bdS;
            this.bdT = sliceHeader.bdT;
            this.bdU = sliceHeader.bdU;
            this.bdV = sliceHeader.bdV;
            this.bdW = i;
            this.bdX = H264TrackImpl.this.bdF.get(Integer.valueOf(H264TrackImpl.this.bdH.get(Integer.valueOf(sliceHeader.bdT)).bmQ)).bdX;
            this.bdY = sliceHeader.bdY;
            this.bdZ = sliceHeader.bdZ;
            this.bea = sliceHeader.bea;
            this.beb = sliceHeader.beb;
            this.bed = sliceHeader.bed;
        }

        boolean a(a aVar) {
            if (aVar.bdS != this.bdS || aVar.bdT != this.bdT || aVar.bdU != this.bdU) {
                return true;
            }
            if ((aVar.bdU && aVar.bdV != this.bdV) || aVar.bdW != this.bdW) {
                return true;
            }
            if (aVar.bdX == 0 && this.bdX == 0 && (aVar.bdZ != this.bdZ || aVar.bdY != this.bdY)) {
                return true;
            }
            if (!(aVar.bdX == 1 && this.bdX == 1 && (aVar.bea != this.bea || aVar.beb != this.beb)) && aVar.bec == this.bec) {
                return aVar.bec && this.bec && aVar.bed != this.bed;
            }
            return true;
        }
    }

    private void R(List<ByteBuffer> list) throws IOException {
        Iterator<ByteBuffer> it = list.iterator();
        int i = 0;
        boolean z = false;
        while (it.hasNext()) {
            if ((it.next().get(0) & 31) == 5) {
                z = true;
            }
        }
        int i2 = z ? 38 : 22;
        if (new SliceHeader(p(new b(list.get(list.size() - 1))), this.bdF, this.bdH, z).beC == SliceHeader.SliceType.B) {
            i2 += 4;
        }
        abd Q = Q(list);
        list.clear();
        if (this.bdP == null || this.bdP.beu == 0) {
            this.bdQ = 0;
        }
        if (this.bdP != null && this.bdP.bem) {
            i = this.bdP.beu - this.bdQ;
        } else if (this.bdP != null && this.bdP.bej) {
            i = this.bdP.bel / 2;
        }
        this.bcn.add(new ta.a(1, i * this.bdO));
        this.bco.add(new uj.a(i2));
        this.bdQ++;
        this.aNE.add(Q);
        if (z) {
            this.bcp.add(Integer.valueOf(this.aNE.size()));
        }
    }

    private void N(ByteBuffer byteBuffer) throws IOException {
        b bVar = new b(byteBuffer);
        bVar.read();
        agj r = agj.r(bVar);
        if (this.bdJ == null) {
            this.bdJ = r;
        }
        this.bdL = r;
        byte[] M = M((ByteBuffer) byteBuffer.rewind());
        byte[] bArr = this.bdG.get(Integer.valueOf(r.bdT));
        if (bArr != null && !Arrays.equals(bArr, M)) {
            throw new RuntimeException("OMG - I got two SPS with same ID but different settings! (AVC3 is the solution)");
        }
        if (bArr == null) {
            this.bdN.put(Integer.valueOf(this.aNE.size()), M);
        }
        this.bdG.put(Integer.valueOf(r.bdT), M);
        this.bdH.put(Integer.valueOf(r.bdT), r);
    }

    private void O(ByteBuffer byteBuffer) throws IOException {
        InputStream p = p(new b(byteBuffer));
        p.read();
        agm s = agm.s(p);
        if (this.bdI == null) {
            this.bdI = s;
            Kz();
        }
        this.bdK = s;
        byte[] M = M((ByteBuffer) byteBuffer.rewind());
        byte[] bArr = this.bdE.get(Integer.valueOf(s.bmQ));
        if (bArr != null && !Arrays.equals(bArr, M)) {
            throw new RuntimeException("OMG - I got two SPS with same ID but different settings!");
        }
        if (bArr != null) {
            this.bdM.put(Integer.valueOf(this.aNE.size()), M);
        }
        this.bdE.put(Integer.valueOf(s.bmQ), M);
        this.bdF.put(Integer.valueOf(s.bmQ), s);
    }

    private void Kz() {
        if (this.bdR) {
            if (this.bdI.bnW != null) {
                this.aLr = this.bdI.bnW.boq >> 1;
                this.bdO = this.bdI.bnW.bop;
                if (this.aLr == 0 || this.bdO == 0) {
                    System.err.println("Warning: vuiParams contain invalid values: time_scale: " + this.aLr + " and frame_tick: " + this.bdO + ". Setting frame rate to 25fps");
                    this.aLr = 90000L;
                    this.bdO = 3600;
                    return;
                }
                return;
            }
            System.err.println("Warning: Can't determine frame rate. Guessing 25 fps");
            this.aLr = 90000L;
            this.bdO = 3600;
        }
    }

    public static class SliceHeader {
        public int bdS;
        public int bdT;
        public boolean bdU;
        public boolean bdV;
        public int bdY;
        public int bdZ;
        public int beB;
        public SliceType beC;
        public int beD;
        public int bea;
        public int beb;
        public int bed;

        public enum SliceType {
            P,
            B,
            I,
            SP,
            SI;

            /* renamed from: values, reason: to resolve conflict with enum method */
            public static SliceType[] valuesCustom() {
                SliceType[] valuesCustom = values();
                int length = valuesCustom.length;
                SliceType[] sliceTypeArr = new SliceType[length];
                System.arraycopy(valuesCustom, 0, sliceTypeArr, 0, length);
                return sliceTypeArr;
            }
        }

        public SliceHeader(InputStream inputStream, Map<Integer, agm> map, Map<Integer, agj> map2, boolean z) {
            this.bdU = false;
            this.bdV = false;
            try {
                inputStream.read();
                agp agpVar = new agp(inputStream);
                this.beB = agpVar.dc("SliceHeader: first_mb_in_slice");
                switch (agpVar.dc("SliceHeader: slice_type")) {
                    case 0:
                    case 5:
                        this.beC = SliceType.P;
                        break;
                    case 1:
                    case 6:
                        this.beC = SliceType.B;
                        break;
                    case 2:
                    case 7:
                        this.beC = SliceType.I;
                        break;
                    case 3:
                    case 8:
                        this.beC = SliceType.SP;
                        break;
                    case 4:
                    case 9:
                        this.beC = SliceType.SI;
                        break;
                }
                this.bdT = agpVar.dc("SliceHeader: pic_parameter_set_id");
                agj agjVar = map2.get(Integer.valueOf(this.bdT));
                agm agmVar = map.get(Integer.valueOf(agjVar.bmQ));
                if (agmVar.bnK) {
                    this.beD = agpVar.j(2, "SliceHeader: colour_plane_id");
                }
                this.bdS = agpVar.j(agmVar.bnu + 4, "SliceHeader: frame_num");
                if (!agmVar.bnP) {
                    this.bdU = agpVar.de("SliceHeader: field_pic_flag");
                    if (this.bdU) {
                        this.bdV = agpVar.de("SliceHeader: bottom_field_flag");
                    }
                }
                if (z) {
                    this.bed = agpVar.dc("SliceHeader: idr_pic_id");
                }
                if (agmVar.bdX == 0) {
                    this.bdZ = agpVar.j(agmVar.bnv + 4, "SliceHeader: pic_order_cnt_lsb");
                    if (agjVar.bmR && !this.bdU) {
                        this.bdY = agpVar.dd("SliceHeader: delta_pic_order_cnt_bottom");
                    }
                }
                if (agmVar.bdX != 1 || agmVar.bnq) {
                    return;
                }
                this.bea = agpVar.dd("delta_pic_order_cnt_0");
                if (!agjVar.bmR || this.bdU) {
                    return;
                }
                this.beb = agpVar.dd("delta_pic_order_cnt_1");
            } catch (IOException e) {
                throw new RuntimeException(e);
            }
        }

        public String toString() {
            return "SliceHeader{first_mb_in_slice=" + this.beB + ", slice_type=" + this.beC + ", pic_parameter_set_id=" + this.bdT + ", colour_plane_id=" + this.beD + ", frame_num=" + this.bdS + ", field_pic_flag=" + this.bdU + ", bottom_field_flag=" + this.bdV + ", idr_pic_id=" + this.bed + ", pic_order_cnt_lsb=" + this.bdZ + ", delta_pic_order_cnt_bottom=" + this.bdY + '}';
        }
    }

    public class b extends InputStream {
        private final ByteBuffer bef;

        public b(ByteBuffer byteBuffer) {
            this.bef = byteBuffer.duplicate();
        }

        @Override // java.io.InputStream
        public int read() throws IOException {
            if (this.bef.hasRemaining()) {
                return this.bef.get() & com.liulishuo.filedownloader.model.b.bAr;
            }
            return -1;
        }

        @Override // java.io.InputStream
        public int read(byte[] bArr, int i, int i2) throws IOException {
            if (!this.bef.hasRemaining()) {
                return -1;
            }
            int min = Math.min(i2, this.bef.remaining());
            this.bef.get(bArr, i, min);
            return min;
        }
    }

    public class c {
        agm beA;
        int beh;
        int bei;
        boolean bej;
        int bek;
        int bel;
        boolean bem;
        int ben;
        int beo;
        int bep;
        int beq;
        int ber;
        int bes;
        int bet;
        int beu;
        int bev;
        int bew;
        int bex;
        int bey;
        int bez;

        public c(InputStream inputStream, agm agmVar) throws IOException {
            int i;
            int i2;
            this.beh = 0;
            this.bei = 0;
            this.beA = agmVar;
            inputStream.read();
            int available = inputStream.available();
            int i3 = 0;
            while (i3 < available) {
                this.beh = 0;
                this.bei = 0;
                int read = inputStream.read();
                while (true) {
                    i3++;
                    if (read == 255) {
                        this.beh += read;
                        read = inputStream.read();
                    } else {
                        this.beh += read;
                        int read2 = inputStream.read();
                        int i4 = i3 + 1;
                        while (read2 == 255) {
                            this.bei += read2;
                            read2 = inputStream.read();
                            i4++;
                        }
                        this.bei += read2;
                        if (available - i4 >= this.bei) {
                            if (this.beh == 1) {
                                if (agmVar.bnW != null && (agmVar.bnW.bou != null || agmVar.bnW.bov != null || agmVar.bnW.bot)) {
                                    byte[] bArr = new byte[this.bei];
                                    inputStream.read(bArr);
                                    i3 = i4 + this.bei;
                                    agp agpVar = new agp(new ByteArrayInputStream(bArr));
                                    if (agmVar.bnW.bou != null || agmVar.bnW.bov != null) {
                                        this.bej = true;
                                        this.bek = agpVar.j(agmVar.bnW.bou.bmK + 1, "SEI: cpb_removal_delay");
                                        this.bel = agpVar.j(agmVar.bnW.bou.bmL + 1, "SEI: dpb_removal_delay");
                                    } else {
                                        this.bej = false;
                                    }
                                    if (agmVar.bnW.bot) {
                                        this.ben = agpVar.j(4, "SEI: pic_struct");
                                        switch (this.ben) {
                                            case 3:
                                            case 4:
                                            case 7:
                                                i2 = 2;
                                                break;
                                            case 5:
                                            case 6:
                                            case 8:
                                                i2 = 3;
                                                break;
                                            default:
                                                i2 = 1;
                                                break;
                                        }
                                        for (int i5 = 0; i5 < i2; i5++) {
                                            this.bem = agpVar.de("pic_timing SEI: clock_timestamp_flag[" + i5 + "]");
                                            if (this.bem) {
                                                this.beo = agpVar.j(2, "pic_timing SEI: ct_type");
                                                this.bep = agpVar.j(1, "pic_timing SEI: nuit_field_based_flag");
                                                this.beq = agpVar.j(5, "pic_timing SEI: counting_type");
                                                this.ber = agpVar.j(1, "pic_timing SEI: full_timestamp_flag");
                                                this.bes = agpVar.j(1, "pic_timing SEI: discontinuity_flag");
                                                this.bet = agpVar.j(1, "pic_timing SEI: cnt_dropped_flag");
                                                this.beu = agpVar.j(8, "pic_timing SEI: n_frames");
                                                if (this.ber == 1) {
                                                    this.bev = agpVar.j(6, "pic_timing SEI: seconds_value");
                                                    this.bew = agpVar.j(6, "pic_timing SEI: minutes_value");
                                                    this.bex = agpVar.j(5, "pic_timing SEI: hours_value");
                                                } else if (agpVar.de("pic_timing SEI: seconds_flag")) {
                                                    this.bev = agpVar.j(6, "pic_timing SEI: seconds_value");
                                                    if (agpVar.de("pic_timing SEI: minutes_flag")) {
                                                        this.bew = agpVar.j(6, "pic_timing SEI: minutes_value");
                                                        if (agpVar.de("pic_timing SEI: hours_flag")) {
                                                            this.bex = agpVar.j(5, "pic_timing SEI: hours_value");
                                                        }
                                                    }
                                                }
                                                if (agmVar.bnW.bou != null) {
                                                    this.bey = agmVar.bnW.bou.bey;
                                                } else if (agmVar.bnW.bov != null) {
                                                    this.bey = agmVar.bnW.bov.bey;
                                                } else {
                                                    this.bey = 24;
                                                }
                                                this.bez = agpVar.j(24, "pic_timing SEI: time_offset");
                                            }
                                        }
                                    }
                                } else {
                                    i = i4;
                                    for (int i6 = 0; i6 < this.bei; i6++) {
                                        inputStream.read();
                                        i++;
                                    }
                                }
                            } else {
                                i = i4;
                                for (int i7 = 0; i7 < this.bei; i7++) {
                                    inputStream.read();
                                    i++;
                                }
                            }
                            i3 = i;
                        } else {
                            i3 = available;
                        }
                        H264TrackImpl.aKc.fine(toString());
                    }
                }
            }
        }

        public String toString() {
            String str = "SEIMessage{payloadType=" + this.beh + ", payloadSize=" + this.bei;
            if (this.beh == 1) {
                if (this.beA.bnW.bou != null || this.beA.bnW.bov != null) {
                    str = String.valueOf(str) + ", cpb_removal_delay=" + this.bek + ", dpb_removal_delay=" + this.bel;
                }
                if (this.beA.bnW.bot) {
                    str = String.valueOf(str) + ", pic_struct=" + this.ben;
                    if (this.bem) {
                        str = String.valueOf(str) + ", ct_type=" + this.beo + ", nuit_field_based_flag=" + this.bep + ", counting_type=" + this.beq + ", full_timestamp_flag=" + this.ber + ", discontinuity_flag=" + this.bes + ", cnt_dropped_flag=" + this.bet + ", n_frames=" + this.beu + ", seconds_value=" + this.bev + ", minutes_value=" + this.bew + ", hours_value=" + this.bex + ", time_offset_length=" + this.bey + ", time_offset=" + this.bez;
                    }
                }
            }
            return String.valueOf(str) + '}';
        }
    }
}
