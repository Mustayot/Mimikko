package com.umeng.commonsdk.proguard;

import def.byx;
import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;

/* compiled from: TCompactProtocol.java */
/* loaded from: classes2.dex */
public class ae extends ak {
    private static final ap d = new ap("");
    private static final af e = new af("", (byte) 0, 0);
    private static final byte[] f = new byte[16];
    private static final byte h = -126;
    private static final byte i = 1;
    private static final byte j = 31;
    private static final byte k = -32;
    private static final int l = 5;
    byte[] a;
    byte[] b;
    byte[] c;
    private j m;
    private short n;
    private af o;
    private Boolean p;
    private final long q;
    private byte[] r;

    private int c(int i2) {
        return (i2 >> 31) ^ (i2 << 1);
    }

    private long c(long j2) {
        return (j2 >> 63) ^ (j2 << 1);
    }

    private boolean c(byte b2) {
        int i2 = b2 & ar.m;
        return i2 == 1 || i2 == 2;
    }

    private long d(long j2) {
        return (-(j2 & 1)) ^ (j2 >>> 1);
    }

    private int g(int i2) {
        return (-(i2 & 1)) ^ (i2 >>> 1);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a() throws r {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void c() throws r {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void e() throws r {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void f() throws r {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void g() throws r {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void i() throws r {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void m() throws r {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void o() throws r {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void q() throws r {
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void s() throws r {
    }

    static {
        f[0] = 0;
        f[2] = 1;
        f[3] = 3;
        f[6] = 4;
        f[8] = 5;
        f[10] = 6;
        f[4] = 7;
        f[11] = 8;
        f[15] = 9;
        f[14] = 10;
        f[13] = 11;
        f[12] = 12;
    }

    /* compiled from: TCompactProtocol.java */
    public static class a implements am {
        private final long a;

        public a() {
            this.a = -1L;
        }

        public a(int i) {
            this.a = i;
        }

        @Override // com.umeng.commonsdk.proguard.am
        public ak a(ay ayVar) {
            return new ae(ayVar, this.a);
        }
    }

    /* compiled from: TCompactProtocol.java */
    private static class b {
        public static final byte a = 1;
        public static final byte b = 2;
        public static final byte c = 3;
        public static final byte d = 4;
        public static final byte e = 5;
        public static final byte f = 6;
        public static final byte g = 7;
        public static final byte h = 8;
        public static final byte i = 9;
        public static final byte j = 10;
        public static final byte k = 11;
        public static final byte l = 12;

        private b() {
        }
    }

    public ae(ay ayVar, long j2) {
        super(ayVar);
        this.m = new j(15);
        this.n = (short) 0;
        this.o = null;
        this.p = null;
        this.a = new byte[5];
        this.b = new byte[10];
        this.r = new byte[1];
        this.c = new byte[1];
        this.q = j2;
    }

    public ae(ay ayVar) {
        this(ayVar, -1L);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void B() {
        this.m.c();
        this.n = (short) 0;
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(ai aiVar) throws r {
        b(h);
        d(((aiVar.b << 5) & (-32)) | 1);
        b(aiVar.c);
        a(aiVar.a);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(ap apVar) throws r {
        this.m.a(this.n);
        this.n = (short) 0;
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void b() throws r {
        this.n = this.m.a();
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(af afVar) throws r {
        if (afVar.b == 2) {
            this.o = afVar;
        } else {
            a(afVar, (byte) -1);
        }
    }

    private void a(af afVar, byte b2) throws r {
        if (b2 == -1) {
            b2 = e(afVar.b);
        }
        if (afVar.c > this.n && afVar.c - this.n <= 15) {
            d(b2 | ((afVar.c - this.n) << 4));
        } else {
            b(b2);
            a(afVar.c);
        }
        this.n = afVar.c;
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void d() throws r {
        b((byte) 0);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(ah ahVar) throws r {
        if (ahVar.c == 0) {
            d(0);
            return;
        }
        b(ahVar.c);
        d(e(ahVar.b) | (e(ahVar.a) << 4));
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(ag agVar) throws r {
        a(agVar.a, agVar.b);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(ao aoVar) throws r {
        a(aoVar.a, aoVar.b);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(boolean z) throws r {
        if (this.o != null) {
            a(this.o, z ? (byte) 1 : (byte) 2);
            this.o = null;
        } else {
            b(z ? (byte) 1 : (byte) 2);
        }
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(byte b2) throws r {
        b(b2);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(short s) throws r {
        b(c((int) s));
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(int i2) throws r {
        b(c(i2));
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(long j2) throws r {
        b(c(j2));
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(double d2) throws r {
        byte[] bArr = {0, 0, 0, 0, 0, 0, 0, 0};
        a(Double.doubleToLongBits(d2), bArr, 0);
        this.g.b(bArr);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(String str) throws r {
        try {
            byte[] bytes = str.getBytes("UTF-8");
            a(bytes, 0, bytes.length);
        } catch (UnsupportedEncodingException unused) {
            throw new r("UTF-8 not supported!");
        }
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void a(ByteBuffer byteBuffer) throws r {
        a(byteBuffer.array(), byteBuffer.position() + byteBuffer.arrayOffset(), byteBuffer.limit() - byteBuffer.position());
    }

    private void a(byte[] bArr, int i2, int i3) throws r {
        b(i3);
        this.g.b(bArr, i2, i3);
    }

    protected void a(byte b2, int i2) throws r {
        if (i2 <= 14) {
            d(e(b2) | (i2 << 4));
        } else {
            d(e(b2) | 240);
            b(i2);
        }
    }

    private void b(int i2) throws r {
        int i3 = 0;
        while ((i2 & (-128)) != 0) {
            this.a[i3] = (byte) ((i2 & 127) | 128);
            i2 >>>= 7;
            i3++;
        }
        this.a[i3] = (byte) i2;
        this.g.b(this.a, 0, i3 + 1);
    }

    private void b(long j2) throws r {
        int i2 = 0;
        while (((-128) & j2) != 0) {
            this.b[i2] = (byte) ((127 & j2) | 128);
            j2 >>>= 7;
            i2++;
        }
        this.b[i2] = (byte) j2;
        this.g.b(this.b, 0, i2 + 1);
    }

    private void a(long j2, byte[] bArr, int i2) {
        bArr[i2 + 0] = (byte) (j2 & 255);
        bArr[i2 + 1] = (byte) ((j2 >> 8) & 255);
        bArr[i2 + 2] = (byte) ((j2 >> 16) & 255);
        bArr[i2 + 3] = (byte) ((j2 >> 24) & 255);
        bArr[i2 + 4] = (byte) ((j2 >> 32) & 255);
        bArr[i2 + 5] = (byte) ((j2 >> 40) & 255);
        bArr[i2 + 6] = (byte) ((j2 >> 48) & 255);
        bArr[i2 + 7] = (byte) ((j2 >> 56) & 255);
    }

    private void b(byte b2) throws r {
        this.r[0] = b2;
        this.g.b(this.r);
    }

    private void d(int i2) throws r {
        b((byte) i2);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public ai h() throws r {
        byte u = u();
        if (u != -126) {
            throw new al("Expected protocol id " + Integer.toHexString(-126) + " but got " + Integer.toHexString(u));
        }
        byte u2 = u();
        byte b2 = (byte) (u2 & j);
        if (b2 != 1) {
            throw new al("Expected version 1 but got " + ((int) b2));
        }
        return new ai(z(), (byte) ((u2 >> 5) & 3), E());
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public ap j() throws r {
        this.m.a(this.n);
        this.n = (short) 0;
        return d;
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public void k() throws r {
        this.n = this.m.a();
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public af l() throws r {
        short s;
        byte u = u();
        if (u == 0) {
            return e;
        }
        short s2 = (short) ((u & 240) >> 4);
        if (s2 == 0) {
            s = v();
        } else {
            s = (short) (this.n + s2);
        }
        byte b2 = (byte) (u & ar.m);
        af afVar = new af("", d(b2), s);
        if (c(u)) {
            this.p = b2 == 1 ? Boolean.TRUE : Boolean.FALSE;
        }
        this.n = afVar.c;
        return afVar;
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public ah n() throws r {
        int E = E();
        byte u = E == 0 ? (byte) 0 : u();
        return new ah(d((byte) (u >> 4)), d((byte) (u & ar.m)), E);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public ag p() throws r {
        byte u = u();
        int i2 = (u >> 4) & 15;
        if (i2 == 15) {
            i2 = E();
        }
        return new ag(d(u), i2);
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public ao r() throws r {
        return new ao(p());
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public boolean t() throws r {
        if (this.p == null) {
            return u() == 1;
        }
        boolean booleanValue = this.p.booleanValue();
        this.p = null;
        return booleanValue;
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public byte u() throws r {
        if (this.g.h() > 0) {
            byte b2 = this.g.f()[this.g.g()];
            this.g.a(1);
            return b2;
        }
        this.g.d(this.c, 0, 1);
        return this.c[0];
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public short v() throws r {
        return (short) g(E());
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public int w() throws r {
        return g(E());
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public long x() throws r {
        return d(F());
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public double y() throws r {
        byte[] bArr = new byte[8];
        this.g.d(bArr, 0, 8);
        return Double.longBitsToDouble(a(bArr));
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public String z() throws r {
        int E = E();
        f(E);
        if (E == 0) {
            return "";
        }
        try {
            if (this.g.h() >= E) {
                String str = new String(this.g.f(), this.g.g(), E, "UTF-8");
                this.g.a(E);
                return str;
            }
            return new String(e(E), "UTF-8");
        } catch (UnsupportedEncodingException unused) {
            throw new r("UTF-8 not supported!");
        }
    }

    @Override // com.umeng.commonsdk.proguard.ak
    public ByteBuffer A() throws r {
        int E = E();
        f(E);
        if (E == 0) {
            return ByteBuffer.wrap(new byte[0]);
        }
        byte[] bArr = new byte[E];
        this.g.d(bArr, 0, E);
        return ByteBuffer.wrap(bArr);
    }

    private byte[] e(int i2) throws r {
        if (i2 == 0) {
            return new byte[0];
        }
        byte[] bArr = new byte[i2];
        this.g.d(bArr, 0, i2);
        return bArr;
    }

    private void f(int i2) throws al {
        if (i2 < 0) {
            throw new al("Negative length: " + i2);
        }
        if (this.q == -1 || i2 <= this.q) {
            return;
        }
        throw new al("Length exceeded max allowed: " + i2);
    }

    private int E() throws r {
        int i2 = 0;
        if (this.g.h() >= 5) {
            byte[] f2 = this.g.f();
            int g = this.g.g();
            int i3 = 0;
            int i4 = 0;
            while (true) {
                byte b2 = f2[g + i2];
                i3 |= (b2 & byx.MAX_VALUE) << i4;
                if ((b2 & byx.MIN_VALUE) != 128) {
                    this.g.a(i2 + 1);
                    return i3;
                }
                i4 += 7;
                i2++;
            }
        } else {
            int i5 = 0;
            while (true) {
                byte u = u();
                i2 |= (u & byx.MAX_VALUE) << i5;
                if ((u & byx.MIN_VALUE) != 128) {
                    return i2;
                }
                i5 += 7;
            }
        }
    }

    private long F() throws r {
        int i2 = 0;
        long j2 = 0;
        if (this.g.h() >= 10) {
            byte[] f2 = this.g.f();
            int g = this.g.g();
            int i3 = 0;
            while (true) {
                j2 |= (r7 & byx.MAX_VALUE) << i3;
                if ((f2[g + i2] & byx.MIN_VALUE) != 128) {
                    break;
                }
                i3 += 7;
                i2++;
            }
            this.g.a(i2 + 1);
        } else {
            while (true) {
                j2 |= (r0 & byx.MAX_VALUE) << i2;
                if ((u() & byx.MIN_VALUE) != 128) {
                    break;
                }
                i2 += 7;
            }
        }
        return j2;
    }

    private long a(byte[] bArr) {
        return ((bArr[7] & 255) << 56) | ((bArr[6] & 255) << 48) | ((bArr[5] & 255) << 40) | ((bArr[4] & 255) << 32) | ((bArr[3] & 255) << 24) | ((bArr[2] & 255) << 16) | ((bArr[1] & 255) << 8) | (255 & bArr[0]);
    }

    private byte d(byte b2) throws al {
        byte b3 = (byte) (b2 & ar.m);
        switch (b3) {
            case 0:
                return (byte) 0;
            case 1:
            case 2:
                return (byte) 2;
            case 3:
                return (byte) 3;
            case 4:
                return (byte) 6;
            case 5:
                return (byte) 8;
            case 6:
                return (byte) 10;
            case 7:
                return (byte) 4;
            case 8:
                return (byte) 11;
            case 9:
                return ar.m;
            case 10:
                return ar.l;
            case 11:
                return ar.k;
            case 12:
                return (byte) 12;
            default:
                throw new al("don't know what type: " + ((int) b3));
        }
    }

    private byte e(byte b2) {
        return f[b2];
    }
}
