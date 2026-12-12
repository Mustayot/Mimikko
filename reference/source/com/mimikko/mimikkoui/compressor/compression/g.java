package com.mimikko.mimikkoui.compressor.compression;

import android.annotation.TargetApi;
import android.media.MediaCodec;
import android.media.MediaFormat;
import com.umeng.socialize.net.utils.SocializeProtocolConstants;
import def.aer;
import def.aet;
import def.aex;
import def.afa;
import def.afh;
import def.bms;
import def.ss;
import def.uk;
import def.uq;
import def.ve;
import def.wg;
import def.wl;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.Map;

/* compiled from: Track.java */
@TargetApi(16)
/* loaded from: classes.dex */
public class g {
    private static Map<Integer, Integer> bbP = new HashMap();
    private float aLt;
    private long aMy;
    private ss bTn;
    private LinkedList<Integer> bTo;
    private uk baO;
    private int biI;
    private long duration;
    private String handler;
    private int height;
    private int width;
    private ArrayList<e> bgb = new ArrayList<>();
    private Date creationTime = new Date();
    private ArrayList<Long> bTp = new ArrayList<>();
    private boolean bTq = false;
    private long bTr = 0;
    private boolean bTs = true;

    static {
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
    }

    public g(int i, MediaFormat mediaFormat, boolean z) throws Exception {
        this.aMy = 0L;
        this.duration = 0L;
        this.bTn = null;
        this.baO = null;
        this.bTo = null;
        this.aLt = 0.0f;
        this.aMy = i;
        if (!z) {
            this.bTp.add(3015L);
            this.duration = 3015L;
            this.width = mediaFormat.getInteger(SocializeProtocolConstants.WIDTH);
            this.height = mediaFormat.getInteger(SocializeProtocolConstants.HEIGHT);
            this.biI = 90000;
            this.bTo = new LinkedList<>();
            this.handler = "vide";
            this.bTn = new ve();
            this.baO = new uk();
            String string = mediaFormat.getString("mime");
            if (string.equals(MediaController.MIME_TYPE)) {
                wl wlVar = new wl(wl.aNK);
                wlVar.eh(1);
                wlVar.eq(24);
                wlVar.ep(1);
                wlVar.n(72.0d);
                wlVar.o(72.0d);
                wlVar.setWidth(this.width);
                wlVar.setHeight(this.height);
                bms bmsVar = new bms();
                if (mediaFormat.getByteBuffer("csd-0") != null) {
                    ArrayList arrayList = new ArrayList();
                    ByteBuffer byteBuffer = mediaFormat.getByteBuffer("csd-0");
                    byteBuffer.position(4);
                    byte[] bArr = new byte[byteBuffer.remaining()];
                    byteBuffer.get(bArr);
                    arrayList.add(bArr);
                    ArrayList arrayList2 = new ArrayList();
                    ByteBuffer byteBuffer2 = mediaFormat.getByteBuffer("csd-1");
                    byteBuffer2.position(4);
                    byte[] bArr2 = new byte[byteBuffer2.remaining()];
                    byteBuffer2.get(bArr2);
                    arrayList2.add(bArr2);
                    bmsVar.bI(arrayList);
                    bmsVar.bJ(arrayList2);
                }
                bmsVar.pF(13);
                bmsVar.pD(100);
                bmsVar.pI(-1);
                bmsVar.pJ(-1);
                bmsVar.pH(-1);
                bmsVar.pC(1);
                bmsVar.pG(3);
                bmsVar.pE(0);
                wlVar.b(bmsVar);
                this.baO.b(wlVar);
                return;
            }
            if (string.equals("video/mp4v")) {
                wl wlVar2 = new wl(wl.aMD);
                wlVar2.eh(1);
                wlVar2.eq(24);
                wlVar2.ep(1);
                wlVar2.n(72.0d);
                wlVar2.o(72.0d);
                wlVar2.setWidth(this.width);
                wlVar2.setHeight(this.height);
                this.baO.b(wlVar2);
                return;
            }
            return;
        }
        this.bTp.add(1024L);
        this.duration = 1024L;
        this.aLt = 1.0f;
        this.biI = mediaFormat.getInteger("sample-rate");
        this.handler = "soun";
        this.bTn = new uq();
        this.baO = new uk();
        wg wgVar = new wg(wg.aNK);
        wgVar.ei(mediaFormat.getInteger("channel-count"));
        wgVar.aI(mediaFormat.getInteger("sample-rate"));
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
        aexVar.gN(1536);
        aexVar.bl(96000L);
        aexVar.bj(96000L);
        aet aetVar = new aet();
        aetVar.gG(2);
        aetVar.gH(bbP.get(Integer.valueOf((int) wgVar.Ei())).intValue());
        aetVar.gJ(wgVar.getChannelCount());
        aexVar.a(aetVar);
        afaVar.a(aexVar);
        ByteBuffer MM = afaVar.MM();
        aerVar.a(afaVar);
        aerVar.C(MM);
        wgVar.b(aerVar);
        this.baO.b(wgVar);
    }

    public long DK() {
        return this.aMy;
    }

    public void a(long j, MediaCodec.BufferInfo bufferInfo) {
        boolean z = (this.bTq || (bufferInfo.flags & 1) == 0) ? false : true;
        this.bgb.add(new e(j, bufferInfo.size));
        if (this.bTo != null && z) {
            this.bTo.add(Integer.valueOf(this.bgb.size()));
        }
        long j2 = bufferInfo.presentationTimeUs - this.bTr;
        this.bTr = bufferInfo.presentationTimeUs;
        long j3 = ((j2 * this.biI) + 500000) / 1000000;
        if (!this.bTs) {
            this.bTp.add(this.bTp.size() - 1, Long.valueOf(j3));
            this.duration += j3;
        }
        this.bTs = false;
    }

    public ArrayList<e> aai() {
        return this.bgb;
    }

    public long getDuration() {
        return this.duration;
    }

    public String getHandler() {
        return this.handler;
    }

    public ss CG() {
        return this.bTn;
    }

    public uk Dk() {
        return this.baO;
    }

    public long[] JK() {
        if (this.bTo == null || this.bTo.isEmpty()) {
            return null;
        }
        long[] jArr = new long[this.bTo.size()];
        for (int i = 0; i < this.bTo.size(); i++) {
            jArr[i] = this.bTo.get(i).intValue();
        }
        return jArr;
    }

    public int Mg() {
        return this.biI;
    }

    public Date getCreationTime() {
        return this.creationTime;
    }

    public int getWidth() {
        return this.width;
    }

    public int getHeight() {
        return this.height;
    }

    public float getVolume() {
        return this.aLt;
    }

    public ArrayList<Long> aaj() {
        return this.bTp;
    }

    public boolean aak() {
        return this.bTq;
    }
}
