package com.umeng.commonsdk.proguard;

import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;

/* compiled from: TBinaryProtocol.java */
/* loaded from: classes2.dex */
public class ad extends ak {
    protected static final int a = -65536;
    protected static final int b = -2147418112;
    private static final ap h = new ap();
    protected boolean c;
    protected boolean d;
    protected int e;
    protected boolean f;
    private byte[] i;
    private byte[] j;
    private byte[] k;
    private byte[] l;
    private byte[] m;
    private byte[] n;
    private byte[] o;
    private byte[] p;

    @Override // com.umeng.commonsdk.proguard.ak
    public void a() {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(ap apVar) {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void b() {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void c() {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void e() {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void f() {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void g() {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void i() {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void k() {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void m() {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void o() {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void q() {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void s() {
    }

    /* compiled from: TBinaryProtocol.java */
    public static class a implements am {
        protected boolean a;
        protected boolean b;
        protected int c;

        public a() {
            this(false, true);
        }

        public a(boolean z, boolean z2) {
            this(z, z2, 0);
        }

        public a(boolean z, boolean z2, int i) {
            this.a = false;
            this.b = true;
            this.a = z;
            this.b = z2;
            this.c = i;
        }

        @Override // com.umeng.commonsdk.proguard.am
        public ak a(ay ayVar) {
            ad adVar = new ad(ayVar, this.a, this.b);
            if (this.c != 0) {
                adVar.c(this.c);
            }
            return adVar;
        }
    }

    public ad(ay ayVar) {
        this(ayVar, false, true);
    }

    public ad(ay ayVar, boolean z, boolean z2) {
        super(ayVar);
        this.c = false;
        this.d = true;
        this.f = false;
        this.i = new byte[1];
        this.j = new byte[2];
        this.k = new byte[4];
        this.l = new byte[8];
        this.m = new byte[1];
        this.n = new byte[2];
        this.o = new byte[4];
        this.p = new byte[8];
        this.c = z;
        this.d = z2;
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(ai aiVar) throws r {
        if (this.d) {
            a(b | aiVar.b);
            a(aiVar.a);
            a(aiVar.c);
        } else {
            a(aiVar.a);
            a(aiVar.b);
            a(aiVar.c);
        }
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(af afVar) throws r {
        a(afVar.b);
        a(afVar.c);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void d() throws r {
        a((byte) 0);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(ah ahVar) throws r {
        a(ahVar.a);
        a(ahVar.b);
        a(ahVar.c);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(ag agVar) throws r {
        a(agVar.a);
        a(agVar.b);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(ao aoVar) throws r {
        a(aoVar.a);
        a(aoVar.b);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(boolean z) throws r {
        a(z ? (byte) 1 : (byte) 0);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(byte b2) throws r {
        this.i[0] = b2;
        this.g.b(this.i, 0, 1);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(short s) throws r {
        this.j[0] = (byte) ((s >> 8) & 255);
        this.j[1] = (byte) (s & 255);
        this.g.b(this.j, 0, 2);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(int i) throws r {
        this.k[0] = (byte) ((i >> 24) & 255);
        this.k[1] = (byte) ((i >> 16) & 255);
        this.k[2] = (byte) ((i >> 8) & 255);
        this.k[3] = (byte) (i & 255);
        this.g.b(this.k, 0, 4);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(long j) throws r {
        this.l[0] = (byte) ((j >> 56) & 255);
        this.l[1] = (byte) ((j >> 48) & 255);
        this.l[2] = (byte) ((j >> 40) & 255);
        this.l[3] = (byte) ((j >> 32) & 255);
        this.l[4] = (byte) ((j >> 24) & 255);
        this.l[5] = (byte) ((j >> 16) & 255);
        this.l[6] = (byte) ((j >> 8) & 255);
        this.l[7] = (byte) (j & 255);
        this.g.b(this.l, 0, 8);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(double d) throws r {
        a(Double.doubleToLongBits(d));
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(String str) throws r {
        try {
            byte[] bytes = str.getBytes("UTF-8");
            a(bytes.length);
            this.g.b(bytes, 0, bytes.length);
        } catch (UnsupportedEncodingException unused) {
            throw new r("JVM DOES NOT SUPPORT UTF-8");
        }
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(ByteBuffer byteBuffer) throws r {
        int limit = byteBuffer.limit() - byteBuffer.position();
        a(limit);
        this.g.b(byteBuffer.array(), byteBuffer.position() + byteBuffer.arrayOffset(), limit);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public ai h() throws r {
        int w = w();
        if (w < 0) {
            if (((-65536) & w) != b) {
                throw new al(4, "Bad version in readMessageBegin");
            }
            return new ai(z(), (byte) (w & 255), w());
        }
        if (this.c) {
            throw new al(4, "Missing version in readMessageBegin, old client?");
        }
        return new ai(b(w), u(), w());
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public ap j() {
        return h;
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public af l() throws r {
        byte u = u();
        return new af("", u, u == 0 ? (short) 0 : v());
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public ah n() throws r {
        return new ah(u(), u(), w());
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public ag p() throws r {
        return new ag(u(), w());
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public ao r() throws r {
        return new ao(u(), w());
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public boolean t() throws r {
        return u() == 1;
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public byte u() throws r {
        if (this.g.h() >= 1) {
            byte b2 = this.g.f()[this.g.g()];
            this.g.a(1);
            return b2;
        }
        a(this.m, 0, 1);
        return this.m[0];
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public short v() throws r {
        byte[] bArr = this.n;
        int i = 0;
        if (this.g.h() >= 2) {
            bArr = this.g.f();
            i = this.g.g();
            this.g.a(2);
        } else {
            a(this.n, 0, 2);
        }
        return (short) ((bArr[i + 1] & com.liulishuo.filedownloader.model.b.bAr) | ((bArr[i] & com.liulishuo.filedownloader.model.b.bAr) << 8));
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public int w() throws r {
        byte[] bArr = this.o;
        int i = 0;
        if (this.g.h() >= 4) {
            bArr = this.g.f();
            i = this.g.g();
            this.g.a(4);
        } else {
            a(this.o, 0, 4);
        }
        return (bArr[i + 3] & com.liulishuo.filedownloader.model.b.bAr) | ((bArr[i] & com.liulishuo.filedownloader.model.b.bAr) << 24) | ((bArr[i + 1] & com.liulishuo.filedownloader.model.b.bAr) << 16) | ((bArr[i + 2] & com.liulishuo.filedownloader.model.b.bAr) << 8);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public long x() throws r {
        byte[] bArr = this.p;
        int i = 0;
        if (this.g.h() >= 8) {
            bArr = this.g.f();
            i = this.g.g();
            this.g.a(8);
        } else {
            a(this.p, 0, 8);
        }
        return (bArr[i + 7] & com.liulishuo.filedownloader.model.b.bAr) | ((bArr[i] & com.liulishuo.filedownloader.model.b.bAr) << 56) | ((bArr[i + 1] & com.liulishuo.filedownloader.model.b.bAr) << 48) | ((bArr[i + 2] & com.liulishuo.filedownloader.model.b.bAr) << 40) | ((bArr[i + 3] & com.liulishuo.filedownloader.model.b.bAr) << 32) | ((bArr[i + 4] & com.liulishuo.filedownloader.model.b.bAr) << 24) | ((bArr[i + 5] & com.liulishuo.filedownloader.model.b.bAr) << 16) | ((bArr[i + 6] & com.liulishuo.filedownloader.model.b.bAr) << 8);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public double y() throws r {
        return Double.longBitsToDouble(x());
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public String z() throws r {
        int w = w();
        if (this.g.h() >= w) {
            try {
                String str = new String(this.g.f(), this.g.g(), w, "UTF-8");
                this.g.a(w);
                return str;
            } catch (UnsupportedEncodingException unused) {
                throw new r("JVM DOES NOT SUPPORT UTF-8");
            }
        }
        return b(w);
    }

    public String b(int i) throws r {
        try {
            d(i);
            byte[] bArr = new byte[i];
            this.g.d(bArr, 0, i);
            return new String(bArr, "UTF-8");
        } catch (UnsupportedEncodingException unused) {
            throw new r("JVM DOES NOT SUPPORT UTF-8");
        }
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public ByteBuffer A() throws r {
        int w = w();
        d(w);
        if (this.g.h() >= w) {
            ByteBuffer wrap = ByteBuffer.wrap(this.g.f(), this.g.g(), w);
            this.g.a(w);
            return wrap;
        }
        byte[] bArr = new byte[w];
        this.g.d(bArr, 0, w);
        return ByteBuffer.wrap(bArr);
    }

    private int a(byte[] bArr, int i, int i2) throws r {
        d(i2);
        return this.g.d(bArr, i, i2);
    }

    public void c(int i) {
        this.e = i;
        this.f = true;
    }

    protected void d(int i) throws r {
        if (i < 0) {
            throw new al("Negative length: " + i);
        }
        if (this.f) {
            this.e -= i;
            if (this.e >= 0) {
                return;
            }
            throw new al("Message length exceeded: " + i);
        }
    }
}
