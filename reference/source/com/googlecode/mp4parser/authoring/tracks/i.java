package com.googlecode.mp4parser.authoring.tracks;

import def.aat;
import def.aba;
import def.abd;
import def.abf;
import def.abg;
import def.aek;
import def.afj;
import def.afk;
import def.agv;
import def.ahg;
import def.bms;
import def.bmu;
import def.bni;
import def.bnk;
import def.sl;
import def.sn;
import def.sv;
import def.ta;
import def.ud;
import def.ug;
import def.uj;
import def.uk;
import def.uo;
import def.up;
import def.us;
import def.wg;
import def.wl;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.nio.ByteBuffer;
import java.nio.channels.Channels;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import javax.crypto.SecretKey;

/* compiled from: CencEncryptingTrackImpl.java */
/* loaded from: classes.dex */
public class i implements h {
    List<abd> aNE;
    Map<afk, long[]> baC;
    UUID baE;
    ahg<Integer, SecretKey> bcE;
    private final String bcF;
    abf bcG;
    Map<UUID, SecretKey> bcH;
    List<bni> bcI;
    boolean bcJ;
    boolean bcK;
    uk bcu;

    public i(abf abfVar, UUID uuid, SecretKey secretKey, boolean z) {
        this(abfVar, uuid, Collections.singletonMap(uuid, secretKey), null, "cenc", z);
    }

    public i(abf abfVar, UUID uuid, Map<UUID, SecretKey> map, Map<afj, long[]> map2, String str, boolean z) {
        this(abfVar, uuid, map, map2, str, z, false);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v1 */
    public i(abf abfVar, UUID uuid, Map<UUID, SecretKey> map, Map<afj, long[]> map2, String str, boolean z, boolean z2) {
        this.bcH = new HashMap();
        char c = 0;
        this.bcJ = false;
        this.bcK = false;
        SecretKey secretKey = null;
        this.bcu = null;
        this.bcG = abfVar;
        this.bcH = map;
        this.baE = uuid;
        this.bcJ = z;
        this.bcF = str;
        this.baC = new HashMap();
        for (Map.Entry<afk, long[]> entry : abfVar.JO().entrySet()) {
            if (!(entry.getKey() instanceof afj)) {
                this.baC.put(entry.getKey(), entry.getValue());
            }
            c = 0;
            secretKey = null;
        }
        if (map2 != null) {
            for (Map.Entry<afj, long[]> entry2 : map2.entrySet()) {
                this.baC.put(entry2.getKey(), entry2.getValue());
            }
        }
        this.baC = new HashMap<afk, long[]>(this.baC) { // from class: com.googlecode.mp4parser.authoring.tracks.i.1
            @Override // java.util.HashMap, java.util.AbstractMap, java.util.Map
            public long[] put(afk afkVar, long[] jArr) {
                if (afkVar instanceof afj) {
                    throw new RuntimeException("Please supply CencSampleEncryptionInformationGroupEntries in the constructor");
                }
                return (long[]) super.put((AnonymousClass1) afkVar, (afk) jArr);
            }
        };
        this.aNE = abfVar.JY();
        this.bcI = new ArrayList();
        BigInteger bigInteger = new BigInteger("1");
        int i = 8;
        byte[] bArr = new byte[8];
        if (!z) {
            new SecureRandom().nextBytes(bArr);
        }
        boolean z3 = 1;
        BigInteger bigInteger2 = new BigInteger(1, bArr);
        ArrayList arrayList = new ArrayList();
        if (map2 != null) {
            arrayList.addAll(map2.keySet());
        }
        this.bcE = new ahg<>();
        int i2 = -1;
        int i3 = -1;
        int i4 = 0;
        while (i4 < abfVar.JY().size()) {
            int i5 = 0;
            int i6 = 0;
            while (i5 < arrayList.size()) {
                BigInteger bigInteger3 = bigInteger2;
                if (Arrays.binarySearch(JO().get((afk) arrayList.get(i5)), i4) >= 0) {
                    i6 = i5 + 1;
                }
                i5++;
                bigInteger2 = bigInteger3;
                secretKey = null;
                i = 8;
            }
            if (i3 != i6) {
                if (i6 == 0) {
                    this.bcE.put(Integer.valueOf(i4), map.get(uuid));
                } else {
                    int i7 = i6 - 1;
                    if (((afj) arrayList.get(i7)).Nv() != null) {
                        SecretKey secretKey2 = map.get(((afj) arrayList.get(i7)).Nv());
                        if (secretKey2 == null) {
                            throw new RuntimeException("Key " + ((afj) arrayList.get(i7)).Nv() + " was not supplied for decryption");
                        }
                        this.bcE.put(Integer.valueOf(i4), secretKey2);
                    } else {
                        this.bcE.put(Integer.valueOf(i4), secretKey);
                    }
                }
                i3 = i6;
            }
            i4++;
            c = 0;
        }
        for (sv svVar : abfVar.Dk().Dh().Ch()) {
            if (svVar instanceof bms) {
                z3 = 1;
                this.bcK = true;
                i2 = ((bms) svVar).Mn() + 1;
            } else {
                z3 = 1;
            }
            if (svVar instanceof bmu) {
                this.bcK = z3;
                i2 = ((bmu) svVar).Mn() + 1;
            }
        }
        int i8 = 0;
        int i9 = z3;
        while (i8 < this.aNE.size()) {
            abd abdVar = this.aNE.get(i8);
            bni bniVar = new bni();
            this.bcI.add(bniVar);
            if (this.bcE.get(Integer.valueOf(i8)) != null) {
                byte[] byteArray = bigInteger2.toByteArray();
                byte[] bArr2 = new byte[i];
                System.arraycopy(byteArray, byteArray.length - i > 0 ? byteArray.length - i : 0, bArr2, 8 - byteArray.length < 0 ? 0 : 8 - byteArray.length, byteArray.length > i ? 8 : byteArray.length);
                bniVar.iv = bArr2;
                ByteBuffer byteBuffer = (ByteBuffer) abdVar.asByteBuffer().rewind();
                if (this.bcK) {
                    if (z2) {
                        bni.j[] jVarArr = new bni.j[i9];
                        jVarArr[c] = bniVar.o(byteBuffer.remaining(), 0L);
                        bniVar.dzD = jVarArr;
                    } else {
                        ArrayList arrayList2 = new ArrayList(5);
                        while (byteBuffer.remaining() > 0) {
                            int bA = agv.bA(sn.b(byteBuffer, i2));
                            int i10 = bA + i2;
                            arrayList2.add(bniVar.o(i10 >= 112 ? (i10 % 16) + 96 : i10, i10 - r8));
                            byteBuffer.position(byteBuffer.position() + bA);
                        }
                        bniVar.dzD = (bni.j[]) arrayList2.toArray(new bni.j[arrayList2.size()]);
                    }
                }
                bigInteger2 = bigInteger2.add(bigInteger);
            }
            i8++;
            i9 = 1;
        }
        System.err.println("");
    }

    @Override // com.googlecode.mp4parser.authoring.tracks.h
    public UUID JP() {
        return this.baE;
    }

    @Override // com.googlecode.mp4parser.authoring.tracks.h
    public boolean JQ() {
        return this.bcK;
    }

    @Override // com.googlecode.mp4parser.authoring.tracks.h
    public List<bni> JR() {
        return this.bcI;
    }

    @Override // def.abf
    public synchronized uk Dk() {
        if (this.bcu == null) {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            try {
                this.bcG.Dk().a(Channels.newChannel(byteArrayOutputStream));
                int i = 0;
                this.bcu = (uk) new sl(new aat(byteArrayOutputStream.toByteArray())).Ch().get(0);
                ud udVar = new ud();
                udVar.bu(this.bcu.Dh().getType());
                if (this.bcu.Dh() instanceof wg) {
                    ((wg) this.bcu.Dh()).setType(wg.aNU);
                } else if (this.bcu.Dh() instanceof wl) {
                    ((wl) this.bcu.Dh()).setType(wl.aNU);
                } else {
                    throw new RuntimeException("I don't know how to cenc " + this.bcu.Dh().getType());
                }
                ug ugVar = new ug();
                ugVar.b(udVar);
                up upVar = new up();
                upVar.bz(this.bcF);
                upVar.dF(65536);
                ugVar.b(upVar);
                uo uoVar = new uo();
                bnk bnkVar = new bnk();
                bnkVar.fH(this.baE == null ? 0 : 8);
                if (this.baE != null) {
                    i = 1;
                }
                bnkVar.fG(i);
                bnkVar.a(this.baE == null ? new UUID(0L, 0L) : this.baE);
                uoVar.b(bnkVar);
                ugVar.b(uoVar);
                this.bcu.Dh().b(ugVar);
            } catch (IOException unused) {
                throw new RuntimeException("Dumping stsd to memory failed");
            }
        }
        return this.bcu;
    }

    @Override // def.abf
    public long[] JZ() {
        return this.bcG.JZ();
    }

    @Override // def.abf
    public long getDuration() {
        return this.bcG.getDuration();
    }

    @Override // def.abf
    public List<ta.a> JJ() {
        return this.bcG.JJ();
    }

    @Override // def.abf
    public long[] JK() {
        return this.bcG.JK();
    }

    @Override // def.abf
    public List<uj.a> JL() {
        return this.bcG.JL();
    }

    @Override // def.abf
    public abg Ka() {
        return this.bcG.Ka();
    }

    @Override // def.abf
    public String getHandler() {
        return this.bcG.getHandler();
    }

    @Override // def.abf
    public List<abd> JY() {
        return new aek(this.bcE, this.bcG.JY(), this.bcI, this.bcF);
    }

    @Override // def.abf
    public us JM() {
        return this.bcG.JM();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.bcG.close();
    }

    @Override // def.abf
    public String getName() {
        return "enc(" + this.bcG.getName() + ")";
    }

    @Override // def.abf
    public List<aba> JN() {
        return this.bcG.JN();
    }

    @Override // def.abf
    public Map<afk, long[]> JO() {
        return this.baC;
    }
}
