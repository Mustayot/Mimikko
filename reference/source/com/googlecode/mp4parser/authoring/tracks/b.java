package com.googlecode.mp4parser.authoring.tracks;

import def.aap;
import def.aay;
import def.abd;
import def.abg;
import def.acb;
import def.aev;
import def.ta;
import def.uj;
import def.uk;
import def.us;
import def.wg;
import java.io.IOException;
import java.lang.reflect.Array;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.List;

/* compiled from: AC3TrackImpl.java */
/* loaded from: classes.dex */
public class b extends aay {
    static int[][][][] bcj = (int[][][][]) Array.newInstance((Class<?>) int.class, 19, 2, 3, 2);
    private final aap aND;
    private List<abd> aNE;
    private uk baO;
    private abg baT;
    private long[] bck;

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

    public b(aap aapVar) throws IOException {
        this(aapVar, "eng");
    }

    public b(aap aapVar, String str) throws IOException {
        super(aapVar.toString());
        this.baT = new abg();
        this.aND = aapVar;
        this.baT.setLanguage(str);
        this.aNE = Kg();
        this.baO = new uk();
        wg Kf = Kf();
        this.baO.b(Kf);
        this.baT.setCreationTime(new Date());
        this.baT.b(new Date());
        this.baT.setLanguage(str);
        this.baT.ai(Kf.Ei());
        this.baT.setVolume(1.0f);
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
    public synchronized long[] JZ() {
        return this.bck;
    }

    @Override // def.abf
    public abg Ka() {
        return this.baT;
    }

    private wg Kf() throws IOException {
        int i;
        aev aevVar = new aev(this.aNE.get(0).asByteBuffer());
        if (aevVar.gK(16) != 2935) {
            throw new RuntimeException("Stream doesn't seem to be AC3");
        }
        aevVar.gK(16);
        int gK = aevVar.gK(2);
        switch (gK) {
            case 0:
                i = 48000;
                break;
            case 1:
                i = 44100;
                break;
            case 2:
                i = 32000;
                break;
            default:
                throw new RuntimeException("Unsupported Sample Rate");
        }
        int gK2 = aevVar.gK(6);
        int gK3 = aevVar.gK(5);
        int gK4 = aevVar.gK(3);
        int gK5 = aevVar.gK(3);
        if (gK3 == 16) {
            throw new RuntimeException("You cannot read E-AC-3 track with AC3TrackImpl.class - user EC3TrackImpl.class");
        }
        if (gK3 == 9) {
            i /= 2;
        } else if (gK3 != 8 && gK3 != 6) {
            throw new RuntimeException("Unsupported bsid");
        }
        if (gK5 != 1 && (gK5 & 1) == 1) {
            aevVar.gK(2);
        }
        if ((gK5 & 4) != 0) {
            aevVar.gK(2);
        }
        if (gK5 == 2) {
            aevVar.gK(2);
        }
        switch (gK5) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
                int gK6 = aevVar.gK(1);
                wg wgVar = new wg(wg.aNO);
                wgVar.ei(2);
                wgVar.aI(i);
                wgVar.eh(1);
                wgVar.dN(16);
                acb acbVar = new acb();
                acbVar.fD(gK5);
                acbVar.fF(gK2 >> 1);
                acbVar.fB(gK3);
                acbVar.fC(gK4);
                acbVar.fA(gK);
                acbVar.fE(gK6);
                acbVar.dz(0);
                wgVar.b(acbVar);
                return wgVar;
            default:
                throw new RuntimeException("Unsupported acmod");
        }
    }

    private int aR(int i, int i2) {
        int i3 = i >>> 1;
        int i4 = i & 1;
        if (i3 > 18 || i4 > 1 || i2 > 2) {
            throw new RuntimeException("Cannot determine framesize of current sample");
        }
        return bcj[i3][i4][i2][1] * 2;
    }

    /* compiled from: AC3TrackImpl.java */
    class a implements abd {
        private final aap aND;
        private final long size;
        private final long start;

        public a(long j, long j2, aap aapVar) {
            this.start = j;
            this.size = j2;
            this.aND = aapVar;
        }

        @Override // def.abd
        public void c(WritableByteChannel writableByteChannel) throws IOException {
            this.aND.transferTo(this.start, this.size, writableByteChannel);
        }

        @Override // def.abd
        public long getSize() {
            return this.size;
        }

        @Override // def.abd
        public ByteBuffer asByteBuffer() {
            try {
                return this.aND.l(this.start, this.size);
            } catch (IOException e) {
                throw new RuntimeException(e);
            }
        }
    }

    private List<abd> Kg() throws IOException {
        ByteBuffer allocate = ByteBuffer.allocate(5);
        ArrayList arrayList = new ArrayList();
        while (-1 != this.aND.read(allocate)) {
            long aR = aR(allocate.get(4) & 63, allocate.get(4) >> 6);
            arrayList.add(new a(this.aND.position() - 5, aR, this.aND));
            this.aND.aO((this.aND.position() - 5) + aR);
            allocate.rewind();
        }
        this.bck = new long[arrayList.size()];
        Arrays.fill(this.bck, 1536L);
        return arrayList;
    }

    static {
        bcj[0][0][0][0] = 32;
        bcj[0][1][0][0] = 32;
        bcj[0][0][0][1] = 64;
        bcj[0][1][0][1] = 64;
        bcj[1][0][0][0] = 40;
        bcj[1][1][0][0] = 40;
        bcj[1][0][0][1] = 80;
        bcj[1][1][0][1] = 80;
        bcj[2][0][0][0] = 48;
        bcj[2][1][0][0] = 48;
        bcj[2][0][0][1] = 96;
        bcj[2][1][0][1] = 96;
        bcj[3][0][0][0] = 56;
        bcj[3][1][0][0] = 56;
        bcj[3][0][0][1] = 112;
        bcj[3][1][0][1] = 112;
        bcj[4][0][0][0] = 64;
        bcj[4][1][0][0] = 64;
        bcj[4][0][0][1] = 128;
        bcj[4][1][0][1] = 128;
        bcj[5][0][0][0] = 80;
        bcj[5][1][0][0] = 80;
        bcj[5][0][0][1] = 160;
        bcj[5][1][0][1] = 160;
        bcj[6][0][0][0] = 96;
        bcj[6][1][0][0] = 96;
        bcj[6][0][0][1] = 192;
        bcj[6][1][0][1] = 192;
        bcj[7][0][0][0] = 112;
        bcj[7][1][0][0] = 112;
        bcj[7][0][0][1] = 224;
        bcj[7][1][0][1] = 224;
        bcj[8][0][0][0] = 128;
        bcj[8][1][0][0] = 128;
        bcj[8][0][0][1] = 256;
        bcj[8][1][0][1] = 256;
        bcj[9][0][0][0] = 160;
        bcj[9][1][0][0] = 160;
        bcj[9][0][0][1] = 320;
        bcj[9][1][0][1] = 320;
        bcj[10][0][0][0] = 192;
        bcj[10][1][0][0] = 192;
        bcj[10][0][0][1] = 384;
        bcj[10][1][0][1] = 384;
        bcj[11][0][0][0] = 224;
        bcj[11][1][0][0] = 224;
        bcj[11][0][0][1] = 448;
        bcj[11][1][0][1] = 448;
        bcj[12][0][0][0] = 256;
        bcj[12][1][0][0] = 256;
        bcj[12][0][0][1] = 512;
        bcj[12][1][0][1] = 512;
        bcj[13][0][0][0] = 320;
        bcj[13][1][0][0] = 320;
        bcj[13][0][0][1] = 640;
        bcj[13][1][0][1] = 640;
        bcj[14][0][0][0] = 384;
        bcj[14][1][0][0] = 384;
        bcj[14][0][0][1] = 768;
        bcj[14][1][0][1] = 768;
        bcj[15][0][0][0] = 448;
        bcj[15][1][0][0] = 448;
        bcj[15][0][0][1] = 896;
        bcj[15][1][0][1] = 896;
        bcj[16][0][0][0] = 512;
        bcj[16][1][0][0] = 512;
        bcj[16][0][0][1] = 1024;
        bcj[16][1][0][1] = 1024;
        bcj[17][0][0][0] = 576;
        bcj[17][1][0][0] = 576;
        bcj[17][0][0][1] = 1152;
        bcj[17][1][0][1] = 1152;
        bcj[18][0][0][0] = 640;
        bcj[18][1][0][0] = 640;
        bcj[18][0][0][1] = 1280;
        bcj[18][1][0][1] = 1280;
        bcj[0][0][1][0] = 32;
        bcj[0][1][1][0] = 32;
        bcj[0][0][1][1] = 69;
        bcj[0][1][1][1] = 70;
        bcj[1][0][1][0] = 40;
        bcj[1][1][1][0] = 40;
        bcj[1][0][1][1] = 87;
        bcj[1][1][1][1] = 88;
        bcj[2][0][1][0] = 48;
        bcj[2][1][1][0] = 48;
        bcj[2][0][1][1] = 104;
        bcj[2][1][1][1] = 105;
        bcj[3][0][1][0] = 56;
        bcj[3][1][1][0] = 56;
        bcj[3][0][1][1] = 121;
        bcj[3][1][1][1] = 122;
        bcj[4][0][1][0] = 64;
        bcj[4][1][1][0] = 64;
        bcj[4][0][1][1] = 139;
        bcj[4][1][1][1] = 140;
        bcj[5][0][1][0] = 80;
        bcj[5][1][1][0] = 80;
        bcj[5][0][1][1] = 174;
        bcj[5][1][1][1] = 175;
        bcj[6][0][1][0] = 96;
        bcj[6][1][1][0] = 96;
        bcj[6][0][1][1] = 208;
        bcj[6][1][1][1] = 209;
        bcj[7][0][1][0] = 112;
        bcj[7][1][1][0] = 112;
        bcj[7][0][1][1] = 243;
        bcj[7][1][1][1] = 244;
        bcj[8][0][1][0] = 128;
        bcj[8][1][1][0] = 128;
        bcj[8][0][1][1] = 278;
        bcj[8][1][1][1] = 279;
        bcj[9][0][1][0] = 160;
        bcj[9][1][1][0] = 160;
        bcj[9][0][1][1] = 348;
        bcj[9][1][1][1] = 349;
        bcj[10][0][1][0] = 192;
        bcj[10][1][1][0] = 192;
        bcj[10][0][1][1] = 417;
        bcj[10][1][1][1] = 418;
        bcj[11][0][1][0] = 224;
        bcj[11][1][1][0] = 224;
        bcj[11][0][1][1] = 487;
        bcj[11][1][1][1] = 488;
        bcj[12][0][1][0] = 256;
        bcj[12][1][1][0] = 256;
        bcj[12][0][1][1] = 557;
        bcj[12][1][1][1] = 558;
        bcj[13][0][1][0] = 320;
        bcj[13][1][1][0] = 320;
        bcj[13][0][1][1] = 696;
        bcj[13][1][1][1] = 697;
        bcj[14][0][1][0] = 384;
        bcj[14][1][1][0] = 384;
        bcj[14][0][1][1] = 835;
        bcj[14][1][1][1] = 836;
        bcj[15][0][1][0] = 448;
        bcj[15][1][1][0] = 448;
        bcj[15][0][1][1] = 975;
        bcj[15][1][1][1] = 975;
        bcj[16][0][1][0] = 512;
        bcj[16][1][1][0] = 512;
        bcj[16][0][1][1] = 1114;
        bcj[16][1][1][1] = 1115;
        bcj[17][0][1][0] = 576;
        bcj[17][1][1][0] = 576;
        bcj[17][0][1][1] = 1253;
        bcj[17][1][1][1] = 1254;
        bcj[18][0][1][0] = 640;
        bcj[18][1][1][0] = 640;
        bcj[18][0][1][1] = 1393;
        bcj[18][1][1][1] = 1394;
        bcj[0][0][2][0] = 32;
        bcj[0][1][2][0] = 32;
        bcj[0][0][2][1] = 96;
        bcj[0][1][2][1] = 96;
        bcj[1][0][2][0] = 40;
        bcj[1][1][2][0] = 40;
        bcj[1][0][2][1] = 120;
        bcj[1][1][2][1] = 120;
        bcj[2][0][2][0] = 48;
        bcj[2][1][2][0] = 48;
        bcj[2][0][2][1] = 144;
        bcj[2][1][2][1] = 144;
        bcj[3][0][2][0] = 56;
        bcj[3][1][2][0] = 56;
        bcj[3][0][2][1] = 168;
        bcj[3][1][2][1] = 168;
        bcj[4][0][2][0] = 64;
        bcj[4][1][2][0] = 64;
        bcj[4][0][2][1] = 192;
        bcj[4][1][2][1] = 192;
        bcj[5][0][2][0] = 80;
        bcj[5][1][2][0] = 80;
        bcj[5][0][2][1] = 240;
        bcj[5][1][2][1] = 240;
        bcj[6][0][2][0] = 96;
        bcj[6][1][2][0] = 96;
        bcj[6][0][2][1] = 288;
        bcj[6][1][2][1] = 288;
        bcj[7][0][2][0] = 112;
        bcj[7][1][2][0] = 112;
        bcj[7][0][2][1] = 336;
        bcj[7][1][2][1] = 336;
        bcj[8][0][2][0] = 128;
        bcj[8][1][2][0] = 128;
        bcj[8][0][2][1] = 384;
        bcj[8][1][2][1] = 384;
        bcj[9][0][2][0] = 160;
        bcj[9][1][2][0] = 160;
        bcj[9][0][2][1] = 480;
        bcj[9][1][2][1] = 480;
        bcj[10][0][2][0] = 192;
        bcj[10][1][2][0] = 192;
        bcj[10][0][2][1] = 576;
        bcj[10][1][2][1] = 576;
        bcj[11][0][2][0] = 224;
        bcj[11][1][2][0] = 224;
        bcj[11][0][2][1] = 672;
        bcj[11][1][2][1] = 672;
        bcj[12][0][2][0] = 256;
        bcj[12][1][2][0] = 256;
        bcj[12][0][2][1] = 768;
        bcj[12][1][2][1] = 768;
        bcj[13][0][2][0] = 320;
        bcj[13][1][2][0] = 320;
        bcj[13][0][2][1] = 960;
        bcj[13][1][2][1] = 960;
        bcj[14][0][2][0] = 384;
        bcj[14][1][2][0] = 384;
        bcj[14][0][2][1] = 1152;
        bcj[14][1][2][1] = 1152;
        bcj[15][0][2][0] = 448;
        bcj[15][1][2][0] = 448;
        bcj[15][0][2][1] = 1344;
        bcj[15][1][2][1] = 1344;
        bcj[16][0][2][0] = 512;
        bcj[16][1][2][0] = 512;
        bcj[16][0][2][1] = 1536;
        bcj[16][1][2][1] = 1536;
        bcj[17][0][2][0] = 576;
        bcj[17][1][2][0] = 576;
        bcj[17][0][2][1] = 1728;
        bcj[17][1][2][1] = 1728;
        bcj[18][0][2][0] = 640;
        bcj[18][1][2][0] = 640;
        bcj[18][0][2][1] = 1920;
        bcj[18][1][2][1] = 1920;
    }
}
