package com.mimikko.mimikkoui.compressor.compression;

import android.annotation.TargetApi;
import android.media.MediaCodec;
import android.media.MediaFormat;
import android.support.v4.media.session.PlaybackStateCompat;
import def.aap;
import def.ahe;
import def.si;
import def.sl;
import def.so;
import def.sv;
import def.tb;
import def.td;
import def.tf;
import def.tg;
import def.tk;
import def.tp;
import def.tv;
import def.tw;
import def.tx;
import def.tz;
import def.ua;
import def.ul;
import def.um;
import def.un;
import def.ur;
import def.uu;
import def.uv;
import def.ux;
import def.uy;
import def.wc;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.channels.WritableByteChannel;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;

/* compiled from: MP4Builder.java */
@TargetApi(16)
/* loaded from: classes.dex */
public class b {
    private a bSo = null;
    private c bSp = null;
    private FileOutputStream bSq = null;
    private FileChannel bay = null;
    private long bSr = 0;
    private long bSs = 0;
    private boolean bSt = true;
    private HashMap<g, long[]> bbb = new HashMap<>();
    private ByteBuffer bSu = null;

    public b a(c cVar) throws Exception {
        this.bSp = cVar;
        this.bSq = new FileOutputStream(cVar.aad());
        this.bay = this.bSq.getChannel();
        tk aaa = aaa();
        aaa.a(this.bay);
        this.bSr += aaa.getSize();
        this.bSs += this.bSr;
        this.bSo = new a();
        this.bSu = ByteBuffer.allocateDirect(4);
        return this;
    }

    private void ZZ() throws Exception {
        long position = this.bay.position();
        this.bay.position(this.bSo.BW());
        this.bSo.a(this.bay);
        this.bay.position(position);
        this.bSo.bZ(0L);
        this.bSo.ca(0L);
        this.bSq.flush();
    }

    public boolean a(int i, ByteBuffer byteBuffer, MediaCodec.BufferInfo bufferInfo, boolean z) throws Exception {
        if (this.bSt) {
            this.bSo.ca(0L);
            this.bSo.a(this.bay);
            this.bSo.bZ(this.bSr);
            this.bSr += 16;
            this.bSs += 16;
            this.bSt = false;
        }
        this.bSo.ca(this.bSo.BS() + bufferInfo.size);
        this.bSs += bufferInfo.size;
        boolean z2 = true;
        if (this.bSs >= PlaybackStateCompat.ACTION_PREPARE_FROM_MEDIA_ID) {
            ZZ();
            this.bSt = true;
            this.bSs -= PlaybackStateCompat.ACTION_PREPARE_FROM_MEDIA_ID;
        } else {
            z2 = false;
        }
        this.bSp.a(i, this.bSr, bufferInfo);
        byteBuffer.position(bufferInfo.offset + (z ? 0 : 4));
        byteBuffer.limit(bufferInfo.offset + bufferInfo.size);
        if (!z) {
            this.bSu.position(0);
            this.bSu.putInt(bufferInfo.size - 4);
            this.bSu.position(0);
            this.bay.write(this.bSu);
        }
        this.bay.write(byteBuffer);
        this.bSr += bufferInfo.size;
        if (z2) {
            this.bSq.flush();
        }
        return z2;
    }

    public int a(MediaFormat mediaFormat, boolean z) throws Exception {
        return this.bSp.a(mediaFormat, z);
    }

    public void cK(boolean z) throws Exception {
        if (this.bSo.BS() != 0) {
            ZZ();
        }
        Iterator<g> it = this.bSp.aac().iterator();
        while (it.hasNext()) {
            g next = it.next();
            ArrayList<e> aai = next.aai();
            long[] jArr = new long[aai.size()];
            for (int i = 0; i < jArr.length; i++) {
                jArr[i] = aai.get(i).getSize();
            }
            this.bbb.put(next, jArr);
        }
        c(this.bSp).a(this.bay);
        this.bSq.flush();
        this.bay.close();
        this.bSq.close();
    }

    protected tk aaa() {
        LinkedList linkedList = new LinkedList();
        linkedList.add("isom");
        linkedList.add("3gp4");
        return new tk("isom", 0L, linkedList);
    }

    /* compiled from: MP4Builder.java */
    private class a implements sv {
        private tb aKR;
        private long bSr;
        private long bbe;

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

        private a() {
            this.bbe = 1073741824L;
            this.bSr = 0L;
        }

        @Override // def.sv
        public tb BV() {
            return this.aKR;
        }

        @Override // def.sv
        public long BW() {
            return this.bSr;
        }

        public void bZ(long j) {
            this.bSr = j;
        }

        @Override // def.sv
        public void a(tb tbVar) {
            this.aKR = tbVar;
        }

        public void ca(long j) {
            this.bbe = j;
        }

        public long BS() {
            return this.bbe;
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
        }
    }

    public static long o(long j, long j2) {
        return j2 == 0 ? j : o(j2, j % j2);
    }

    public long b(c cVar) {
        long Mg = !cVar.aac().isEmpty() ? cVar.aac().iterator().next().Mg() : 0L;
        Iterator<g> it = cVar.aac().iterator();
        while (it.hasNext()) {
            Mg = o(it.next().Mg(), Mg);
        }
        return Mg;
    }

    protected tz c(c cVar) {
        tz tzVar = new tz();
        ua uaVar = new ua();
        uaVar.setCreationTime(new Date());
        uaVar.b(new Date());
        uaVar.a(ahe.boY);
        long b = b(cVar);
        Iterator<g> it = cVar.aac().iterator();
        long j = 0;
        while (it.hasNext()) {
            long duration = (it.next().getDuration() * b) / r7.Mg();
            if (duration > j) {
                j = duration;
            }
        }
        uaVar.setDuration(j);
        uaVar.ai(b);
        uaVar.aj(cVar.aac().size() + 1);
        tzVar.b(uaVar);
        Iterator<g> it2 = cVar.aac().iterator();
        while (it2.hasNext()) {
            tzVar.b(a(it2.next(), cVar));
        }
        return tzVar;
    }

    protected ux a(g gVar, c cVar) {
        ux uxVar = new ux();
        uy uyVar = new uy();
        uyVar.setEnabled(true);
        uyVar.bq(true);
        uyVar.br(true);
        if (gVar.aak()) {
            uyVar.a(ahe.boY);
        } else {
            uyVar.a(cVar.CK());
        }
        uyVar.dJ(0);
        uyVar.setCreationTime(gVar.getCreationTime());
        uyVar.setDuration((gVar.getDuration() * b(cVar)) / gVar.Mg());
        uyVar.m(gVar.getHeight());
        uyVar.l(gVar.getWidth());
        uyVar.dI(0);
        uyVar.b(new Date());
        uyVar.av(gVar.DK() + 1);
        uyVar.setVolume(gVar.getVolume());
        uxVar.b(uyVar);
        tv tvVar = new tv();
        uxVar.b(tvVar);
        tw twVar = new tw();
        twVar.setCreationTime(gVar.getCreationTime());
        twVar.setDuration(gVar.getDuration());
        twVar.ai(gVar.Mg());
        twVar.setLanguage("eng");
        tvVar.b(twVar);
        tp tpVar = new tp();
        tpVar.setName(gVar.aak() ? "SoundHandle" : "VideoHandle");
        tpVar.bt(gVar.getHandler());
        tvVar.b(tpVar);
        tx txVar = new tx();
        txVar.b(gVar.CG());
        tf tfVar = new tf();
        tg tgVar = new tg();
        tfVar.b(tgVar);
        td tdVar = new td();
        tdVar.setFlags(1);
        tgVar.b(tdVar);
        txVar.b(tfVar);
        txVar.b(a(gVar));
        tvVar.b(txVar);
        return uxVar;
    }

    protected sv a(g gVar) {
        um umVar = new um();
        a(gVar, umVar);
        b(gVar, umVar);
        c(gVar, umVar);
        d(gVar, umVar);
        e(gVar, umVar);
        f(gVar, umVar);
        return umVar;
    }

    protected void a(g gVar, um umVar) {
        umVar.b(gVar.Dk());
    }

    protected void b(g gVar, um umVar) {
        ArrayList arrayList = new ArrayList();
        Iterator<Long> it = gVar.aaj().iterator();
        uv.a aVar = null;
        while (it.hasNext()) {
            long longValue = it.next().longValue();
            if (aVar != null && aVar.DH() == longValue) {
                aVar.at(aVar.getCount() + 1);
            } else {
                aVar = new uv.a(1L, longValue);
                arrayList.add(aVar);
            }
        }
        uv uvVar = new uv();
        uvVar.D(arrayList);
        umVar.b(uvVar);
    }

    protected void c(g gVar, um umVar) {
        long[] JK = gVar.JK();
        if (JK == null || JK.length <= 0) {
            return;
        }
        uu uuVar = new uu();
        uuVar.g(JK);
        umVar.b(uuVar);
    }

    protected void d(g gVar, um umVar) {
        un unVar = new un();
        unVar.D(new LinkedList());
        int size = gVar.aai().size();
        int i = 0;
        int i2 = 0;
        int i3 = -1;
        int i4 = 1;
        while (i < size) {
            e eVar = gVar.aai().get(i);
            i2++;
            if (i == size + (-1) || eVar.BW() + eVar.getSize() != gVar.aai().get(i + 1).BW()) {
                if (i3 != i2) {
                    unVar.Cg().add(new un.a(i4, i2, 1L));
                } else {
                    i2 = i3;
                }
                i4++;
                i3 = i2;
                i2 = 0;
            }
            i++;
        }
        umVar.b(unVar);
    }

    protected void e(g gVar, um umVar) {
        ul ulVar = new ul();
        ulVar.f(this.bbb.get(gVar));
        umVar.b(ulVar);
    }

    protected void f(g gVar, um umVar) {
        ArrayList arrayList = new ArrayList();
        Iterator<e> it = gVar.aai().iterator();
        long j = -1;
        while (it.hasNext()) {
            e next = it.next();
            long BW = next.BW();
            if (j != -1 && j != BW) {
                j = -1;
            }
            if (j == -1) {
                arrayList.add(Long.valueOf(BW));
            }
            j = next.getSize() + BW;
        }
        long[] jArr = new long[arrayList.size()];
        for (int i = 0; i < arrayList.size(); i++) {
            jArr[i] = ((Long) arrayList.get(i)).longValue();
        }
        ur urVar = new ur();
        urVar.e(jArr);
        umVar.b(urVar);
    }
}
