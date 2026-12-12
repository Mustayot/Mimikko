package com.googlecode.mp4parser.authoring.tracks;

import def.aay;
import def.abd;
import def.abf;
import def.abg;
import def.aeq;
import def.aer;
import def.aeu;
import def.aex;
import def.afa;
import def.ahc;
import def.sv;
import def.ta;
import def.uj;
import def.uk;
import def.us;
import def.wg;
import def.wj;
import def.wl;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.channels.Channels;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

/* compiled from: AppendTrack.java */
/* loaded from: classes.dex */
public class e extends aay {
    private static ahc aKg = ahc.T(e.class);
    abf[] bct;
    uk bcu;

    public static String a(abf... abfVarArr) {
        String str = "";
        for (abf abfVar : abfVarArr) {
            str = String.valueOf(str) + abfVar.getName() + " + ";
        }
        return str.substring(0, str.length() - 3);
    }

    public e(abf... abfVarArr) throws IOException {
        super(a(abfVarArr));
        this.bct = abfVarArr;
        for (abf abfVar : abfVarArr) {
            if (this.bcu == null) {
                this.bcu = new uk();
                this.bcu.b((sv) abfVar.Dk().G(wj.class).get(0));
            } else {
                this.bcu = a(this.bcu, abfVar.Dk());
            }
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        for (abf abfVar : this.bct) {
            abfVar.close();
        }
    }

    private uk a(uk ukVar, uk ukVar2) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
        try {
            ukVar.a(Channels.newChannel(byteArrayOutputStream));
            ukVar2.a(Channels.newChannel(byteArrayOutputStream2));
            if (!Arrays.equals(byteArrayOutputStream2.toByteArray(), byteArrayOutputStream.toByteArray())) {
                wj a = a((wj) ukVar.G(wj.class).get(0), (wj) ukVar2.G(wj.class).get(0));
                if (a != null) {
                    ukVar.F(Collections.singletonList(a));
                } else {
                    throw new IOException("Cannot merge " + ukVar.G(wj.class).get(0) + " and " + ukVar2.G(wj.class).get(0));
                }
            }
            return ukVar;
        } catch (IOException e) {
            aKg.logError(e.getMessage());
            return null;
        }
    }

    private wj a(wj wjVar, wj wjVar2) {
        if (!wjVar.getType().equals(wjVar2.getType())) {
            return null;
        }
        if ((wjVar instanceof wl) && (wjVar2 instanceof wl)) {
            return a((wl) wjVar, (wl) wjVar2);
        }
        if ((wjVar instanceof wg) && (wjVar2 instanceof wg)) {
            return a((wg) wjVar, (wg) wjVar2);
        }
        return null;
    }

    private wl a(wl wlVar, wl wlVar2) {
        wl wlVar3 = new wl();
        if (wlVar.FE() == wlVar2.FE()) {
            wlVar3.n(wlVar.FE());
            wlVar3.bC(wlVar.FG());
            if (wlVar.getDepth() == wlVar2.getDepth()) {
                wlVar3.eq(wlVar.getDepth());
                if (wlVar.getFrameCount() == wlVar2.getFrameCount()) {
                    wlVar3.ep(wlVar.getFrameCount());
                    if (wlVar.getHeight() == wlVar2.getHeight()) {
                        wlVar3.setHeight(wlVar.getHeight());
                        if (wlVar.getWidth() == wlVar2.getWidth()) {
                            wlVar3.setWidth(wlVar.getWidth());
                            if (wlVar.FF() == wlVar2.FF()) {
                                wlVar3.o(wlVar.FF());
                                if (wlVar.FE() == wlVar2.FE()) {
                                    wlVar3.n(wlVar.FE());
                                    if (wlVar.Ch().size() == wlVar2.Ch().size()) {
                                        Iterator<sv> it = wlVar2.Ch().iterator();
                                        for (sv svVar : wlVar.Ch()) {
                                            sv next = it.next();
                                            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                                            ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
                                            try {
                                                svVar.a(Channels.newChannel(byteArrayOutputStream));
                                                next.a(Channels.newChannel(byteArrayOutputStream2));
                                                if (Arrays.equals(byteArrayOutputStream.toByteArray(), byteArrayOutputStream2.toByteArray())) {
                                                    wlVar3.b(svVar);
                                                } else if ((svVar instanceof aeq) && (next instanceof aeq)) {
                                                    aeq aeqVar = (aeq) svVar;
                                                    aeqVar.a(a(aeqVar.MH(), ((aeq) next).MH()));
                                                    wlVar3.b(svVar);
                                                }
                                            } catch (IOException e) {
                                                aKg.logWarn(e.getMessage());
                                                return null;
                                            }
                                        }
                                    }
                                    return wlVar3;
                                }
                                aKg.logError("horizontal resolution differs");
                                return null;
                            }
                            aKg.logError("vert resolution differs");
                            return null;
                        }
                        aKg.logError("width differs");
                        return null;
                    }
                    aKg.logError("height differs");
                    return null;
                }
                aKg.logError("frame count differs");
                return null;
            }
            aKg.logError("Depth differs");
            return null;
        }
        aKg.logError("Horizontal Resolution differs");
        return null;
    }

    private wg a(wg wgVar, wg wgVar2) {
        wg wgVar3 = new wg(wgVar2.getType());
        if (wgVar.Fn() == wgVar2.Fn()) {
            wgVar3.aL(wgVar.Fn());
            if (wgVar.Fm() != wgVar2.Fm()) {
                return null;
            }
            wgVar3.aK(wgVar.Fm());
            if (wgVar.Fo() == wgVar2.Fo()) {
                wgVar3.aM(wgVar.Fo());
                if (wgVar.getChannelCount() != wgVar2.getChannelCount()) {
                    return null;
                }
                wgVar3.ei(wgVar.getChannelCount());
                if (wgVar.Fk() == wgVar2.Fk()) {
                    wgVar3.el(wgVar.Fk());
                    if (wgVar.Fj() != wgVar2.Fj()) {
                        return null;
                    }
                    wgVar3.ek(wgVar.Fj());
                    if (wgVar.Ei() != wgVar2.Ei()) {
                        return null;
                    }
                    wgVar3.aI(wgVar.Ei());
                    if (wgVar.Ea() != wgVar2.Ea()) {
                        return null;
                    }
                    wgVar3.dN(wgVar.Ea());
                    if (wgVar.Fl() != wgVar2.Fl()) {
                        return null;
                    }
                    wgVar3.aJ(wgVar.Fl());
                    if (wgVar.Fi() != wgVar2.Fi()) {
                        return null;
                    }
                    wgVar3.ej(wgVar.Fi());
                    if (!Arrays.equals(wgVar.Fp(), wgVar2.Fp())) {
                        return null;
                    }
                    wgVar3.B(wgVar.Fp());
                    if (wgVar.Ch().size() == wgVar2.Ch().size()) {
                        Iterator<sv> it = wgVar2.Ch().iterator();
                        for (sv svVar : wgVar.Ch()) {
                            sv next = it.next();
                            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                            ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
                            try {
                                svVar.a(Channels.newChannel(byteArrayOutputStream));
                                next.a(Channels.newChannel(byteArrayOutputStream2));
                                if (Arrays.equals(byteArrayOutputStream.toByteArray(), byteArrayOutputStream2.toByteArray())) {
                                    wgVar3.b(svVar);
                                } else if (aer.TYPE.equals(svVar.getType()) && aer.TYPE.equals(next.getType())) {
                                    aer aerVar = (aer) svVar;
                                    aerVar.a((aeu) a(aerVar.MJ(), ((aer) next).MJ()));
                                    wgVar3.b(svVar);
                                }
                            } catch (IOException e) {
                                aKg.logWarn(e.getMessage());
                                return null;
                            }
                        }
                    }
                    return wgVar3;
                }
                aKg.logError("ChannelCount differ");
                return null;
            }
            aKg.logError("BytesPerSample differ");
            return null;
        }
        aKg.logError("BytesPerFrame differ");
        return null;
    }

    private afa a(aeu aeuVar, aeu aeuVar2) {
        if ((aeuVar instanceof afa) && (aeuVar2 instanceof afa)) {
            afa afaVar = (afa) aeuVar;
            afa afaVar2 = (afa) aeuVar2;
            if (afaVar.Nj() != afaVar2.Nj()) {
                return null;
            }
            afaVar.Nm();
            afaVar2.Nm();
            if (afaVar.Np() != afaVar2.Np() || afaVar.Nh() != afaVar2.Nh() || afaVar.Ng() != afaVar2.Ng() || afaVar.Nk() != afaVar2.Nk() || afaVar.No() != afaVar2.No() || afaVar.Ni() != afaVar2.Ni()) {
                return null;
            }
            afaVar.Nl();
            afaVar2.Nl();
            if (afaVar.Nn() != null) {
                afaVar.Nn().equals(afaVar2.Nn());
            } else {
                afaVar2.Nn();
            }
            if (afaVar.Nd() == null ? afaVar2.Nd() != null : !afaVar.Nd().equals(afaVar2.Nd())) {
                aex Nd = afaVar.Nd();
                aex Nd2 = afaVar2.Nd();
                if (Nd.MW() != null && Nd2.MW() != null && !Nd.MW().equals(Nd2.MW())) {
                    return null;
                }
                if (Nd.KV() != Nd2.KV()) {
                    Nd.bj((Nd.KV() + Nd2.KV()) / 2);
                }
                Nd.Na();
                Nd2.Na();
                if (Nd.MV() == null ? Nd2.MV() != null : !Nd.MV().equals(Nd2.MV())) {
                    return null;
                }
                if (Nd.KX() != Nd2.KX()) {
                    Nd.bl(Math.max(Nd.KX(), Nd2.KX()));
                }
                if (!Nd.MX().equals(Nd2.MX()) || Nd.MY() != Nd2.MY() || Nd.getStreamType() != Nd2.getStreamType() || Nd.MZ() != Nd2.MZ()) {
                    return null;
                }
            }
            if (afaVar.Nf() == null ? afaVar2.Nf() != null : !afaVar.Nf().equals(afaVar2.Nf())) {
                return null;
            }
            if (afaVar.Ne() == null ? afaVar2.Ne() == null : afaVar.Ne().equals(afaVar2.Ne())) {
                return afaVar;
            }
            return null;
        }
        aKg.logError("I can only merge ESDescriptors");
        return null;
    }

    @Override // def.abf
    public List<abd> JY() {
        ArrayList arrayList = new ArrayList();
        for (abf abfVar : this.bct) {
            arrayList.addAll(abfVar.JY());
        }
        return arrayList;
    }

    @Override // def.abf
    public uk Dk() {
        return this.bcu;
    }

    @Override // def.abf
    public synchronized long[] JZ() {
        long[] jArr;
        int i = 0;
        for (abf abfVar : this.bct) {
            i += abfVar.JZ().length;
        }
        jArr = new long[i];
        abf[] abfVarArr = this.bct;
        int length = abfVarArr.length;
        int i2 = 0;
        int i3 = 0;
        while (i2 < length) {
            long[] JZ = abfVarArr[i2].JZ();
            int length2 = JZ.length;
            int i4 = i3;
            int i5 = 0;
            while (i5 < length2) {
                jArr[i4] = JZ[i5];
                i5++;
                i4++;
            }
            i2++;
            i3 = i4;
        }
        return jArr;
    }

    @Override // def.aay, def.abf
    public List<ta.a> JJ() {
        if (this.bct[0].JJ() == null || this.bct[0].JJ().isEmpty()) {
            return null;
        }
        LinkedList<int[]> linkedList = new LinkedList();
        for (abf abfVar : this.bct) {
            linkedList.add(ta.E(abfVar.JJ()));
        }
        LinkedList linkedList2 = new LinkedList();
        for (int[] iArr : linkedList) {
            for (int i : iArr) {
                if (linkedList2.isEmpty() || ((ta.a) linkedList2.getLast()).getOffset() != i) {
                    linkedList2.add(new ta.a(1, i));
                } else {
                    ta.a aVar = (ta.a) linkedList2.getLast();
                    aVar.setCount(aVar.getCount() + 1);
                }
            }
        }
        return linkedList2;
    }

    @Override // def.aay, def.abf
    public long[] JK() {
        if (this.bct[0].JK() == null || this.bct[0].JK().length <= 0) {
            return null;
        }
        int i = 0;
        for (abf abfVar : this.bct) {
            i += abfVar.JK().length;
        }
        long[] jArr = new long[i];
        abf[] abfVarArr = this.bct;
        int length = abfVarArr.length;
        long j = 0;
        int i2 = 0;
        int i3 = 0;
        while (i3 < length) {
            long[] JK = abfVarArr[i3].JK();
            int length2 = JK.length;
            int i4 = i2;
            int i5 = 0;
            while (i5 < length2) {
                jArr[i4] = JK[i5] + j;
                i5++;
                i4++;
            }
            j += r11.JY().size();
            i3++;
            i2 = i4;
        }
        return jArr;
    }

    @Override // def.aay, def.abf
    public List<uj.a> JL() {
        if (this.bct[0].JL() == null || this.bct[0].JL().isEmpty()) {
            return null;
        }
        LinkedList linkedList = new LinkedList();
        for (abf abfVar : this.bct) {
            linkedList.addAll(abfVar.JL());
        }
        return linkedList;
    }

    @Override // def.abf
    public abg Ka() {
        return this.bct[0].Ka();
    }

    @Override // def.abf
    public String getHandler() {
        return this.bct[0].getHandler();
    }

    @Override // def.aay, def.abf
    public us JM() {
        return this.bct[0].JM();
    }
}
