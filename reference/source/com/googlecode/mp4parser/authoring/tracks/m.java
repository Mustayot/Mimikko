package com.googlecode.mp4parser.authoring.tracks;

import android.support.v4.internal.view.SupportMenu;
import android.support.v4.media.session.PlaybackStateCompat;
import com.umeng.commonsdk.proguard.ar;
import def.aap;
import def.aay;
import def.abd;
import def.abg;
import def.ace;
import def.byx;
import def.ta;
import def.uj;
import def.uk;
import def.wg;
import io.reactivex.annotations.SchedulerSupport;
import java.io.EOFException;
import java.io.IOException;
import java.io.PrintStream;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/* compiled from: DTSTrackImpl.java */
/* loaded from: classes.dex */
public class m extends aay {
    private static final int bcm = 67108864;
    private aap aND;
    private List<abd> aNE;
    int aNV;
    private int aNx;
    int axt;
    uk baO;
    abg baT;
    int bcQ;
    int bcR;
    int bcS;
    int bcT;
    private long[] bcU;
    ace bcV;
    boolean bcW;
    boolean bcX;
    boolean bcY;
    int bcZ;
    int bda;
    int bdb;
    int bdc;
    int bdd;
    int bde;
    int bdf;
    int bdg;
    int bdh;
    int bdi;
    int bdj;
    int bdk;
    int bdl;
    int bdm;
    int bdn;
    int bdo;
    int bdp;
    int bdq;
    int bdr;
    int bds;
    private String lang;
    String type;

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

    @Override // def.abf
    public String getHandler() {
        return "soun";
    }

    public m(aap aapVar, String str) throws IOException {
        super(aapVar.toString());
        this.baT = new abg();
        this.bcS = 0;
        this.aNx = 0;
        this.bcV = new ace();
        this.bcW = false;
        this.bcX = false;
        this.bcY = false;
        this.bcZ = 0;
        this.bda = 0;
        this.bdb = 0;
        this.bdc = 0;
        this.bdd = 0;
        this.bde = 0;
        this.bdf = 0;
        this.bdg = 0;
        this.bdh = 0;
        this.bdi = 0;
        this.bdj = 0;
        this.bdk = 0;
        this.bdl = 0;
        this.bdm = 0;
        this.bdn = 0;
        this.bdo = 0;
        this.bdp = 0;
        this.bdq = 0;
        this.bdr = 0;
        this.bds = 0;
        this.type = SchedulerSupport.NONE;
        this.lang = "eng";
        this.lang = str;
        this.aND = aapVar;
        Kn();
    }

    public m(aap aapVar) throws IOException {
        super(aapVar.toString());
        this.baT = new abg();
        this.bcS = 0;
        this.aNx = 0;
        this.bcV = new ace();
        this.bcW = false;
        this.bcX = false;
        this.bcY = false;
        this.bcZ = 0;
        this.bda = 0;
        this.bdb = 0;
        this.bdc = 0;
        this.bdd = 0;
        this.bde = 0;
        this.bdf = 0;
        this.bdg = 0;
        this.bdh = 0;
        this.bdi = 0;
        this.bdj = 0;
        this.bdk = 0;
        this.bdl = 0;
        this.bdm = 0;
        this.bdn = 0;
        this.bdo = 0;
        this.bdp = 0;
        this.bdq = 0;
        this.bdr = 0;
        this.bds = 0;
        this.type = SchedulerSupport.NONE;
        this.lang = "eng";
        this.aND = aapVar;
        Kn();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.aND.close();
    }

    private void Kn() throws IOException {
        if (!Ko()) {
            throw new IOException();
        }
        this.baO = new uk();
        wg wgVar = new wg(this.type);
        wgVar.ei(this.aNV);
        wgVar.aI(this.bcQ);
        wgVar.eh(1);
        wgVar.dN(16);
        wgVar.b(this.bcV);
        this.baO.b(wgVar);
        this.baT.setCreationTime(new Date());
        this.baT.b(new Date());
        this.baT.setLanguage(this.lang);
        this.baT.ai(this.bcQ);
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
        return this.bcU;
    }

    @Override // def.abf
    public abg Ka() {
        return this.baT;
    }

    private void a(int i, ByteBuffer byteBuffer) {
        byteBuffer.getInt();
        byteBuffer.get();
        byteBuffer.getInt();
        byteBuffer.get();
        short s = byteBuffer.getShort();
        byteBuffer.get();
        this.bcZ = byteBuffer.get();
        if ((s & 1) == 1) {
            this.bcW = true;
        }
        if ((s & 8) == 8) {
            this.bcX = true;
        }
        if ((s & 16) == 16) {
            this.bcY = true;
            this.bcZ++;
        } else {
            this.bcZ = 0;
        }
        for (int i2 = 14; i2 < i; i2++) {
            byteBuffer.get();
        }
    }

    private boolean b(int i, ByteBuffer byteBuffer) {
        this.bda = (byteBuffer.get() << ar.n) | (byteBuffer.getShort() & 65535);
        this.bdb = byteBuffer.getShort();
        this.bdc = byteBuffer.getShort();
        this.bdd = byteBuffer.getInt();
        for (int i2 = 11; i2 < i; i2++) {
            byteBuffer.get();
        }
        return true;
    }

    private boolean c(int i, ByteBuffer byteBuffer) {
        int i2;
        byteBuffer.get();
        short s = byteBuffer.getShort();
        this.bdi = (byteBuffer.get() << ar.n) | (byteBuffer.getShort() & 65535);
        this.bdk = byteBuffer.getInt();
        this.bdl = byteBuffer.getShort();
        this.bdm = (byteBuffer.get() << 32) | (byteBuffer.getInt() & SupportMenu.USER_MASK);
        this.bdn = byteBuffer.getShort();
        this.bdo = byteBuffer.getShort();
        if ((s & 3) == 3) {
            this.bdp = (byteBuffer.get() << ar.n) | (byteBuffer.getShort() & 65535);
            this.bdq = byteBuffer.getShort();
            this.bdr = byteBuffer.getShort();
            i2 = 28;
        } else {
            i2 = 21;
        }
        if ((s & 4) > 0) {
            this.bds = byteBuffer.get();
            i2++;
        }
        if ((s & 8) > 0) {
            this.bdj = 1;
        }
        while (i2 < i) {
            byteBuffer.get();
            i2++;
        }
        return true;
    }

    private boolean d(int i, ByteBuffer byteBuffer) {
        int i2;
        this.bde = (byteBuffer.get() << ar.n) | (byteBuffer.getShort() & 65535);
        if (this.bcW) {
            this.bdf = (byteBuffer.get() << ar.n) | (byteBuffer.getShort() & 65535);
            this.bdg = byteBuffer.getShort();
            i2 = 8;
        } else {
            this.bdh = byteBuffer.getInt();
            i2 = 7;
        }
        while (i2 < i) {
            byteBuffer.get();
            i2++;
        }
        return true;
    }

    /* JADX WARN: Code restructure failed: missing block: B:101:0x0342, code lost:
    
        return false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:103:?, code lost:
    
        return false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:105:0x03bb, code lost:
    
        return false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:107:?, code lost:
    
        return false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:109:0x02e2, code lost:
    
        r17 = r20;
        r18 = r21;
        r19 = r22;
        r1 = -1;
        r2 = true;
        r5 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:10:0x0031, code lost:
    
        r3 = r0.getLong();
        r26.aNx = r0.position();
        r1 = -1;
        r2 = false;
        r8 = -1;
        r9 = -1;
        r10 = false;
        r11 = 65535;
        r12 = false;
        r13 = false;
        r14 = 0;
        r15 = false;
        r16 = 0;
        r17 = false;
        r18 = false;
        r19 = false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:112:0x0050, code lost:
    
        r0 = r26.bcT;
     */
    /* JADX WARN: Code restructure failed: missing block: B:113:0x0054, code lost:
    
        if (r0 == 512) goto L27;
     */
    /* JADX WARN: Code restructure failed: missing block: B:115:0x0058, code lost:
    
        if (r0 == 1024) goto L26;
     */
    /* JADX WARN: Code restructure failed: missing block: B:117:0x005c, code lost:
    
        if (r0 == 2048) goto L25;
     */
    /* JADX WARN: Code restructure failed: missing block: B:119:0x0060, code lost:
    
        if (r0 == 4096) goto L24;
     */
    /* JADX WARN: Code restructure failed: missing block: B:120:0x0062, code lost:
    
        r0 = -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:121:0x006b, code lost:
    
        if (r0 != r1) goto L30;
     */
    /* JADX WARN: Code restructure failed: missing block: B:122:0x006d, code lost:
    
        return r5;
     */
    /* JADX WARN: Code restructure failed: missing block: B:123:0x006e, code lost:
    
        r1 = 31;
     */
    /* JADX WARN: Code restructure failed: missing block: B:124:0x0070, code lost:
    
        if (r9 == 0) goto L35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:125:0x0072, code lost:
    
        if (r9 == 2) goto L35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:126:0x0074, code lost:
    
        switch(r9) {
            case 4: goto L35;
            case 5: goto L35;
            case 6: goto L35;
            case 7: goto L35;
            case 8: goto L35;
            case 9: goto L35;
            default: goto L36;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:127:0x0079, code lost:
    
        if (r8 != 0) goto L57;
     */
    /* JADX WARN: Code restructure failed: missing block: B:129:0x007c, code lost:
    
        if (r10 != true) goto L42;
     */
    /* JADX WARN: Code restructure failed: missing block: B:12:0x004e, code lost:
    
        if (r2 == false) goto L219;
     */
    /* JADX WARN: Code restructure failed: missing block: B:130:0x007e, code lost:
    
        if (r12 != false) goto L41;
     */
    /* JADX WARN: Code restructure failed: missing block: B:131:0x0080, code lost:
    
        r9 = 17;
        r26.type = def.wg.aNR;
     */
    /* JADX WARN: Code restructure failed: missing block: B:132:0x00b7, code lost:
    
        r26.bcQ = r26.bdi;
        r26.axt = 24;
        r2 = r9;
     */
    /* JADX WARN: Code restructure failed: missing block: B:133:0x01da, code lost:
    
        r26.bcV.bk(r26.bdi);
     */
    /* JADX WARN: Code restructure failed: missing block: B:134:0x01e4, code lost:
    
        if (r26.bcW == false) goto L185;
     */
    /* JADX WARN: Code restructure failed: missing block: B:135:0x01e6, code lost:
    
        r26.bcV.bl((r26.bdb + r26.bdf) * 1000);
     */
    /* JADX WARN: Code restructure failed: missing block: B:136:0x0201, code lost:
    
        r26.bcV.bj((r26.bdb + r26.bde) * 1000);
        r26.bcV.fI(r26.axt);
        r26.bcV.fJ(r0);
        r26.bcV.fK(r2);
     */
    /* JADX WARN: Code restructure failed: missing block: B:137:0x0224, code lost:
    
        if ((r26.bdc & 8) > 0) goto L192;
     */
    /* JADX WARN: Code restructure failed: missing block: B:139:0x022a, code lost:
    
        if ((r26.bdc & 4096) <= 0) goto L191;
     */
    /* JADX WARN: Code restructure failed: missing block: B:13:0x02ca, code lost:
    
        r20 = r17;
        r21 = r18;
        r22 = r19;
        r18 = r0.position();
        r7 = r0.getInt();
     */
    /* JADX WARN: Code restructure failed: missing block: B:140:0x022d, code lost:
    
        r26.bcV.fL(r5);
     */
    /* JADX WARN: Code restructure failed: missing block: B:141:0x0239, code lost:
    
        r26.bcV.fM(r1);
        r26.bcV.fN(r26.bdd);
        r26.bcV.fO(r5);
        r26.bcV.fP(4);
        r26.bcV.fQ(r26.bdn);
     */
    /* JADX WARN: Code restructure failed: missing block: B:142:0x0259, code lost:
    
        if (r26.bda <= 0) goto L198;
     */
    /* JADX WARN: Code restructure failed: missing block: B:144:0x025d, code lost:
    
        if (r26.bde <= 0) goto L198;
     */
    /* JADX WARN: Code restructure failed: missing block: B:145:0x025f, code lost:
    
        r26.bcV.fR(1);
     */
    /* JADX WARN: Code restructure failed: missing block: B:146:0x026b, code lost:
    
        r26.bcV.fS(r26.bdj);
        r26.bcV.fT(r5);
        r26.aNV = r5;
        r5 = r5;
     */
    /* JADX WARN: Code restructure failed: missing block: B:148:0x027b, code lost:
    
        if (r5 < 16) goto L204;
     */
    /* JADX WARN: Code restructure failed: missing block: B:14:0x02de, code lost:
    
        if (r7 != 2147385345) goto L347;
     */
    /* JADX WARN: Code restructure failed: missing block: B:150:0x02a3, code lost:
    
        if (((r26.bdn >> r5) & 1) != 1) goto L216;
     */
    /* JADX WARN: Code restructure failed: missing block: B:151:0x02a5, code lost:
    
        if (r5 == 0) goto L214;
     */
    /* JADX WARN: Code restructure failed: missing block: B:153:0x02a9, code lost:
    
        if (r5 == 12) goto L215;
     */
    /* JADX WARN: Code restructure failed: missing block: B:155:0x02ad, code lost:
    
        if (r5 == 14) goto L215;
     */
    /* JADX WARN: Code restructure failed: missing block: B:156:0x02af, code lost:
    
        switch(r5) {
            case 3: goto L215;
            case 4: goto L215;
            default: goto L212;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:157:0x02b2, code lost:
    
        switch(r5) {
            case 7: goto L215;
            case 8: goto L215;
            default: goto L213;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:158:0x02b5, code lost:
    
        r26.aNV += 2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:161:0x02c7, code lost:
    
        r5 = r5 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:162:0x02bd, code lost:
    
        r26.aNV++;
     */
    /* JADX WARN: Code restructure failed: missing block: B:167:0x027d, code lost:
    
        r26.aNE = a(r26.aND, r26.aNx, r3, r8);
        r26.bcU = new long[r26.aNE.size()];
        java.util.Arrays.fill(r26.bcU, r26.bcT);
     */
    /* JADX WARN: Code restructure failed: missing block: B:168:0x029d, code lost:
    
        return true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:169:0x0266, code lost:
    
        r26.bcV.fR(r5);
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x03bd, code lost:
    
        r23 = r2;
        r2 = 20;
     */
    /* JADX WARN: Code restructure failed: missing block: B:170:0x0233, code lost:
    
        r26.bcV.fL(1);
     */
    /* JADX WARN: Code restructure failed: missing block: B:171:0x01f4, code lost:
    
        r26.bcV.bl((r26.bdb + r26.bde) * 1000);
     */
    /* JADX WARN: Code restructure failed: missing block: B:172:0x0087, code lost:
    
        r9 = 21;
        r26.type = def.wg.aNS;
     */
    /* JADX WARN: Code restructure failed: missing block: B:173:0x008e, code lost:
    
        if (r13 != true) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:174:0x0090, code lost:
    
        r9 = 18;
        r26.type = def.wg.aNT;
     */
    /* JADX WARN: Code restructure failed: missing block: B:175:0x0097, code lost:
    
        if (r12 != true) goto L55;
     */
    /* JADX WARN: Code restructure failed: missing block: B:176:0x0099, code lost:
    
        r26.type = def.wg.aNS;
        r9 = r17;
     */
    /* JADX WARN: Code restructure failed: missing block: B:177:0x009f, code lost:
    
        if (r9 != false) goto L49;
     */
    /* JADX WARN: Code restructure failed: missing block: B:178:0x00a1, code lost:
    
        if (r10 != false) goto L49;
     */
    /* JADX WARN: Code restructure failed: missing block: B:179:0x00a3, code lost:
    
        r9 = 19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x03c6, code lost:
    
        if (r7 != 1683496997) goto L355;
     */
    /* JADX WARN: Code restructure failed: missing block: B:180:0x00a6, code lost:
    
        if (r9 != true) goto L52;
     */
    /* JADX WARN: Code restructure failed: missing block: B:181:0x00a8, code lost:
    
        if (r10 != false) goto L52;
     */
    /* JADX WARN: Code restructure failed: missing block: B:182:0x00aa, code lost:
    
        r9 = 20;
     */
    /* JADX WARN: Code restructure failed: missing block: B:183:0x00ad, code lost:
    
        if (r9 != false) goto L55;
     */
    /* JADX WARN: Code restructure failed: missing block: B:184:0x00af, code lost:
    
        if (r10 != true) goto L55;
     */
    /* JADX WARN: Code restructure failed: missing block: B:185:0x00b1, code lost:
    
        r9 = 21;
     */
    /* JADX WARN: Code restructure failed: missing block: B:186:0x00b6, code lost:
    
        r9 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:187:0x00c2, code lost:
    
        r9 = r17;
     */
    /* JADX WARN: Code restructure failed: missing block: B:188:0x00c5, code lost:
    
        if (r11 >= 1) goto L71;
     */
    /* JADX WARN: Code restructure failed: missing block: B:189:0x00c7, code lost:
    
        if (r14 <= 0) goto L70;
     */
    /* JADX WARN: Code restructure failed: missing block: B:190:0x00c9, code lost:
    
        r2 = r16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:191:0x00cb, code lost:
    
        if (r2 == 0) goto L69;
     */
    /* JADX WARN: Code restructure failed: missing block: B:192:0x00cd, code lost:
    
        if (r2 == 2) goto L68;
     */
    /* JADX WARN: Code restructure failed: missing block: B:194:0x00d0, code lost:
    
        if (r2 == 6) goto L67;
     */
    /* JADX WARN: Code restructure failed: missing block: B:195:0x00d2, code lost:
    
        r26.type = def.wg.aNS;
     */
    /* JADX WARN: Code restructure failed: missing block: B:196:0x00d6, code lost:
    
        r2 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:197:0x00d9, code lost:
    
        r26.type = def.wg.aNS;
        r2 = 3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:198:0x00e0, code lost:
    
        r26.type = "dtsc";
        r2 = 4;
     */
    /* JADX WARN: Code restructure failed: missing block: B:199:0x00e7, code lost:
    
        r26.type = "dtsc";
        r2 = 2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x03c9, code lost:
    
        if (r8 != (-1)) goto L256;
     */
    /* JADX WARN: Code restructure failed: missing block: B:200:0x00ee, code lost:
    
        r26.type = "dtsc";
        r2 = 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:201:0x00f5, code lost:
    
        r2 = r16;
        r26.type = def.wg.aNS;
     */
    /* JADX WARN: Code restructure failed: missing block: B:202:0x00fb, code lost:
    
        if (r14 != 0) goto L125;
     */
    /* JADX WARN: Code restructure failed: missing block: B:203:0x00fd, code lost:
    
        if (r12 != false) goto L83;
     */
    /* JADX WARN: Code restructure failed: missing block: B:205:0x0100, code lost:
    
        if (r9 != true) goto L83;
     */
    /* JADX WARN: Code restructure failed: missing block: B:206:0x0102, code lost:
    
        r11 = r18;
     */
    /* JADX WARN: Code restructure failed: missing block: B:207:0x0104, code lost:
    
        if (r11 != false) goto L84;
     */
    /* JADX WARN: Code restructure failed: missing block: B:208:0x0106, code lost:
    
        r14 = r19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:209:0x0108, code lost:
    
        if (r14 != false) goto L85;
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x03cb, code lost:
    
        r26.bcT = r26.bdl;
        r8 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:210:0x010a, code lost:
    
        if (r10 != false) goto L85;
     */
    /* JADX WARN: Code restructure failed: missing block: B:211:0x010c, code lost:
    
        if (r13 != false) goto L85;
     */
    /* JADX WARN: Code restructure failed: missing block: B:212:0x010e, code lost:
    
        r2 = 5;
     */
    /* JADX WARN: Code restructure failed: missing block: B:213:0x0115, code lost:
    
        if (r12 != false) goto L93;
     */
    /* JADX WARN: Code restructure failed: missing block: B:214:0x0117, code lost:
    
        if (r9 != false) goto L93;
     */
    /* JADX WARN: Code restructure failed: missing block: B:215:0x0119, code lost:
    
        if (r11 != false) goto L93;
     */
    /* JADX WARN: Code restructure failed: missing block: B:216:0x011b, code lost:
    
        r2 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:217:0x011c, code lost:
    
        if (r14 != true) goto L94;
     */
    /* JADX WARN: Code restructure failed: missing block: B:218:0x011e, code lost:
    
        if (r10 != false) goto L94;
     */
    /* JADX WARN: Code restructure failed: missing block: B:219:0x0120, code lost:
    
        if (r13 != false) goto L94;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x03d0, code lost:
    
        r7 = new def.aev(r0);
        r11 = 8;
        r7.gK(8);
        r7.gK(2);
     */
    /* JADX WARN: Code restructure failed: missing block: B:220:0x0122, code lost:
    
        r2 = 6;
     */
    /* JADX WARN: Code restructure failed: missing block: B:221:0x0126, code lost:
    
        if (r12 != false) goto L101;
     */
    /* JADX WARN: Code restructure failed: missing block: B:222:0x0128, code lost:
    
        if (r9 != r2) goto L101;
     */
    /* JADX WARN: Code restructure failed: missing block: B:223:0x012a, code lost:
    
        if (r11 != false) goto L101;
     */
    /* JADX WARN: Code restructure failed: missing block: B:224:0x012c, code lost:
    
        if (r14 != r2) goto L101;
     */
    /* JADX WARN: Code restructure failed: missing block: B:225:0x012e, code lost:
    
        if (r10 != false) goto L101;
     */
    /* JADX WARN: Code restructure failed: missing block: B:226:0x0130, code lost:
    
        if (r13 != false) goto L101;
     */
    /* JADX WARN: Code restructure failed: missing block: B:227:0x0132, code lost:
    
        r2 = 9;
     */
    /* JADX WARN: Code restructure failed: missing block: B:228:0x0136, code lost:
    
        if (r12 != false) goto L109;
     */
    /* JADX WARN: Code restructure failed: missing block: B:229:0x0138, code lost:
    
        if (r9 != false) goto L109;
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x03e3, code lost:
    
        if (r7.gK(1) != 0) goto L259;
     */
    /* JADX WARN: Code restructure failed: missing block: B:231:0x013b, code lost:
    
        if (r11 != true) goto L109;
     */
    /* JADX WARN: Code restructure failed: missing block: B:232:0x013d, code lost:
    
        if (r14 != false) goto L109;
     */
    /* JADX WARN: Code restructure failed: missing block: B:233:0x013f, code lost:
    
        if (r10 != false) goto L109;
     */
    /* JADX WARN: Code restructure failed: missing block: B:234:0x0141, code lost:
    
        if (r13 != false) goto L109;
     */
    /* JADX WARN: Code restructure failed: missing block: B:235:0x0143, code lost:
    
        r2 = 10;
     */
    /* JADX WARN: Code restructure failed: missing block: B:236:0x0147, code lost:
    
        if (r12 != false) goto L117;
     */
    /* JADX WARN: Code restructure failed: missing block: B:238:0x014a, code lost:
    
        if (r9 != true) goto L117;
     */
    /* JADX WARN: Code restructure failed: missing block: B:239:0x014c, code lost:
    
        if (r11 != true) goto L117;
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x03e5, code lost:
    
        r2 = 16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:240:0x014e, code lost:
    
        if (r14 != false) goto L117;
     */
    /* JADX WARN: Code restructure failed: missing block: B:241:0x0150, code lost:
    
        if (r10 != false) goto L117;
     */
    /* JADX WARN: Code restructure failed: missing block: B:242:0x0152, code lost:
    
        if (r13 != false) goto L117;
     */
    /* JADX WARN: Code restructure failed: missing block: B:243:0x0154, code lost:
    
        r2 = 13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:244:0x0158, code lost:
    
        if (r12 != false) goto L66;
     */
    /* JADX WARN: Code restructure failed: missing block: B:245:0x015a, code lost:
    
        if (r9 != false) goto L66;
     */
    /* JADX WARN: Code restructure failed: missing block: B:246:0x015c, code lost:
    
        if (r11 != false) goto L66;
     */
    /* JADX WARN: Code restructure failed: missing block: B:247:0x015e, code lost:
    
        if (r14 != false) goto L66;
     */
    /* JADX WARN: Code restructure failed: missing block: B:249:0x0161, code lost:
    
        if (r10 != true) goto L66;
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x03ea, code lost:
    
        r11 = r7.gK(r11) + 1;
        r2 = r7.gK(r2) + 1;
        r0.position(r18 + r11);
        r7 = r0.getInt();
     */
    /* JADX WARN: Code restructure failed: missing block: B:250:0x0163, code lost:
    
        if (r13 != false) goto L66;
     */
    /* JADX WARN: Code restructure failed: missing block: B:251:0x0165, code lost:
    
        r2 = 14;
     */
    /* JADX WARN: Code restructure failed: missing block: B:252:0x0125, code lost:
    
        r2 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:253:0x0113, code lost:
    
        r14 = r19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:254:0x0111, code lost:
    
        r11 = r18;
     */
    /* JADX WARN: Code restructure failed: missing block: B:255:0x0169, code lost:
    
        r11 = r18;
        r14 = r19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:256:0x016d, code lost:
    
        if (r2 != 0) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:257:0x016f, code lost:
    
        if (r12 != false) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:258:0x0171, code lost:
    
        if (r9 != false) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:259:0x0173, code lost:
    
        if (r11 != false) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0400, code lost:
    
        if (r7 != 1515870810) goto L265;
     */
    /* JADX WARN: Code restructure failed: missing block: B:261:0x0176, code lost:
    
        if (r14 != true) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:262:0x0178, code lost:
    
        if (r10 != false) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:263:0x017a, code lost:
    
        if (r13 != false) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:264:0x017c, code lost:
    
        r2 = 7;
     */
    /* JADX WARN: Code restructure failed: missing block: B:266:0x0180, code lost:
    
        if (r2 != 6) goto L145;
     */
    /* JADX WARN: Code restructure failed: missing block: B:267:0x0182, code lost:
    
        if (r12 != false) goto L145;
     */
    /* JADX WARN: Code restructure failed: missing block: B:268:0x0184, code lost:
    
        if (r9 != false) goto L145;
     */
    /* JADX WARN: Code restructure failed: missing block: B:269:0x0186, code lost:
    
        if (r11 != false) goto L145;
     */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x0402, code lost:
    
        if (r15 != true) goto L264;
     */
    /* JADX WARN: Code restructure failed: missing block: B:271:0x0189, code lost:
    
        if (r14 != true) goto L145;
     */
    /* JADX WARN: Code restructure failed: missing block: B:272:0x018b, code lost:
    
        if (r10 != false) goto L145;
     */
    /* JADX WARN: Code restructure failed: missing block: B:273:0x018d, code lost:
    
        if (r13 != false) goto L145;
     */
    /* JADX WARN: Code restructure failed: missing block: B:274:0x018f, code lost:
    
        r2 = 8;
     */
    /* JADX WARN: Code restructure failed: missing block: B:275:0x0192, code lost:
    
        if (r2 != 0) goto L154;
     */
    /* JADX WARN: Code restructure failed: missing block: B:276:0x0194, code lost:
    
        if (r12 != false) goto L154;
     */
    /* JADX WARN: Code restructure failed: missing block: B:277:0x0196, code lost:
    
        if (r9 != false) goto L154;
     */
    /* JADX WARN: Code restructure failed: missing block: B:279:0x0199, code lost:
    
        if (r11 != true) goto L154;
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x0404, code lost:
    
        r23 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:280:0x019b, code lost:
    
        if (r14 != false) goto L154;
     */
    /* JADX WARN: Code restructure failed: missing block: B:281:0x019d, code lost:
    
        if (r10 != false) goto L154;
     */
    /* JADX WARN: Code restructure failed: missing block: B:282:0x019f, code lost:
    
        if (r13 != false) goto L154;
     */
    /* JADX WARN: Code restructure failed: missing block: B:283:0x01a1, code lost:
    
        r2 = 11;
     */
    /* JADX WARN: Code restructure failed: missing block: B:285:0x01a5, code lost:
    
        if (r2 != 6) goto L164;
     */
    /* JADX WARN: Code restructure failed: missing block: B:286:0x01a7, code lost:
    
        if (r12 != false) goto L164;
     */
    /* JADX WARN: Code restructure failed: missing block: B:287:0x01a9, code lost:
    
        if (r9 != false) goto L164;
     */
    /* JADX WARN: Code restructure failed: missing block: B:289:0x01ac, code lost:
    
        if (r11 != true) goto L164;
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x0406, code lost:
    
        r24 = r3;
        r17 = r20;
        r5 = r21;
        r19 = r22;
        r15 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:290:0x01ae, code lost:
    
        if (r14 != false) goto L164;
     */
    /* JADX WARN: Code restructure failed: missing block: B:291:0x01b0, code lost:
    
        if (r10 != false) goto L164;
     */
    /* JADX WARN: Code restructure failed: missing block: B:292:0x01b2, code lost:
    
        if (r13 != false) goto L164;
     */
    /* JADX WARN: Code restructure failed: missing block: B:293:0x01b4, code lost:
    
        r2 = 12;
     */
    /* JADX WARN: Code restructure failed: missing block: B:294:0x01b7, code lost:
    
        if (r2 != 0) goto L173;
     */
    /* JADX WARN: Code restructure failed: missing block: B:295:0x01b9, code lost:
    
        if (r12 != false) goto L173;
     */
    /* JADX WARN: Code restructure failed: missing block: B:296:0x01bb, code lost:
    
        if (r9 != false) goto L173;
     */
    /* JADX WARN: Code restructure failed: missing block: B:297:0x01bd, code lost:
    
        if (r11 != false) goto L173;
     */
    /* JADX WARN: Code restructure failed: missing block: B:298:0x01bf, code lost:
    
        if (r14 != false) goto L173;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x0482, code lost:
    
        if (r23 != false) goto L301;
     */
    /* JADX WARN: Code restructure failed: missing block: B:300:0x01c2, code lost:
    
        if (r10 != true) goto L173;
     */
    /* JADX WARN: Code restructure failed: missing block: B:301:0x01c4, code lost:
    
        if (r13 != false) goto L173;
     */
    /* JADX WARN: Code restructure failed: missing block: B:302:0x01c6, code lost:
    
        r2 = 15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:303:0x01c9, code lost:
    
        if (r2 != 2) goto L66;
     */
    /* JADX WARN: Code restructure failed: missing block: B:304:0x01cb, code lost:
    
        if (r12 != false) goto L66;
     */
    /* JADX WARN: Code restructure failed: missing block: B:305:0x01cd, code lost:
    
        if (r9 != false) goto L66;
     */
    /* JADX WARN: Code restructure failed: missing block: B:306:0x01cf, code lost:
    
        if (r11 != false) goto L66;
     */
    /* JADX WARN: Code restructure failed: missing block: B:307:0x01d1, code lost:
    
        if (r14 != false) goto L66;
     */
    /* JADX WARN: Code restructure failed: missing block: B:309:0x01d4, code lost:
    
        if (r10 != true) goto L66;
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x0484, code lost:
    
        r26.bcS += r2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:310:0x01d6, code lost:
    
        if (r13 != false) goto L66;
     */
    /* JADX WARN: Code restructure failed: missing block: B:311:0x01d8, code lost:
    
        r2 = 16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:312:0x0078, code lost:
    
        r1 = r9;
     */
    /* JADX WARN: Code restructure failed: missing block: B:313:0x0064, code lost:
    
        r0 = 3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:314:0x0066, code lost:
    
        r0 = 2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:315:0x0068, code lost:
    
        r0 = 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:316:0x006a, code lost:
    
        r0 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x0489, code lost:
    
        r0.position(r18 + r2);
        r18 = r5;
        r2 = r23;
        r3 = r24;
        r1 = -1;
        r5 = 0;
        r11 = 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x0414, code lost:
    
        if (r7 != 1191201283) goto L271;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x0418, code lost:
    
        if (r20 != true) goto L270;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x041a, code lost:
    
        r23 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x041c, code lost:
    
        r24 = r3;
        r5 = r21;
        r19 = r22;
        r17 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x042b, code lost:
    
        if (r7 != 496366178) goto L277;
     */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x042f, code lost:
    
        if (r21 != true) goto L276;
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x0431, code lost:
    
        r23 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x0433, code lost:
    
        r24 = r3;
        r17 = r20;
        r19 = r22;
        r5 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x043b, code lost:
    
        r24 = r3;
        r5 = r21;
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x0442, code lost:
    
        if (r7 != 1700671838) goto L283;
     */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x0446, code lost:
    
        if (r22 != true) goto L282;
     */
    /* JADX WARN: Code restructure failed: missing block: B:50:0x0448, code lost:
    
        r23 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:51:0x044a, code lost:
    
        r17 = r20;
        r19 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:53:0x0454, code lost:
    
        if (r7 != 176167201) goto L288;
     */
    /* JADX WARN: Code restructure failed: missing block: B:54:0x0456, code lost:
    
        if (r13 != true) goto L287;
     */
    /* JADX WARN: Code restructure failed: missing block: B:55:0x0458, code lost:
    
        r23 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x045a, code lost:
    
        r19 = r22;
        r17 = r20;
        r13 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:58:0x0463, code lost:
    
        if (r7 != 1101174087) goto L293;
     */
    /* JADX WARN: Code restructure failed: missing block: B:59:0x0465, code lost:
    
        if (r10 != true) goto L292;
     */
    /* JADX WARN: Code restructure failed: missing block: B:60:0x0467, code lost:
    
        r23 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:61:0x0469, code lost:
    
        r19 = r22;
        r17 = r20;
        r10 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:63:0x0472, code lost:
    
        if (r7 != 45126241) goto L298;
     */
    /* JADX WARN: Code restructure failed: missing block: B:64:0x0474, code lost:
    
        if (r12 != true) goto L297;
     */
    /* JADX WARN: Code restructure failed: missing block: B:65:0x0476, code lost:
    
        r23 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x0478, code lost:
    
        r19 = r22;
        r17 = r20;
        r12 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:67:0x047e, code lost:
    
        r19 = r22;
        r17 = r20;
     */
    /* JADX WARN: Code restructure failed: missing block: B:68:0x03e8, code lost:
    
        r11 = 12;
     */
    /* JADX WARN: Code restructure failed: missing block: B:71:0x04b0, code lost:
    
        throw new java.io.IOException("No DTS_SYNCWORD_* found at " + r0.position());
     */
    /* JADX WARN: Code restructure failed: missing block: B:74:0x02e0, code lost:
    
        if (r8 != 1) goto L346;
     */
    /* JADX WARN: Code restructure failed: missing block: B:76:0x02ed, code lost:
    
        r5 = new def.aev(r0);
        r7 = r5.gK(1);
        r9 = r5.gK(5);
        r8 = r5.gK(1);
     */
    /* JADX WARN: Code restructure failed: missing block: B:77:0x02ff, code lost:
    
        if (r7 != 1) goto L354;
     */
    /* JADX WARN: Code restructure failed: missing block: B:79:0x0303, code lost:
    
        if (r9 != 31) goto L350;
     */
    /* JADX WARN: Code restructure failed: missing block: B:80:0x0305, code lost:
    
        if (r8 == 0) goto L229;
     */
    /* JADX WARN: Code restructure failed: missing block: B:81:0x0309, code lost:
    
        r26.bcT = (r5.gK(7) + 1) * 32;
        r1 = r5.gK(14);
        r26.bcS += r1 + 1;
        r9 = r5.gK(6);
        r26.bcQ = fz(r5.gK(4));
        r26.bcR = fy(r5.gK(5));
     */
    /* JADX WARN: Code restructure failed: missing block: B:82:0x0340, code lost:
    
        if (r5.gK(1) == 0) goto L233;
     */
    /* JADX WARN: Code restructure failed: missing block: B:83:0x0344, code lost:
    
        r5.gK(1);
        r5.gK(1);
        r5.gK(1);
        r5.gK(1);
        r16 = r5.gK(3);
        r14 = r5.gK(1);
        r5.gK(1);
        r23 = r2;
        r5.gK(2);
        r5.gK(1);
     */
    /* JADX WARN: Code restructure failed: missing block: B:84:0x0365, code lost:
    
        if (r8 != 1) goto L236;
     */
    /* JADX WARN: Code restructure failed: missing block: B:85:0x0367, code lost:
    
        r5.gK(16);
     */
    /* JADX WARN: Code restructure failed: missing block: B:86:0x036c, code lost:
    
        r5.gK(1);
        r8 = r5.gK(4);
        r5.gK(2);
     */
    /* JADX WARN: Code restructure failed: missing block: B:87:0x037c, code lost:
    
        switch(r5.gK(3)) {
            case 0: goto L242;
            case 1: goto L242;
            case 2: goto L241;
            case 3: goto L241;
            case 4: goto L353;
            case 5: goto L240;
            case 6: goto L240;
            default: goto L353;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:88:0x0381, code lost:
    
        r26.axt = 24;
     */
    /* JADX WARN: Code restructure failed: missing block: B:89:0x038f, code lost:
    
        r5.gK(1);
        r5.gK(1);
     */
    /* JADX WARN: Code restructure failed: missing block: B:90:0x0396, code lost:
    
        switch(r8) {
            case 6: goto L247;
            case 7: goto L246;
            default: goto L245;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:91:0x0399, code lost:
    
        r5.gK(4);
     */
    /* JADX WARN: Code restructure failed: missing block: B:92:0x03a7, code lost:
    
        r0.position((r18 + r1) + 1);
        r17 = r20;
        r18 = r21;
        r19 = r22;
        r2 = r23;
        r1 = -1;
        r5 = 0;
        r8 = 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:94:0x039e, code lost:
    
        r5.gK(4);
     */
    /* JADX WARN: Code restructure failed: missing block: B:95:0x03a3, code lost:
    
        r5.gK(4);
     */
    /* JADX WARN: Code restructure failed: missing block: B:96:0x0386, code lost:
    
        r26.axt = 20;
     */
    /* JADX WARN: Code restructure failed: missing block: B:97:0x038b, code lost:
    
        r26.axt = 16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:99:0x037f, code lost:
    
        return false;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v12, types: [def.ace] */
    /* JADX WARN: Type inference failed for: r0v16, types: [def.ace] */
    /* JADX WARN: Type inference failed for: r0v18, types: [def.ace] */
    /* JADX WARN: Type inference failed for: r0v35, types: [def.ace] */
    /* JADX WARN: Type inference failed for: r5v0 */
    /* JADX WARN: Type inference failed for: r5v12 */
    /* JADX WARN: Type inference failed for: r5v14 */
    /* JADX WARN: Type inference failed for: r5v15 */
    /* JADX WARN: Type inference failed for: r5v24 */
    /* JADX WARN: Type inference failed for: r5v7, types: [boolean, int] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean Ko() throws IOException {
        ByteBuffer l = this.aND.l(0L, 25000L);
        int i = l.getInt();
        int i2 = l.getInt();
        if (i != 1146377032 || i2 != 1145586770) {
            throw new IOException("data does not start with 'DTSHDHDR' as required for a DTS-HD file");
        }
        while (true) {
            ?? r5 = 0;
            if ((i != 1398035021 || i2 != 1145132097) && l.remaining() > 100) {
                int i3 = (int) l.getLong();
                if (i == 1146377032 && i2 == 1145586770) {
                    a(i3, l);
                } else if (i == 1129271877 && i2 == 1397968196) {
                    if (!b(i3, l)) {
                        return false;
                    }
                } else {
                    if (i == 1096110162 && i2 == 759710802) {
                        if (!c(i3, l)) {
                            return false;
                        }
                    } else if (i == 1163416659 && i2 == 1398754628) {
                        if (!d(i3, l)) {
                            return false;
                        }
                    } else {
                        for (int i4 = 0; i4 < i3; i4++) {
                            l.get();
                        }
                    }
                }
                i = l.getInt();
                i2 = l.getInt();
            }
        }
    }

    private List<abd> a(aap aapVar, int i, long j, int i2) throws IOException {
        a aVar = new a(aapVar, i, j, i2);
        ArrayList arrayList = new ArrayList();
        while (true) {
            final ByteBuffer Kp = aVar.Kp();
            if (Kp != null) {
                arrayList.add(new abd() { // from class: com.googlecode.mp4parser.authoring.tracks.m.1
                    @Override // def.abd
                    public void c(WritableByteChannel writableByteChannel) throws IOException {
                        writableByteChannel.write((ByteBuffer) Kp.rewind());
                    }

                    @Override // def.abd
                    public long getSize() {
                        return Kp.rewind().remaining();
                    }

                    @Override // def.abd
                    public ByteBuffer asByteBuffer() {
                        return Kp;
                    }
                });
            } else {
                System.err.println("all samples found");
                return arrayList;
            }
        }
    }

    private int fy(int i) throws IOException {
        switch (i) {
            case 0:
                return 32;
            case 1:
                return 56;
            case 2:
                return 64;
            case 3:
                return 96;
            case 4:
                return 112;
            case 5:
                return 128;
            case 6:
                return 192;
            case 7:
                return 224;
            case 8:
                return 256;
            case 9:
                return 320;
            case 10:
                return 384;
            case 11:
                return 448;
            case 12:
                return 512;
            case 13:
                return 576;
            case 14:
                return 640;
            case 15:
                return com.mimikko.schedule.utils.audiopicker.d.ddZ;
            case 16:
                return 960;
            case 17:
                return 1024;
            case 18:
                return 1152;
            case 19:
                return 1280;
            case 20:
                return 1344;
            case 21:
                return 1408;
            case 22:
                return 1411;
            case 23:
                return 1472;
            case 24:
                return 1536;
            case 25:
                return -1;
            default:
                throw new IOException("Unknown bitrate value");
        }
    }

    private int fz(int i) throws IOException {
        switch (i) {
            case 1:
                return 8000;
            case 2:
                return 16000;
            case 3:
                return 32000;
            case 4:
            case 5:
            case 9:
            case 10:
            default:
                throw new IOException("Unknown Sample Rate");
            case 6:
                return 11025;
            case 7:
                return 22050;
            case 8:
                return 44100;
            case 11:
                return 12000;
            case 12:
                return 24000;
            case 13:
                return 48000;
        }
    }

    /* compiled from: DTSTrackImpl.java */
    class a {
        ByteBuffer aFQ;
        aap aND;
        long bcq;
        int bcr = 0;
        private final int bdv;
        long bdw;
        long start;

        a(aap aapVar, long j, long j2, int i) throws IOException {
            this.aND = aapVar;
            this.bcq = j;
            this.bdw = j2 + j;
            this.bdv = i;
            Kh();
        }

        public ByteBuffer Kp() throws IOException {
            while (true) {
                try {
                    if (this.bdv == 1) {
                        if (Kr()) {
                            break;
                        }
                        Kk();
                    } else {
                        if (Kq()) {
                            break;
                        }
                        Kk();
                    }
                } catch (EOFException unused) {
                    return null;
                }
                return null;
            }
            Kv();
            while (true) {
                if (this.bdv == 1) {
                    if (Kt()) {
                        break;
                    }
                    Ku();
                } else {
                    if (Ks()) {
                        break;
                    }
                    Ku();
                }
                return null;
            }
            return Kw();
        }

        private void Kh() throws IOException {
            System.err.println("Fill Buffer");
            this.aFQ = this.aND.l(this.bcq, Math.min(this.bdw - this.bcq, 67108864L));
        }

        private boolean Kq() throws IOException {
            return a((byte) 100, (byte) 88, (byte) 32, (byte) 37);
        }

        private boolean Kr() throws IOException {
            return a(byx.MAX_VALUE, (byte) -2, byx.MIN_VALUE, (byte) 1);
        }

        private boolean a(byte b, byte b2, byte b3, byte b4) throws IOException {
            if (this.aFQ.limit() - this.bcr >= 4) {
                return this.aFQ.get(this.bcr) == b && this.aFQ.get(this.bcr + 1) == b2 && this.aFQ.get(this.bcr + 2) == b3 && this.aFQ.get(this.bcr + 3) == b4;
            }
            if (this.bcq + this.bcr + 4 < this.aND.size()) {
                return false;
            }
            throw new EOFException();
        }

        private boolean Ks() throws IOException {
            return b((byte) 100, (byte) 88, (byte) 32, (byte) 37);
        }

        private boolean Kt() throws IOException {
            return b(byx.MAX_VALUE, (byte) -2, byx.MIN_VALUE, (byte) 1);
        }

        private boolean b(byte b, byte b2, byte b3, byte b4) throws IOException {
            if (this.aFQ.limit() - this.bcr >= 4) {
                if ((this.bcq + this.bcr) % PlaybackStateCompat.ACTION_SET_CAPTIONING_ENABLED == 0) {
                    PrintStream printStream = System.err;
                    StringBuilder sb = new StringBuilder();
                    sb.append(((this.bcq + this.bcr) / 1024) / 1024);
                    printStream.println(sb.toString());
                }
                return this.aFQ.get(this.bcr) == b && this.aFQ.get(this.bcr + 1) == b2 && this.aFQ.get(this.bcr + 2) == b3 && this.aFQ.get(this.bcr + 3) == b4;
            }
            if (this.bcq + this.bcr + 4 > this.bdw) {
                return this.bcq + ((long) this.bcr) == this.bdw;
            }
            this.bcq = this.start;
            this.bcr = 0;
            Kh();
            return Kr();
        }

        private void Kk() {
            this.bcr++;
        }

        private void Ku() {
            this.bcr += 4;
        }

        private void Kv() {
            this.start = this.bcq + this.bcr;
            this.bcr += 4;
        }

        private ByteBuffer Kw() {
            if (this.start >= this.bcq) {
                this.aFQ.position((int) (this.start - this.bcq));
                ByteBuffer slice = this.aFQ.slice();
                slice.limit((int) (this.bcr - (this.start - this.bcq)));
                return slice;
            }
            throw new RuntimeException("damn! NAL exceeds buffer");
        }
    }
}
