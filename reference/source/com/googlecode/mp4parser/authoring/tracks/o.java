package com.googlecode.mp4parser.authoring.tracks;

import def.aap;
import def.aay;
import def.abd;
import def.abg;
import def.acf;
import def.aev;
import def.agv;
import def.ta;
import def.uj;
import def.uk;
import def.us;
import def.wg;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.LinkedList;
import java.util.List;

/* compiled from: EC3TrackImpl.java */
/* loaded from: classes.dex */
public class o extends aay {
    private static final long bdy = 20;
    private final aap aND;
    private List<abd> aNE;
    uk baO;
    private long[] baP;
    abg baT;
    private int bcR;
    private int bcS;
    private List<a> bdz;

    @Override // def.aay, def.abf
    public List<ta.a> JJ() {
        return null;
    }

    @Override // def.aay, def.abf
    public long[] JK() {
        return null;
    }

    @Override // def.aay, def.abf
    public List<uj.a> JL() {
        return null;
    }

    @Override // def.aay, def.abf
    public us JM() {
        return null;
    }

    @Override // def.abf
    public String getHandler() {
        return "soun";
    }

    public o(aap aapVar) throws IOException {
        super(aapVar.toString());
        this.baT = new abg();
        this.bdz = new LinkedList();
        this.aND = aapVar;
        boolean z = false;
        while (!z) {
            a Ky = Ky();
            if (Ky == null) {
                throw new IOException();
            }
            for (a aVar : this.bdz) {
                if (Ky.bdC != 1 && aVar.bdB == Ky.bdB) {
                    z = true;
                }
            }
            if (!z) {
                this.bdz.add(Ky);
            }
        }
        if (this.bdz.size() == 0) {
            throw new IOException();
        }
        int i = this.bdz.get(0).bcQ;
        this.baO = new uk();
        wg wgVar = new wg(wg.aNP);
        wgVar.ei(2);
        long j = i;
        wgVar.aI(j);
        wgVar.eh(1);
        wgVar.dN(16);
        acf acfVar = new acf();
        int[] iArr = new int[this.bdz.size()];
        int[] iArr2 = new int[this.bdz.size()];
        for (a aVar2 : this.bdz) {
            if (aVar2.bdC == 1) {
                int i2 = aVar2.bdB;
                iArr[i2] = iArr[i2] + 1;
                iArr2[aVar2.bdB] = ((aVar2.bdD >> 5) & 255) | ((aVar2.bdD >> 6) & 256);
            }
        }
        for (a aVar3 : this.bdz) {
            if (aVar3.bdC != 1) {
                acf.a aVar4 = new acf.a();
                aVar4.bhi = aVar3.bhi;
                aVar4.bhj = aVar3.bhj;
                aVar4.bhk = aVar3.bhk;
                aVar4.bhl = aVar3.bhl;
                aVar4.bhm = aVar3.bhm;
                aVar4.aNp = 0;
                aVar4.bhL = iArr[aVar3.bdB];
                aVar4.bhM = iArr2[aVar3.bdB];
                aVar4.bhN = 0;
                acfVar.a(aVar4);
            }
            this.bcR += aVar3.bcR;
            this.bcS += aVar3.bcS;
        }
        acfVar.fU(this.bcR / 1000);
        wgVar.b(acfVar);
        this.baO.b(wgVar);
        this.baT.setCreationTime(new Date());
        this.baT.b(new Date());
        this.baT.ai(j);
        this.baT.setVolume(1.0f);
        aapVar.aO(0L);
        this.aNE = Kg();
        this.baP = new long[this.aNE.size()];
        Arrays.fill(this.baP, 1536L);
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.aND.close();
    }

    @Override // def.abf
    public List<abd> JY() {
        return this.aNE;
    }

    @Override // def.abf
    public uk Dk() {
        return this.baO;
    }

    @Override // def.abf
    public long[] JZ() {
        return this.baP;
    }

    @Override // def.abf
    public abg Ka() {
        return this.baT;
    }

    private a Ky() throws IOException {
        int gK;
        int i;
        long position = this.aND.position();
        ByteBuffer allocate = ByteBuffer.allocate(200);
        this.aND.read(allocate);
        allocate.rewind();
        aev aevVar = new aev(allocate);
        if (aevVar.gK(16) != 2935) {
            return null;
        }
        a aVar = new a();
        aVar.bdC = aevVar.gK(2);
        aVar.bdB = aevVar.gK(3);
        aVar.bcS = (aevVar.gK(11) + 1) * 2;
        aVar.bhi = aevVar.gK(2);
        int i2 = -1;
        if (aVar.bhi == 3) {
            i2 = aevVar.gK(2);
            gK = 3;
        } else {
            gK = aevVar.gK(2);
        }
        switch (gK) {
            case 0:
                i = 1;
                break;
            case 1:
                i = 2;
                break;
            case 2:
                i = 3;
                break;
            case 3:
                i = 6;
                break;
            default:
                i = 0;
                break;
        }
        aVar.bcS *= 6 / i;
        aVar.bhl = aevVar.gK(3);
        aVar.bhm = aevVar.gK(1);
        aVar.bhj = aevVar.gK(5);
        aevVar.gK(5);
        if (1 == aevVar.gK(1)) {
            aevVar.gK(8);
        }
        if (aVar.bhl == 0) {
            aevVar.gK(5);
            if (1 == aevVar.gK(1)) {
                aevVar.gK(8);
            }
        }
        if (1 == aVar.bdC && 1 == aevVar.gK(1)) {
            aVar.bdD = aevVar.gK(16);
        }
        if (1 == aevVar.gK(1)) {
            if (aVar.bhl > 2) {
                aevVar.gK(2);
            }
            if (1 == (aVar.bhl & 1) && aVar.bhl > 2) {
                aevVar.gK(3);
                aevVar.gK(3);
            }
            if ((aVar.bhl & 4) > 0) {
                aevVar.gK(3);
                aevVar.gK(3);
            }
            if (1 == aVar.bhm && 1 == aevVar.gK(1)) {
                aevVar.gK(5);
            }
            if (aVar.bdC == 0) {
                if (1 == aevVar.gK(1)) {
                    aevVar.gK(6);
                }
                if (aVar.bhl == 0 && 1 == aevVar.gK(1)) {
                    aevVar.gK(6);
                }
                if (1 == aevVar.gK(1)) {
                    aevVar.gK(6);
                }
                int gK2 = aevVar.gK(2);
                if (1 == gK2) {
                    aevVar.gK(5);
                } else if (2 == gK2) {
                    aevVar.gK(12);
                } else if (3 == gK2) {
                    int gK3 = aevVar.gK(5);
                    if (1 == aevVar.gK(1)) {
                        aevVar.gK(5);
                        if (1 == aevVar.gK(1)) {
                            aevVar.gK(4);
                        }
                        if (1 == aevVar.gK(1)) {
                            aevVar.gK(4);
                        }
                        if (1 == aevVar.gK(1)) {
                            aevVar.gK(4);
                        }
                        if (1 == aevVar.gK(1)) {
                            aevVar.gK(4);
                        }
                        if (1 == aevVar.gK(1)) {
                            aevVar.gK(4);
                        }
                        if (1 == aevVar.gK(1)) {
                            aevVar.gK(4);
                        }
                        if (1 == aevVar.gK(1)) {
                            aevVar.gK(4);
                        }
                        if (1 == aevVar.gK(1)) {
                            if (1 == aevVar.gK(1)) {
                                aevVar.gK(4);
                            }
                            if (1 == aevVar.gK(1)) {
                                aevVar.gK(4);
                            }
                        }
                    }
                    if (1 == aevVar.gK(1)) {
                        aevVar.gK(5);
                        if (1 == aevVar.gK(1)) {
                            aevVar.gK(7);
                            if (1 == aevVar.gK(1)) {
                                aevVar.gK(8);
                            }
                        }
                    }
                    for (int i3 = 0; i3 < gK3 + 2; i3++) {
                        aevVar.gK(8);
                    }
                    aevVar.MT();
                }
                if (aVar.bhl < 2) {
                    if (1 == aevVar.gK(1)) {
                        aevVar.gK(14);
                    }
                    if (aVar.bhl == 0 && 1 == aevVar.gK(1)) {
                        aevVar.gK(14);
                    }
                    if (1 == aevVar.gK(1)) {
                        if (gK == 0) {
                            aevVar.gK(5);
                        } else {
                            for (int i4 = 0; i4 < i; i4++) {
                                if (1 == aevVar.gK(1)) {
                                    aevVar.gK(5);
                                }
                            }
                        }
                    }
                }
            }
        }
        if (1 == aevVar.gK(1)) {
            aVar.bhk = aevVar.gK(3);
        }
        switch (aVar.bhi) {
            case 0:
                aVar.bcQ = 48000;
                break;
            case 1:
                aVar.bcQ = 44100;
                break;
            case 2:
                aVar.bcQ = 32000;
                break;
            case 3:
                switch (i2) {
                    case 0:
                        aVar.bcQ = 24000;
                        break;
                    case 1:
                        aVar.bcQ = 22050;
                        break;
                    case 2:
                        aVar.bcQ = 16000;
                        break;
                    case 3:
                        aVar.bcQ = 0;
                        break;
                }
        }
        if (aVar.bcQ == 0) {
            return null;
        }
        double d = aVar.bcQ;
        Double.isNaN(d);
        double d2 = aVar.bcS;
        Double.isNaN(d2);
        aVar.bcR = (int) ((d / 1536.0d) * d2 * 8.0d);
        this.aND.aO(position + aVar.bcS);
        return aVar;
    }

    private List<abd> Kg() throws IOException {
        int bA = agv.bA((this.aND.size() - this.aND.position()) / this.bcS);
        ArrayList arrayList = new ArrayList(bA);
        for (int i = 0; i < bA; i++) {
            final int i2 = this.bcS * i;
            arrayList.add(new abd() { // from class: com.googlecode.mp4parser.authoring.tracks.o.1
                @Override // def.abd
                public void c(WritableByteChannel writableByteChannel) throws IOException {
                    o.this.aND.transferTo(i2, o.this.bcS, writableByteChannel);
                }

                @Override // def.abd
                public long getSize() {
                    return o.this.bcS;
                }

                @Override // def.abd
                public ByteBuffer asByteBuffer() {
                    try {
                        return o.this.aND.l(i2, o.this.bcS);
                    } catch (IOException e) {
                        throw new RuntimeException(e);
                    }
                }
            });
        }
        return arrayList;
    }

    /* compiled from: EC3TrackImpl.java */
    public static class a extends acf.a {
        public int bcQ;
        public int bcR;
        public int bcS;
        public int bdB;
        public int bdC;
        public int bdD;

        @Override // def.acf.a
        public String toString() {
            return "BitStreamInfo{frameSize=" + this.bcS + ", substreamid=" + this.bdB + ", bitrate=" + this.bcR + ", samplerate=" + this.bcQ + ", strmtyp=" + this.bdC + ", chanmap=" + this.bdD + '}';
        }
    }

    public String toString() {
        return "EC3TrackImpl{bitrate=" + this.bcR + ", bitStreamInfos=" + this.bdz + '}';
    }
}
