package com.googlecode.mp4parser.authoring.tracks;

import def.aap;
import def.aay;
import def.abd;
import def.abe;
import def.abg;
import def.aer;
import def.aev;
import def.aex;
import def.afa;
import def.afh;
import def.uk;
import def.wg;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.Date;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

/* compiled from: MP3TrackImpl.java */
/* loaded from: classes.dex */
public class p extends aay {
    private static final int[] bfA = {44100, 48000, 32000, 0};
    private static final int[] bfB = {0, 32000, 40000, 48000, 56000, 64000, 80000, 96000, 112000, 128000, 160000, 192000, 224000, 256000, 320000, 0};
    private static final int bfC = 1152;
    private static final int bfD = 107;
    private static final int bfE = 5;
    private static final int bfy = 3;
    private static final int bfz = 1;
    private final aap aND;
    private List<abd> aNE;
    uk baO;
    abg baT;
    long bbT;
    long bbU;
    a bfF;
    private long[] bfG;

    @Override // def.abf
    public String getHandler() {
        return "soun";
    }

    public String toString() {
        return "MP3TrackImpl";
    }

    public p(aap aapVar) throws IOException {
        this(aapVar, "eng");
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.aND.close();
    }

    public p(aap aapVar, String str) throws IOException {
        super(aapVar.toString());
        this.baT = new abg();
        this.aND = aapVar;
        this.aNE = new LinkedList();
        this.bfF = d(aapVar);
        double d = this.bfF.bcb;
        Double.isNaN(d);
        double d2 = d / 1152.0d;
        double size = this.aNE.size();
        Double.isNaN(size);
        double d3 = size / d2;
        LinkedList linkedList = new LinkedList();
        Iterator<abd> it = this.aNE.iterator();
        long j = 0;
        while (true) {
            int i = 0;
            if (it.hasNext()) {
                int size2 = (int) it.next().getSize();
                j += size2;
                linkedList.add(Integer.valueOf(size2));
                while (linkedList.size() > d2) {
                    linkedList.pop();
                }
                if (linkedList.size() == ((int) d2)) {
                    Iterator it2 = linkedList.iterator();
                    while (it2.hasNext()) {
                        i += ((Integer) it2.next()).intValue();
                    }
                    double d4 = i;
                    Double.isNaN(d4);
                    double size3 = linkedList.size();
                    Double.isNaN(size3);
                    if (((d4 * 8.0d) / size3) * d2 > this.bbT) {
                        this.bbT = (int) r7;
                    }
                }
            } else {
                Double.isNaN(j * 8);
                this.bbU = (int) (r0 / d3);
                this.baO = new uk();
                wg wgVar = new wg(wg.aNK);
                wgVar.ei(this.bfF.aNV);
                wgVar.aI(this.bfF.bcb);
                wgVar.eh(1);
                wgVar.dN(16);
                aer aerVar = new aer();
                afa afaVar = new afa();
                afaVar.gP(0);
                afh afhVar = new afh();
                afhVar.gX(2);
                afaVar.a(afhVar);
                aex aexVar = new aex();
                aexVar.gL(107);
                aexVar.setStreamType(5);
                aexVar.bl(this.bbT);
                aexVar.bj(this.bbU);
                afaVar.a(aexVar);
                aerVar.C(afaVar.MM());
                wgVar.b(aerVar);
                this.baO.b(wgVar);
                this.baT.setCreationTime(new Date());
                this.baT.b(new Date());
                this.baT.setLanguage(str);
                this.baT.setVolume(1.0f);
                this.baT.ai(this.bfF.bcb);
                this.bfG = new long[this.aNE.size()];
                Arrays.fill(this.bfG, 1152L);
                return;
            }
        }
    }

    @Override // def.abf
    public uk Dk() {
        return this.baO;
    }

    @Override // def.abf
    public long[] JZ() {
        return this.bfG;
    }

    @Override // def.abf
    public abg Ka() {
        return this.baT;
    }

    @Override // def.abf
    public List<abd> JY() {
        return this.aNE;
    }

    /* compiled from: MP3TrackImpl.java */
    class a {
        int aMz;
        int aNV;
        int bbY;
        int bbZ;
        int bca;
        int bcb;
        int bfH;
        int bfI;
        int bfJ;
        int padding;

        a() {
        }

        int KC() {
            return ((this.bfI * 144) / this.bcb) + this.padding;
        }
    }

    private a d(aap aapVar) throws IOException {
        a aVar = null;
        while (true) {
            long position = aapVar.position();
            a e = e(aapVar);
            if (e == null) {
                return aVar;
            }
            if (aVar == null) {
                aVar = e;
            }
            aapVar.aO(position);
            ByteBuffer allocate = ByteBuffer.allocate(e.KC());
            aapVar.read(allocate);
            allocate.rewind();
            this.aNE.add(new abe(allocate));
        }
    }

    private a e(aap aapVar) throws IOException {
        a aVar = new a();
        ByteBuffer allocate = ByteBuffer.allocate(4);
        while (allocate.position() < 4) {
            if (aapVar.read(allocate) == -1) {
                return null;
            }
        }
        aev aevVar = new aev((ByteBuffer) allocate.rewind());
        if (aevVar.gK(11) != 2047) {
            throw new IOException("Expected Start Word 0x7ff");
        }
        aVar.bbZ = aevVar.gK(2);
        if (aVar.bbZ != 3) {
            throw new IOException("Expected MPEG Version 1 (ISO/IEC 11172-3)");
        }
        aVar.aMz = aevVar.gK(2);
        if (aVar.aMz != 1) {
            throw new IOException("Expected Layer III");
        }
        aVar.bca = aevVar.gK(1);
        aVar.bfH = aevVar.gK(4);
        aVar.bfI = bfB[aVar.bfH];
        if (aVar.bfI == 0) {
            throw new IOException("Unexpected (free/bad) bit rate");
        }
        aVar.bbY = aevVar.gK(2);
        aVar.bcb = bfA[aVar.bbY];
        if (aVar.bcb == 0) {
            throw new IOException("Unexpected (reserved) sample rate frequency");
        }
        aVar.padding = aevVar.gK(1);
        aevVar.gK(1);
        aVar.bfJ = aevVar.gK(2);
        aVar.aNV = aVar.bfJ == 3 ? 1 : 2;
        return aVar;
    }
}
