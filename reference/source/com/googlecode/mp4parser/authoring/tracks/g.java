package com.googlecode.mp4parser.authoring.tracks;

import def.aam;
import def.aat;
import def.aay;
import def.abd;
import def.abf;
import def.abg;
import def.aej;
import def.afj;
import def.afk;
import def.ahf;
import def.ahg;
import def.sl;
import def.sv;
import def.ud;
import def.ug;
import def.uk;
import def.up;
import def.wg;
import def.wl;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.channels.Channels;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import javax.crypto.SecretKey;

/* compiled from: CencDecryptingTrackImpl.java */
/* loaded from: classes.dex */
public class g extends aay {
    aej bcC;
    abf bcD;
    ahg<Integer, SecretKey> bcE;

    public g(h hVar, SecretKey secretKey) {
        this(hVar, (Map<UUID, SecretKey>) Collections.singletonMap(hVar.JP(), secretKey));
    }

    public g(h hVar, Map<UUID, SecretKey> map) {
        super("dec(" + hVar.getName() + ")");
        this.bcE = new ahg<>();
        this.bcD = hVar;
        up upVar = (up) ahf.a((aam) hVar.Dk(), "enc./sinf/schm");
        if (!"cenc".equals(upVar.Dv()) && !"cbc1".equals(upVar.Dv())) {
            throw new RuntimeException("You can only use the CencDecryptingTrackImpl with CENC (cenc or cbc1) encrypted tracks");
        }
        ArrayList arrayList = new ArrayList();
        for (Map.Entry<afk, long[]> entry : hVar.JO().entrySet()) {
            if (entry.getKey() instanceof afj) {
                arrayList.add((afj) entry.getKey());
            } else {
                JO().put(entry.getKey(), entry.getValue());
            }
        }
        int i = -1;
        for (int i2 = 0; i2 < hVar.JY().size(); i2++) {
            int i3 = 0;
            for (int i4 = 0; i4 < arrayList.size(); i4++) {
                if (Arrays.binarySearch(hVar.JO().get((afk) arrayList.get(i4)), i2) >= 0) {
                    i3 = i4 + 1;
                }
            }
            if (i != i3) {
                if (i3 == 0) {
                    this.bcE.put(Integer.valueOf(i2), map.get(hVar.JP()));
                } else {
                    int i5 = i3 - 1;
                    if (((afj) arrayList.get(i5)).Nt()) {
                        SecretKey secretKey = map.get(((afj) arrayList.get(i5)).Nv());
                        if (secretKey == null) {
                            throw new RuntimeException("Key " + ((afj) arrayList.get(i5)).Nv() + " was not supplied for decryption");
                        }
                        this.bcE.put(Integer.valueOf(i2), secretKey);
                    } else {
                        this.bcE.put(Integer.valueOf(i2), null);
                    }
                }
                i = i3;
            }
        }
        this.bcC = new aej(this.bcE, hVar.JY(), hVar.JR(), upVar.Dv());
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.bcD.close();
    }

    @Override // def.aay, def.abf
    public long[] JK() {
        return this.bcD.JK();
    }

    @Override // def.abf
    public uk Dk() {
        ud udVar = (ud) ahf.a((aam) this.bcD.Dk(), "enc./sinf/frma");
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            this.bcD.Dk().a(Channels.newChannel(byteArrayOutputStream));
            uk ukVar = (uk) new sl(new aat(byteArrayOutputStream.toByteArray())).Ch().get(0);
            if (ukVar.Dh() instanceof wg) {
                ((wg) ukVar.Dh()).setType(udVar.CV());
            } else if (ukVar.Dh() instanceof wl) {
                ((wl) ukVar.Dh()).setType(udVar.CV());
            } else {
                throw new RuntimeException("I don't know " + ukVar.Dh().getType());
            }
            LinkedList linkedList = new LinkedList();
            for (sv svVar : ukVar.Dh().Ch()) {
                if (!svVar.getType().equals(ug.TYPE)) {
                    linkedList.add(svVar);
                }
            }
            ukVar.Dh().F(linkedList);
            return ukVar;
        } catch (IOException unused) {
            throw new RuntimeException("Dumping stsd to memory failed");
        }
    }

    @Override // def.abf
    public long[] JZ() {
        return this.bcD.JZ();
    }

    @Override // def.abf
    public abg Ka() {
        return this.bcD.Ka();
    }

    @Override // def.abf
    public String getHandler() {
        return this.bcD.getHandler();
    }

    @Override // def.abf
    public List<abd> JY() {
        return this.bcC;
    }
}
