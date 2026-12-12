package com.umeng.commonsdk.stateless;

import com.umeng.commonsdk.proguard.ae;
import com.umeng.commonsdk.proguard.af;
import com.umeng.commonsdk.proguard.ak;
import com.umeng.commonsdk.proguard.al;
import com.umeng.commonsdk.proguard.an;
import com.umeng.commonsdk.proguard.ap;
import com.umeng.commonsdk.proguard.aq;
import com.umeng.commonsdk.proguard.as;
import com.umeng.commonsdk.proguard.at;
import com.umeng.commonsdk.proguard.au;
import com.umeng.commonsdk.proguard.av;
import com.umeng.commonsdk.proguard.aw;
import com.umeng.commonsdk.proguard.i;
import com.umeng.commonsdk.proguard.l;
import com.umeng.commonsdk.proguard.m;
import com.umeng.commonsdk.proguard.r;
import com.umeng.commonsdk.proguard.s;
import com.umeng.commonsdk.proguard.x;
import com.umeng.commonsdk.proguard.y;
import com.umeng.socialize.sina.params.ShareRequestParam;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.Serializable;
import java.nio.ByteBuffer;
import java.util.BitSet;
import java.util.Collections;
import java.util.EnumMap;
import java.util.EnumSet;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* compiled from: UMSLEnvelope.java */
/* loaded from: classes2.dex */
public class b implements l<b, e>, Serializable, Cloneable {
    private static final int A = 2;
    private static final int B = 3;
    public static final Map<e, x> k;
    private static final long l = 420342210744516016L;
    private static final ap m = new ap("UMSLEnvelope");
    private static final af n = new af(ShareRequestParam.REQ_PARAM_VERSION, (byte) 11, 1);
    private static final af o = new af("address", (byte) 11, 2);
    private static final af p = new af("signature", (byte) 11, 3);
    private static final af q = new af("serial_num", (byte) 8, 4);
    private static final af r = new af("ts_secs", (byte) 8, 5);
    private static final af s = new af("length", (byte) 8, 6);
    private static final af t = new af("entity", (byte) 11, 7);
    private static final af u = new af("guid", (byte) 11, 8);
    private static final af v = new af("checksum", (byte) 11, 9);
    private static final af w = new af("codex", (byte) 8, 10);
    private static final Map<Class<? extends as>, at> x = new HashMap();
    private static final int y = 0;
    private static final int z = 1;
    private byte C;
    private e[] D;
    public String a;
    public String b;
    public String c;
    public int d;
    public int e;
    public int f;
    public ByteBuffer g;
    public String h;
    public String i;
    public int j;

    static {
        x.put(au.class, new C0117b());
        x.put(av.class, new d());
        EnumMap enumMap = new EnumMap(e.class);
        enumMap.put((EnumMap) e.VERSION, (e) new x(ShareRequestParam.REQ_PARAM_VERSION, (byte) 1, new y((byte) 11)));
        enumMap.put((EnumMap) e.ADDRESS, (e) new x("address", (byte) 1, new y((byte) 11)));
        enumMap.put((EnumMap) e.SIGNATURE, (e) new x("signature", (byte) 1, new y((byte) 11)));
        enumMap.put((EnumMap) e.SERIAL_NUM, (e) new x("serial_num", (byte) 1, new y((byte) 8)));
        enumMap.put((EnumMap) e.TS_SECS, (e) new x("ts_secs", (byte) 1, new y((byte) 8)));
        enumMap.put((EnumMap) e.LENGTH, (e) new x("length", (byte) 1, new y((byte) 8)));
        enumMap.put((EnumMap) e.ENTITY, (e) new x("entity", (byte) 1, new y((byte) 11, true)));
        enumMap.put((EnumMap) e.GUID, (e) new x("guid", (byte) 1, new y((byte) 11)));
        enumMap.put((EnumMap) e.CHECKSUM, (e) new x("checksum", (byte) 1, new y((byte) 11)));
        enumMap.put((EnumMap) e.CODEX, (e) new x("codex", (byte) 2, new y((byte) 8)));
        k = Collections.unmodifiableMap(enumMap);
        x.a(b.class, k);
    }

    /* compiled from: UMSLEnvelope.java */
    public enum e implements s {
        VERSION(1, ShareRequestParam.REQ_PARAM_VERSION),
        ADDRESS(2, "address"),
        SIGNATURE(3, "signature"),
        SERIAL_NUM(4, "serial_num"),
        TS_SECS(5, "ts_secs"),
        LENGTH(6, "length"),
        ENTITY(7, "entity"),
        GUID(8, "guid"),
        CHECKSUM(9, "checksum"),
        CODEX(10, "codex");

        private static final Map<String, e> k = new HashMap();
        private final short l;
        private final String m;

        static {
            Iterator it = EnumSet.allOf(e.class).iterator();
            while (it.hasNext()) {
                e eVar = (e) it.next();
                k.put(eVar.b(), eVar);
            }
        }

        public static e a(int i) {
            switch (i) {
                case 1:
                    return VERSION;
                case 2:
                    return ADDRESS;
                case 3:
                    return SIGNATURE;
                case 4:
                    return SERIAL_NUM;
                case 5:
                    return TS_SECS;
                case 6:
                    return LENGTH;
                case 7:
                    return ENTITY;
                case 8:
                    return GUID;
                case 9:
                    return CHECKSUM;
                case 10:
                    return CODEX;
                default:
                    return null;
            }
        }

        public static e b(int i) {
            e a = a(i);
            if (a != null) {
                return a;
            }
            throw new IllegalArgumentException("Field " + i + " doesn't exist!");
        }

        public static e a(String str) {
            return k.get(str);
        }

        e(short s, String str) {
            this.l = s;
            this.m = str;
        }

        @Override // com.umeng.commonsdk.proguard.s
        public short a() {
            return this.l;
        }

        @Override // com.umeng.commonsdk.proguard.s
        public String b() {
            return this.m;
        }
    }

    public b() {
        this.C = (byte) 0;
        this.D = new e[]{e.CODEX};
    }

    public b(String str, String str2, String str3, int i, int i2, int i3, ByteBuffer byteBuffer, String str4, String str5) {
        this();
        this.a = str;
        this.b = str2;
        this.c = str3;
        this.d = i;
        d(true);
        this.e = i2;
        e(true);
        this.f = i3;
        f(true);
        this.g = byteBuffer;
        this.h = str4;
        this.i = str5;
    }

    public b(b bVar) {
        this.C = (byte) 0;
        this.D = new e[]{e.CODEX};
        this.C = bVar.C;
        if (bVar.d()) {
            this.a = bVar.a;
        }
        if (bVar.g()) {
            this.b = bVar.b;
        }
        if (bVar.j()) {
            this.c = bVar.c;
        }
        this.d = bVar.d;
        this.e = bVar.e;
        this.f = bVar.f;
        if (bVar.w()) {
            this.g = m.d(bVar.g);
        }
        if (bVar.z()) {
            this.h = bVar.h;
        }
        if (bVar.C()) {
            this.i = bVar.i;
        }
        this.j = bVar.j;
    }

    @Override // com.umeng.commonsdk.proguard.l
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public b deepCopy() {
        return new b(this);
    }

    @Override // com.umeng.commonsdk.proguard.l
    public void clear() {
        this.a = null;
        this.b = null;
        this.c = null;
        d(false);
        this.d = 0;
        e(false);
        this.e = 0;
        f(false);
        this.f = 0;
        this.g = null;
        this.h = null;
        this.i = null;
        j(false);
        this.j = 0;
    }

    public String b() {
        return this.a;
    }

    public b a(String str) {
        this.a = str;
        return this;
    }

    public void c() {
        this.a = null;
    }

    public boolean d() {
        return this.a != null;
    }

    public void a(boolean z2) {
        if (z2) {
            return;
        }
        this.a = null;
    }

    public String e() {
        return this.b;
    }

    public b b(String str) {
        this.b = str;
        return this;
    }

    public void f() {
        this.b = null;
    }

    public boolean g() {
        return this.b != null;
    }

    public void b(boolean z2) {
        if (z2) {
            return;
        }
        this.b = null;
    }

    public String h() {
        return this.c;
    }

    public b c(String str) {
        this.c = str;
        return this;
    }

    public void i() {
        this.c = null;
    }

    public boolean j() {
        return this.c != null;
    }

    public void c(boolean z2) {
        if (z2) {
            return;
        }
        this.c = null;
    }

    public int k() {
        return this.d;
    }

    public b a(int i) {
        this.d = i;
        d(true);
        return this;
    }

    public void l() {
        this.C = i.b(this.C, 0);
    }

    public boolean m() {
        return i.a(this.C, 0);
    }

    public void d(boolean z2) {
        this.C = i.a(this.C, 0, z2);
    }

    public int n() {
        return this.e;
    }

    public b b(int i) {
        this.e = i;
        e(true);
        return this;
    }

    public void o() {
        this.C = i.b(this.C, 1);
    }

    public boolean p() {
        return i.a(this.C, 1);
    }

    public void e(boolean z2) {
        this.C = i.a(this.C, 1, z2);
    }

    public int q() {
        return this.f;
    }

    public b c(int i) {
        this.f = i;
        f(true);
        return this;
    }

    public void r() {
        this.C = i.b(this.C, 2);
    }

    public boolean s() {
        return i.a(this.C, 2);
    }

    public void f(boolean z2) {
        this.C = i.a(this.C, 2, z2);
    }

    public byte[] t() {
        a(m.c(this.g));
        if (this.g == null) {
            return null;
        }
        return this.g.array();
    }

    public ByteBuffer u() {
        return this.g;
    }

    public b a(byte[] bArr) {
        a(bArr == null ? (ByteBuffer) null : ByteBuffer.wrap(bArr));
        return this;
    }

    public b a(ByteBuffer byteBuffer) {
        this.g = byteBuffer;
        return this;
    }

    public void v() {
        this.g = null;
    }

    public boolean w() {
        return this.g != null;
    }

    public void g(boolean z2) {
        if (z2) {
            return;
        }
        this.g = null;
    }

    public String x() {
        return this.h;
    }

    public b d(String str) {
        this.h = str;
        return this;
    }

    public void y() {
        this.h = null;
    }

    public boolean z() {
        return this.h != null;
    }

    public void h(boolean z2) {
        if (z2) {
            return;
        }
        this.h = null;
    }

    public String A() {
        return this.i;
    }

    public b e(String str) {
        this.i = str;
        return this;
    }

    public void B() {
        this.i = null;
    }

    public boolean C() {
        return this.i != null;
    }

    public void i(boolean z2) {
        if (z2) {
            return;
        }
        this.i = null;
    }

    public int D() {
        return this.j;
    }

    public b d(int i) {
        this.j = i;
        j(true);
        return this;
    }

    public void E() {
        this.C = i.b(this.C, 3);
    }

    public boolean F() {
        return i.a(this.C, 3);
    }

    public void j(boolean z2) {
        this.C = i.a(this.C, 3, z2);
    }

    @Override // com.umeng.commonsdk.proguard.l
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public e fieldForId(int i) {
        return e.a(i);
    }

    @Override // com.umeng.commonsdk.proguard.l
    public void read(ak akVar) throws r {
        x.get(akVar.D()).b().b(akVar, this);
    }

    @Override // com.umeng.commonsdk.proguard.l
    public void write(ak akVar) throws r {
        x.get(akVar.D()).b().a(akVar, this);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("UMSLEnvelope(");
        sb.append("version:");
        if (this.a == null) {
            sb.append("null");
        } else {
            sb.append(this.a);
        }
        sb.append(", ");
        sb.append("address:");
        if (this.b == null) {
            sb.append("null");
        } else {
            sb.append(this.b);
        }
        sb.append(", ");
        sb.append("signature:");
        if (this.c == null) {
            sb.append("null");
        } else {
            sb.append(this.c);
        }
        sb.append(", ");
        sb.append("serial_num:");
        sb.append(this.d);
        sb.append(", ");
        sb.append("ts_secs:");
        sb.append(this.e);
        sb.append(", ");
        sb.append("length:");
        sb.append(this.f);
        sb.append(", ");
        sb.append("entity:");
        if (this.g == null) {
            sb.append("null");
        } else {
            m.a(this.g, sb);
        }
        sb.append(", ");
        sb.append("guid:");
        if (this.h == null) {
            sb.append("null");
        } else {
            sb.append(this.h);
        }
        sb.append(", ");
        sb.append("checksum:");
        if (this.i == null) {
            sb.append("null");
        } else {
            sb.append(this.i);
        }
        if (F()) {
            sb.append(", ");
            sb.append("codex:");
            sb.append(this.j);
        }
        sb.append(")");
        return sb.toString();
    }

    public void G() throws r {
        if (this.a == null) {
            throw new al("Required field 'version' was not present! Struct: " + toString());
        }
        if (this.b == null) {
            throw new al("Required field 'address' was not present! Struct: " + toString());
        }
        if (this.c == null) {
            throw new al("Required field 'signature' was not present! Struct: " + toString());
        }
        if (this.g == null) {
            throw new al("Required field 'entity' was not present! Struct: " + toString());
        }
        if (this.h == null) {
            throw new al("Required field 'guid' was not present! Struct: " + toString());
        }
        if (this.i != null) {
            return;
        }
        throw new al("Required field 'checksum' was not present! Struct: " + toString());
    }

    private void a(ObjectOutputStream objectOutputStream) throws IOException {
        try {
            write(new ae(new aw(objectOutputStream)));
        } catch (r e2) {
            throw new IOException(e2.getMessage());
        }
    }

    private void a(ObjectInputStream objectInputStream) throws IOException, ClassNotFoundException {
        try {
            this.C = (byte) 0;
            read(new ae(new aw(objectInputStream)));
        } catch (r e2) {
            throw new IOException(e2.getMessage());
        }
    }

    /* compiled from: UMSLEnvelope.java */
    /* renamed from: com.umeng.commonsdk.stateless.b$b, reason: collision with other inner class name */
    private static class C0117b implements at {
        private C0117b() {
        }

        @Override // com.umeng.commonsdk.proguard.at
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public a b() {
            return new a();
        }
    }

    /* compiled from: UMSLEnvelope.java */
    private static class a extends au<b> {
        private a() {
        }

        @Override // com.umeng.commonsdk.proguard.as
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void b(ak akVar, b bVar) throws r {
            akVar.j();
            while (true) {
                af l = akVar.l();
                if (l.b != 0) {
                    switch (l.c) {
                        case 1:
                            if (l.b == 11) {
                                bVar.a = akVar.z();
                                bVar.a(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        case 2:
                            if (l.b == 11) {
                                bVar.b = akVar.z();
                                bVar.b(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        case 3:
                            if (l.b == 11) {
                                bVar.c = akVar.z();
                                bVar.c(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        case 4:
                            if (l.b == 8) {
                                bVar.d = akVar.w();
                                bVar.d(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        case 5:
                            if (l.b == 8) {
                                bVar.e = akVar.w();
                                bVar.e(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        case 6:
                            if (l.b == 8) {
                                bVar.f = akVar.w();
                                bVar.f(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        case 7:
                            if (l.b == 11) {
                                bVar.g = akVar.A();
                                bVar.g(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        case 8:
                            if (l.b == 11) {
                                bVar.h = akVar.z();
                                bVar.h(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        case 9:
                            if (l.b == 11) {
                                bVar.i = akVar.z();
                                bVar.i(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        case 10:
                            if (l.b == 8) {
                                bVar.j = akVar.w();
                                bVar.j(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        default:
                            an.a(akVar, l.b);
                            break;
                    }
                    akVar.m();
                } else {
                    akVar.k();
                    if (!bVar.m()) {
                        throw new al("Required field 'serial_num' was not found in serialized data! Struct: " + toString());
                    }
                    if (!bVar.p()) {
                        throw new al("Required field 'ts_secs' was not found in serialized data! Struct: " + toString());
                    }
                    if (!bVar.s()) {
                        throw new al("Required field 'length' was not found in serialized data! Struct: " + toString());
                    }
                    bVar.G();
                    return;
                }
            }
        }

        @Override // com.umeng.commonsdk.proguard.as
        /* renamed from: b, reason: merged with bridge method [inline-methods] */
        public void a(ak akVar, b bVar) throws r {
            bVar.G();
            akVar.a(b.m);
            if (bVar.a != null) {
                akVar.a(b.n);
                akVar.a(bVar.a);
                akVar.c();
            }
            if (bVar.b != null) {
                akVar.a(b.o);
                akVar.a(bVar.b);
                akVar.c();
            }
            if (bVar.c != null) {
                akVar.a(b.p);
                akVar.a(bVar.c);
                akVar.c();
            }
            akVar.a(b.q);
            akVar.a(bVar.d);
            akVar.c();
            akVar.a(b.r);
            akVar.a(bVar.e);
            akVar.c();
            akVar.a(b.s);
            akVar.a(bVar.f);
            akVar.c();
            if (bVar.g != null) {
                akVar.a(b.t);
                akVar.a(bVar.g);
                akVar.c();
            }
            if (bVar.h != null) {
                akVar.a(b.u);
                akVar.a(bVar.h);
                akVar.c();
            }
            if (bVar.i != null) {
                akVar.a(b.v);
                akVar.a(bVar.i);
                akVar.c();
            }
            if (bVar.F()) {
                akVar.a(b.w);
                akVar.a(bVar.j);
                akVar.c();
            }
            akVar.d();
            akVar.b();
        }
    }

    /* compiled from: UMSLEnvelope.java */
    private static class d implements at {
        private d() {
        }

        @Override // com.umeng.commonsdk.proguard.at
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public c b() {
            return new c();
        }
    }

    /* compiled from: UMSLEnvelope.java */
    private static class c extends av<b> {
        private c() {
        }

        @Override // com.umeng.commonsdk.proguard.as
        public void a(ak akVar, b bVar) throws r {
            aq aqVar = (aq) akVar;
            aqVar.a(bVar.a);
            aqVar.a(bVar.b);
            aqVar.a(bVar.c);
            aqVar.a(bVar.d);
            aqVar.a(bVar.e);
            aqVar.a(bVar.f);
            aqVar.a(bVar.g);
            aqVar.a(bVar.h);
            aqVar.a(bVar.i);
            BitSet bitSet = new BitSet();
            if (bVar.F()) {
                bitSet.set(0);
            }
            aqVar.a(bitSet, 1);
            if (bVar.F()) {
                aqVar.a(bVar.j);
            }
        }

        @Override // com.umeng.commonsdk.proguard.as
        public void b(ak akVar, b bVar) throws r {
            aq aqVar = (aq) akVar;
            bVar.a = aqVar.z();
            bVar.a(true);
            bVar.b = aqVar.z();
            bVar.b(true);
            bVar.c = aqVar.z();
            bVar.c(true);
            bVar.d = aqVar.w();
            bVar.d(true);
            bVar.e = aqVar.w();
            bVar.e(true);
            bVar.f = aqVar.w();
            bVar.f(true);
            bVar.g = aqVar.A();
            bVar.g(true);
            bVar.h = aqVar.z();
            bVar.h(true);
            bVar.i = aqVar.z();
            bVar.i(true);
            if (aqVar.b(1).get(0)) {
                bVar.j = aqVar.w();
                bVar.j(true);
            }
        }
    }
}
