package com.umeng.commonsdk.statistics.proto;

import com.umeng.commonsdk.proguard.aa;
import com.umeng.commonsdk.proguard.ac;
import com.umeng.commonsdk.proguard.ae;
import com.umeng.commonsdk.proguard.af;
import com.umeng.commonsdk.proguard.ah;
import com.umeng.commonsdk.proguard.ak;
import com.umeng.commonsdk.proguard.al;
import com.umeng.commonsdk.proguard.an;
import com.umeng.commonsdk.proguard.ap;
import com.umeng.commonsdk.proguard.aq;
import com.umeng.commonsdk.proguard.ar;
import com.umeng.commonsdk.proguard.as;
import com.umeng.commonsdk.proguard.at;
import com.umeng.commonsdk.proguard.au;
import com.umeng.commonsdk.proguard.av;
import com.umeng.commonsdk.proguard.aw;
import com.umeng.commonsdk.proguard.i;
import com.umeng.commonsdk.proguard.l;
import com.umeng.commonsdk.proguard.r;
import com.umeng.commonsdk.proguard.s;
import com.umeng.commonsdk.proguard.x;
import com.umeng.commonsdk.proguard.y;
import com.umeng.socialize.sina.params.ShareRequestParam;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.Serializable;
import java.util.Collections;
import java.util.EnumMap;
import java.util.EnumSet;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* compiled from: Imprint.java */
/* loaded from: classes2.dex */
public class d implements l<d, e>, Serializable, Cloneable {
    public static final Map<e, x> d;
    private static final long e = 2846460275012375038L;
    private static final ap f = new ap("Imprint");
    private static final af g = new af("property", ar.k, 1);
    private static final af h = new af(ShareRequestParam.REQ_PARAM_VERSION, (byte) 8, 2);
    private static final af i = new af("checksum", (byte) 11, 3);
    private static final Map<Class<? extends as>, at> j = new HashMap();
    private static final int k = 0;
    public Map<String, com.umeng.commonsdk.statistics.proto.e> a;
    public int b;
    public String c;
    private byte l;

    static {
        j.put(au.class, new b());
        j.put(av.class, new C0123d());
        EnumMap enumMap = new EnumMap(e.class);
        enumMap.put((EnumMap) e.PROPERTY, (e) new x("property", (byte) 1, new aa(ar.k, new y((byte) 11), new ac((byte) 12, com.umeng.commonsdk.statistics.proto.e.class))));
        enumMap.put((EnumMap) e.VERSION, (e) new x(ShareRequestParam.REQ_PARAM_VERSION, (byte) 1, new y((byte) 8)));
        enumMap.put((EnumMap) e.CHECKSUM, (e) new x("checksum", (byte) 1, new y((byte) 11)));
        d = Collections.unmodifiableMap(enumMap);
        x.a(d.class, d);
    }

    /* compiled from: Imprint.java */
    public enum e implements s {
        PROPERTY(1, "property"),
        VERSION(2, ShareRequestParam.REQ_PARAM_VERSION),
        CHECKSUM(3, "checksum");

        private static final Map<String, e> d = new HashMap();
        private final short e;
        private final String f;

        static {
            Iterator it = EnumSet.allOf(e.class).iterator();
            while (it.hasNext()) {
                e eVar = (e) it.next();
                d.put(eVar.b(), eVar);
            }
        }

        public static e a(int i) {
            switch (i) {
                case 1:
                    return PROPERTY;
                case 2:
                    return VERSION;
                case 3:
                    return CHECKSUM;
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
            return d.get(str);
        }

        e(short s, String str) {
            this.e = s;
            this.f = str;
        }

        @Override // com.umeng.commonsdk.proguard.s
        public short a() {
            return this.e;
        }

        @Override // com.umeng.commonsdk.proguard.s
        public String b() {
            return this.f;
        }
    }

    public d() {
        this.l = (byte) 0;
    }

    public d(Map<String, com.umeng.commonsdk.statistics.proto.e> map, int i2, String str) {
        this();
        this.a = map;
        this.b = i2;
        b(true);
        this.c = str;
    }

    public d(d dVar) {
        this.l = (byte) 0;
        this.l = dVar.l;
        if (dVar.e()) {
            HashMap hashMap = new HashMap();
            for (Map.Entry<String, com.umeng.commonsdk.statistics.proto.e> entry : dVar.a.entrySet()) {
                hashMap.put(entry.getKey(), new com.umeng.commonsdk.statistics.proto.e(entry.getValue()));
            }
            this.a = hashMap;
        }
        this.b = dVar.b;
        if (dVar.k()) {
            this.c = dVar.c;
        }
    }

    @Override // com.umeng.commonsdk.proguard.l
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public d deepCopy() {
        return new d(this);
    }

    @Override // com.umeng.commonsdk.proguard.l
    public void clear() {
        this.a = null;
        b(false);
        this.b = 0;
        this.c = null;
    }

    public int b() {
        if (this.a == null) {
            return 0;
        }
        return this.a.size();
    }

    public void a(String str, com.umeng.commonsdk.statistics.proto.e eVar) {
        if (this.a == null) {
            this.a = new HashMap();
        }
        this.a.put(str, eVar);
    }

    public Map<String, com.umeng.commonsdk.statistics.proto.e> c() {
        return this.a;
    }

    public d a(Map<String, com.umeng.commonsdk.statistics.proto.e> map) {
        this.a = map;
        return this;
    }

    public void d() {
        this.a = null;
    }

    public boolean e() {
        return this.a != null;
    }

    public void a(boolean z) {
        if (z) {
            return;
        }
        this.a = null;
    }

    public int f() {
        return this.b;
    }

    public d a(int i2) {
        this.b = i2;
        b(true);
        return this;
    }

    public void g() {
        this.l = i.b(this.l, 0);
    }

    public boolean h() {
        return i.a(this.l, 0);
    }

    public void b(boolean z) {
        this.l = i.a(this.l, 0, z);
    }

    public String i() {
        return this.c;
    }

    public d a(String str) {
        this.c = str;
        return this;
    }

    public void j() {
        this.c = null;
    }

    public boolean k() {
        return this.c != null;
    }

    public void c(boolean z) {
        if (z) {
            return;
        }
        this.c = null;
    }

    @Override // com.umeng.commonsdk.proguard.l
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public e fieldForId(int i2) {
        return e.a(i2);
    }

    @Override // com.umeng.commonsdk.proguard.l
    public void read(ak akVar) throws r {
        j.get(akVar.D()).b().b(akVar, this);
    }

    @Override // com.umeng.commonsdk.proguard.l
    public void write(ak akVar) throws r {
        j.get(akVar.D()).b().a(akVar, this);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("Imprint(");
        sb.append("property:");
        if (this.a == null) {
            sb.append("null");
        } else {
            sb.append(this.a);
        }
        sb.append(", ");
        sb.append("version:");
        sb.append(this.b);
        sb.append(", ");
        sb.append("checksum:");
        if (this.c == null) {
            sb.append("null");
        } else {
            sb.append(this.c);
        }
        sb.append(")");
        return sb.toString();
    }

    public void l() throws r {
        if (this.a == null) {
            throw new al("Required field 'property' was not present! Struct: " + toString());
        }
        if (this.c != null) {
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
            this.l = (byte) 0;
            read(new ae(new aw(objectInputStream)));
        } catch (r e2) {
            throw new IOException(e2.getMessage());
        }
    }

    /* compiled from: Imprint.java */
    private static class b implements at {
        private b() {
        }

        @Override // com.umeng.commonsdk.proguard.at
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public a b() {
            return new a();
        }
    }

    /* compiled from: Imprint.java */
    private static class a extends au<d> {
        private a() {
        }

        @Override // com.umeng.commonsdk.proguard.as
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void b(ak akVar, d dVar) throws r {
            akVar.j();
            while (true) {
                af l = akVar.l();
                if (l.b != 0) {
                    switch (l.c) {
                        case 1:
                            if (l.b == 13) {
                                ah n = akVar.n();
                                dVar.a = new HashMap(n.c * 2);
                                for (int i = 0; i < n.c; i++) {
                                    String z = akVar.z();
                                    com.umeng.commonsdk.statistics.proto.e eVar = new com.umeng.commonsdk.statistics.proto.e();
                                    eVar.read(akVar);
                                    dVar.a.put(z, eVar);
                                }
                                akVar.o();
                                dVar.a(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        case 2:
                            if (l.b == 8) {
                                dVar.b = akVar.w();
                                dVar.b(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        case 3:
                            if (l.b == 11) {
                                dVar.c = akVar.z();
                                dVar.c(true);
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
                    if (!dVar.h()) {
                        throw new al("Required field 'version' was not found in serialized data! Struct: " + toString());
                    }
                    dVar.l();
                    return;
                }
            }
        }

        @Override // com.umeng.commonsdk.proguard.as
        /* renamed from: b, reason: merged with bridge method [inline-methods] */
        public void a(ak akVar, d dVar) throws r {
            dVar.l();
            akVar.a(d.f);
            if (dVar.a != null) {
                akVar.a(d.g);
                akVar.a(new ah((byte) 11, (byte) 12, dVar.a.size()));
                for (Map.Entry<String, com.umeng.commonsdk.statistics.proto.e> entry : dVar.a.entrySet()) {
                    akVar.a(entry.getKey());
                    entry.getValue().write(akVar);
                }
                akVar.e();
                akVar.c();
            }
            akVar.a(d.h);
            akVar.a(dVar.b);
            akVar.c();
            if (dVar.c != null) {
                akVar.a(d.i);
                akVar.a(dVar.c);
                akVar.c();
            }
            akVar.d();
            akVar.b();
        }
    }

    /* compiled from: Imprint.java */
    /* renamed from: com.umeng.commonsdk.statistics.proto.d$d, reason: collision with other inner class name */
    private static class C0123d implements at {
        private C0123d() {
        }

        @Override // com.umeng.commonsdk.proguard.at
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public c b() {
            return new c();
        }
    }

    /* compiled from: Imprint.java */
    private static class c extends av<d> {
        private c() {
        }

        @Override // com.umeng.commonsdk.proguard.as
        public void a(ak akVar, d dVar) throws r {
            aq aqVar = (aq) akVar;
            aqVar.a(dVar.a.size());
            for (Map.Entry<String, com.umeng.commonsdk.statistics.proto.e> entry : dVar.a.entrySet()) {
                aqVar.a(entry.getKey());
                entry.getValue().write(aqVar);
            }
            aqVar.a(dVar.b);
            aqVar.a(dVar.c);
        }

        @Override // com.umeng.commonsdk.proguard.as
        public void b(ak akVar, d dVar) throws r {
            aq aqVar = (aq) akVar;
            ah ahVar = new ah((byte) 11, (byte) 12, aqVar.w());
            dVar.a = new HashMap(ahVar.c * 2);
            for (int i = 0; i < ahVar.c; i++) {
                String z = aqVar.z();
                com.umeng.commonsdk.statistics.proto.e eVar = new com.umeng.commonsdk.statistics.proto.e();
                eVar.read(aqVar);
                dVar.a.put(z, eVar);
            }
            dVar.a(true);
            dVar.b = aqVar.w();
            dVar.b(true);
            dVar.c = aqVar.z();
            dVar.c(true);
        }
    }
}
