package com.googlecode.mp4parser.authoring.tracks;

import def.aap;
import def.aay;
import def.abd;
import def.abg;
import def.aer;
import def.aet;
import def.aev;
import def.aex;
import def.afa;
import def.afh;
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
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;

/* compiled from: AACTrackImpl.java */
/* loaded from: classes.dex */
public class a extends aay {
    static Map<Integer, String> bbO = new HashMap();
    public static Map<Integer, Integer> bbP;
    private aap aND;
    private List<abd> aNE;
    uk baO;
    abg baT;
    long[] bbQ;
    C0029a bbR;
    int bbS;
    long bbT;
    long bbU;
    private String lang;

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

    static {
        bbO.put(1, "AAC Main");
        bbO.put(2, "AAC LC (Low Complexity)");
        bbO.put(3, "AAC SSR (Scalable Sample Rate)");
        bbO.put(4, "AAC LTP (Long Term Prediction)");
        bbO.put(5, "SBR (Spectral Band Replication)");
        bbO.put(6, "AAC Scalable");
        bbO.put(7, "TwinVQ");
        bbO.put(8, "CELP (Code Excited Linear Prediction)");
        bbO.put(9, "HXVC (Harmonic Vector eXcitation Coding)");
        bbO.put(10, "Reserved");
        bbO.put(11, "Reserved");
        bbO.put(12, "TTSI (Text-To-Speech Interface)");
        bbO.put(13, "Main Synthesis");
        bbO.put(14, "Wavetable Synthesis");
        bbO.put(15, "General MIDI");
        bbO.put(16, "Algorithmic Synthesis and Audio Effects");
        bbO.put(17, "ER (Error Resilient) AAC LC");
        bbO.put(18, "Reserved");
        bbO.put(19, "ER AAC LTP");
        bbO.put(20, "ER AAC Scalable");
        bbO.put(21, "ER TwinVQ");
        bbO.put(22, "ER BSAC (Bit-Sliced Arithmetic Coding)");
        bbO.put(23, "ER AAC LD (Low Delay)");
        bbO.put(24, "ER CELP");
        bbO.put(25, "ER HVXC");
        bbO.put(26, "ER HILN (Harmonic and Individual Lines plus Noise)");
        bbO.put(27, "ER Parametric");
        bbO.put(28, "SSC (SinuSoidal Coding)");
        bbO.put(29, "PS (Parametric Stereo)");
        bbO.put(30, "MPEG Surround");
        bbO.put(31, "(Escape value)");
        bbO.put(32, "Layer-1");
        bbO.put(33, "Layer-2");
        bbO.put(34, "Layer-3");
        bbO.put(35, "DST (Direct Stream Transfer)");
        bbO.put(36, "ALS (Audio Lossless)");
        bbO.put(37, "SLS (Scalable LosslesS)");
        bbO.put(38, "SLS non-core");
        bbO.put(39, "ER AAC ELD (Enhanced Low Delay)");
        bbO.put(40, "SMR (Symbolic Music Representation) Simple");
        bbO.put(41, "SMR Main");
        bbO.put(42, "USAC (Unified Speech and Audio Coding) (no SBR)");
        bbO.put(43, "SAOC (Spatial Audio Object Coding)");
        bbO.put(44, "LD MPEG Surround");
        bbO.put(45, "USAC");
        bbP = new HashMap();
        bbP.put(96000, 0);
        bbP.put(88200, 1);
        bbP.put(64000, 2);
        bbP.put(48000, 3);
        bbP.put(44100, 4);
        bbP.put(32000, 5);
        bbP.put(24000, 6);
        bbP.put(22050, 7);
        bbP.put(16000, 8);
        bbP.put(12000, 9);
        bbP.put(11025, 10);
        bbP.put(8000, 11);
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
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.aND.close();
    }

    public a(aap aapVar) throws IOException {
        this(aapVar, "eng");
    }

    public a(aap aapVar, String str) throws IOException {
        super(aapVar.toString());
        this.baT = new abg();
        this.lang = "eng";
        this.lang = str;
        this.aND = aapVar;
        this.aNE = new ArrayList();
        this.bbR = c(aapVar);
        double d = this.bbR.bcb;
        Double.isNaN(d);
        double d2 = d / 1024.0d;
        double size = this.aNE.size();
        Double.isNaN(size);
        double d3 = size / d2;
        LinkedList linkedList = new LinkedList();
        Iterator<abd> it = this.aNE.iterator();
        long j = 0;
        while (true) {
            int i = 0;
            if (!it.hasNext()) {
                break;
            }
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
        }
        Double.isNaN(j * 8);
        this.bbU = (int) (r0 / d3);
        this.bbS = 1536;
        this.baO = new uk();
        wg wgVar = new wg(wg.aNK);
        if (this.bbR.bcc == 7) {
            wgVar.ei(8);
        } else {
            wgVar.ei(this.bbR.bcc);
        }
        wgVar.aI(this.bbR.bcb);
        wgVar.eh(1);
        wgVar.dN(16);
        aer aerVar = new aer();
        afa afaVar = new afa();
        afaVar.gP(0);
        afh afhVar = new afh();
        afhVar.gX(2);
        afaVar.a(afhVar);
        aex aexVar = new aex();
        aexVar.gL(64);
        aexVar.setStreamType(5);
        aexVar.gN(this.bbS);
        aexVar.bl(this.bbT);
        aexVar.bj(this.bbU);
        aet aetVar = new aet();
        aetVar.gG(2);
        aetVar.gH(this.bbR.bbY);
        aetVar.gJ(this.bbR.bcc);
        aexVar.a(aetVar);
        afaVar.a(aexVar);
        ByteBuffer MM = afaVar.MM();
        aerVar.a(afaVar);
        aerVar.C(MM);
        wgVar.b(aerVar);
        this.baO.b(wgVar);
        this.baT.setCreationTime(new Date());
        this.baT.b(new Date());
        this.baT.setLanguage(str);
        this.baT.setVolume(1.0f);
        this.baT.ai(this.bbR.bcb);
        this.bbQ = new long[this.aNE.size()];
        Arrays.fill(this.bbQ, 1024L);
    }

    @Override // def.abf
    public uk Dk() {
        return this.baO;
    }

    @Override // def.abf
    public long[] JZ() {
        return this.bbQ;
    }

    @Override // def.abf
    public abg Ka() {
        return this.baT;
    }

    @Override // def.abf
    public List<abd> JY() {
        return this.aNE;
    }

    /* compiled from: AACTrackImpl.java */
    /* renamed from: com.googlecode.mp4parser.authoring.tracks.a$a, reason: collision with other inner class name */
    class C0029a {
        int aMz;
        int bbY;
        int bbZ;
        int bca;
        int bcb;
        int bcc;
        int bcd;
        int bce;
        int bcf;
        int bcg;
        int bch;
        int bci;
        int home;
        int profile;

        C0029a() {
        }

        int getSize() {
            return (this.bca == 0 ? 2 : 0) + 7;
        }
    }

    private C0029a b(aap aapVar) throws IOException {
        C0029a c0029a = new C0029a();
        ByteBuffer allocate = ByteBuffer.allocate(7);
        while (allocate.position() < 7) {
            if (aapVar.read(allocate) == -1) {
                return null;
            }
        }
        aev aevVar = new aev((ByteBuffer) allocate.rewind());
        if (aevVar.gK(12) != 4095) {
            throw new IOException("Expected Start Word 0xfff");
        }
        c0029a.bbZ = aevVar.gK(1);
        c0029a.aMz = aevVar.gK(2);
        c0029a.bca = aevVar.gK(1);
        c0029a.profile = aevVar.gK(2) + 1;
        c0029a.bbY = aevVar.gK(4);
        c0029a.bcb = bbP.get(Integer.valueOf(c0029a.bbY)).intValue();
        aevVar.gK(1);
        c0029a.bcc = aevVar.gK(3);
        c0029a.bcd = aevVar.gK(1);
        c0029a.home = aevVar.gK(1);
        c0029a.bce = aevVar.gK(1);
        c0029a.bcf = aevVar.gK(1);
        c0029a.bcg = aevVar.gK(13);
        c0029a.bch = aevVar.gK(11);
        c0029a.bci = aevVar.gK(2) + 1;
        if (c0029a.bci != 1) {
            throw new IOException("This muxer can only work with 1 AAC frame per ADTS frame");
        }
        if (c0029a.bca == 0) {
            aapVar.read(ByteBuffer.allocate(2));
        }
        return c0029a;
    }

    private C0029a c(aap aapVar) throws IOException {
        C0029a c0029a = null;
        while (true) {
            C0029a b = b(aapVar);
            if (b == null) {
                return c0029a;
            }
            if (c0029a == null) {
                c0029a = b;
            }
            final long position = aapVar.position();
            final long size = b.bcg - b.getSize();
            this.aNE.add(new abd() { // from class: com.googlecode.mp4parser.authoring.tracks.a.1
                @Override // def.abd
                public void c(WritableByteChannel writableByteChannel) throws IOException {
                    a.this.aND.transferTo(position, size, writableByteChannel);
                }

                @Override // def.abd
                public long getSize() {
                    return size;
                }

                @Override // def.abd
                public ByteBuffer asByteBuffer() {
                    try {
                        return a.this.aND.l(position, size);
                    } catch (IOException e) {
                        throw new RuntimeException(e);
                    }
                }
            });
            aapVar.aO((aapVar.position() + b.bcg) - b.getSize());
        }
    }

    public String toString() {
        return "AACTrackImpl{sampleRate=" + this.bbR.bcb + ", channelconfig=" + this.bbR.bcc + '}';
    }
}
