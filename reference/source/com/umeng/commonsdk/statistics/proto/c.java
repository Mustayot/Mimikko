package com.umeng.commonsdk.statistics.proto;

import com.umeng.commonsdk.proguard.aa;
import com.umeng.commonsdk.proguard.ac;
import com.umeng.commonsdk.proguard.ae;
import com.umeng.commonsdk.proguard.af;
import com.umeng.commonsdk.proguard.ag;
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
import com.umeng.commonsdk.proguard.l;
import com.umeng.commonsdk.proguard.r;
import com.umeng.commonsdk.proguard.s;
import com.umeng.commonsdk.proguard.x;
import com.umeng.commonsdk.proguard.y;
import com.umeng.commonsdk.proguard.z;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.BitSet;
import java.util.Collections;
import java.util.EnumMap;
import java.util.EnumSet;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* compiled from: IdTracking.java */
/* loaded from: classes2.dex */
public class c implements l<c, e>, Serializable, Cloneable {
    public static final Map<e, x> d;
    private static final long e = -5764118265293965743L;
    private static final ap f = new ap("IdTracking");
    private static final af g = new af("snapshots", ar.k, 1);
    private static final af h = new af("journals", ar.m, 2);
    private static final af i = new af("checksum", (byte) 11, 3);
    private static final Map<Class<? extends as>, at> j = new HashMap();
    public Map<String, com.umeng.commonsdk.statistics.proto.b> a;
    public List<com.umeng.commonsdk.statistics.proto.a> b;
    public String c;
    private e[] k;

    static {
        j.put(au.class, new b());
        j.put(av.class, new d());
        EnumMap enumMap = new EnumMap(e.class);
        enumMap.put((EnumMap) e.SNAPSHOTS, (e) new x("snapshots", (byte) 1, new aa(ar.k, new y((byte) 11), new ac((byte) 12, com.umeng.commonsdk.statistics.proto.b.class))));
        enumMap.put((EnumMap) e.JOURNALS, (e) new x("journals", (byte) 2, new z(ar.m, new ac((byte) 12, com.umeng.commonsdk.statistics.proto.a.class))));
        enumMap.put((EnumMap) e.CHECKSUM, (e) new x("checksum", (byte) 2, new y((byte) 11)));
        d = Collections.unmodifiableMap(enumMap);
        x.a(c.class, d);
    }

    /* compiled from: IdTracking.java */
    public enum e implements s {
        SNAPSHOTS(1, "snapshots"),
        JOURNALS(2, "journals"),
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
                    return SNAPSHOTS;
                case 2:
                    return JOURNALS;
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

    public c() {
        this.k = new e[]{e.JOURNALS, e.CHECKSUM};
    }

    public c(Map<String, com.umeng.commonsdk.statistics.proto.b> map) {
        this();
        this.a = map;
    }

    public c(c cVar) {
        this.k = new e[]{e.JOURNALS, e.CHECKSUM};
        if (cVar.e()) {
            HashMap hashMap = new HashMap();
            for (Map.Entry<String, com.umeng.commonsdk.statistics.proto.b> entry : cVar.a.entrySet()) {
                hashMap.put(entry.getKey(), new com.umeng.commonsdk.statistics.proto.b(entry.getValue()));
            }
            this.a = hashMap;
        }
        if (cVar.j()) {
            ArrayList arrayList = new ArrayList();
            Iterator<com.umeng.commonsdk.statistics.proto.a> it = cVar.b.iterator();
            while (it.hasNext()) {
                arrayList.add(new com.umeng.commonsdk.statistics.proto.a(it.next()));
            }
            this.b = arrayList;
        }
        if (cVar.m()) {
            this.c = cVar.c;
        }
    }

    @Override // com.umeng.commonsdk.proguard.l
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public c deepCopy() {
        return new c(this);
    }

    @Override // com.umeng.commonsdk.proguard.l
    public void clear() {
        this.a = null;
        this.b = null;
        this.c = null;
    }

    public int b() {
        if (this.a == null) {
            return 0;
        }
        return this.a.size();
    }

    public void a(String str, com.umeng.commonsdk.statistics.proto.b bVar) {
        if (this.a == null) {
            this.a = new HashMap();
        }
        this.a.put(str, bVar);
    }

    public Map<String, com.umeng.commonsdk.statistics.proto.b> c() {
        return this.a;
    }

    public c a(Map<String, com.umeng.commonsdk.statistics.proto.b> map) {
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
        if (this.b == null) {
            return 0;
        }
        return this.b.size();
    }

    public Iterator<com.umeng.commonsdk.statistics.proto.a> g() {
        if (this.b == null) {
            return null;
        }
        return this.b.iterator();
    }

    public void a(com.umeng.commonsdk.statistics.proto.a aVar) {
        if (this.b == null) {
            this.b = new ArrayList();
        }
        this.b.add(aVar);
    }

    public List<com.umeng.commonsdk.statistics.proto.a> h() {
        return this.b;
    }

    public c a(List<com.umeng.commonsdk.statistics.proto.a> list) {
        this.b = list;
        return this;
    }

    public void i() {
        this.b = null;
    }

    public boolean j() {
        return this.b != null;
    }

    public void b(boolean z) {
        if (z) {
            return;
        }
        this.b = null;
    }

    public String k() {
        return this.c;
    }

    public c a(String str) {
        this.c = str;
        return this;
    }

    public void l() {
        this.c = null;
    }

    public boolean m() {
        return this.c != null;
    }

    public void c(boolean z) {
        if (z) {
            return;
        }
        this.c = null;
    }

    @Override // com.umeng.commonsdk.proguard.l
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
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
        StringBuilder sb = new StringBuilder("IdTracking(");
        sb.append("snapshots:");
        if (this.a == null) {
            sb.append("null");
        } else {
            sb.append(this.a);
        }
        if (j()) {
            sb.append(", ");
            sb.append("journals:");
            if (this.b == null) {
                sb.append("null");
            } else {
                sb.append(this.b);
            }
        }
        if (m()) {
            sb.append(", ");
            sb.append("checksum:");
            if (this.c == null) {
                sb.append("null");
            } else {
                sb.append(this.c);
            }
        }
        sb.append(")");
        return sb.toString();
    }

    public void n() throws r {
        if (this.a != null) {
            return;
        }
        throw new al("Required field 'snapshots' was not present! Struct: " + toString());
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
            read(new ae(new aw(objectInputStream)));
        } catch (r e2) {
            throw new IOException(e2.getMessage());
        }
    }

    /* compiled from: IdTracking.java */
    private static class b implements at {
        private b() {
        }

        @Override // com.umeng.commonsdk.proguard.at
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public a b() {
            return new a();
        }
    }

    /* compiled from: IdTracking.java */
    private static class a extends au<c> {
        private a() {
        }

        @Override // com.umeng.commonsdk.proguard.as
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void b(ak akVar, c cVar) throws r {
            akVar.j();
            while (true) {
                af l = akVar.l();
                if (l.b != 0) {
                    int i = 0;
                    switch (l.c) {
                        case 1:
                            if (l.b == 13) {
                                ah n = akVar.n();
                                cVar.a = new HashMap(n.c * 2);
                                while (i < n.c) {
                                    String z = akVar.z();
                                    com.umeng.commonsdk.statistics.proto.b bVar = new com.umeng.commonsdk.statistics.proto.b();
                                    bVar.read(akVar);
                                    cVar.a.put(z, bVar);
                                    i++;
                                }
                                akVar.o();
                                cVar.a(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        case 2:
                            if (l.b == 15) {
                                ag p = akVar.p();
                                cVar.b = new ArrayList(p.b);
                                while (i < p.b) {
                                    com.umeng.commonsdk.statistics.proto.a aVar = new com.umeng.commonsdk.statistics.proto.a();
                                    aVar.read(akVar);
                                    cVar.b.add(aVar);
                                    i++;
                                }
                                akVar.q();
                                cVar.b(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        case 3:
                            if (l.b == 11) {
                                cVar.c = akVar.z();
                                cVar.c(true);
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
                    cVar.n();
                    return;
                }
            }
        }

        @Override // com.umeng.commonsdk.proguard.as
        /* renamed from: b, reason: merged with bridge method [inline-methods] */
        public void a(ak akVar, c cVar) throws r {
            cVar.n();
            akVar.a(c.f);
            if (cVar.a != null) {
                akVar.a(c.g);
                akVar.a(new ah((byte) 11, (byte) 12, cVar.a.size()));
                for (Map.Entry<String, com.umeng.commonsdk.statistics.proto.b> entry : cVar.a.entrySet()) {
                    akVar.a(entry.getKey());
                    entry.getValue().write(akVar);
                }
                akVar.e();
                akVar.c();
            }
            if (cVar.b != null && cVar.j()) {
                akVar.a(c.h);
                akVar.a(new ag((byte) 12, cVar.b.size()));
                Iterator<com.umeng.commonsdk.statistics.proto.a> it = cVar.b.iterator();
                while (it.hasNext()) {
                    it.next().write(akVar);
                }
                akVar.f();
                akVar.c();
            }
            if (cVar.c != null && cVar.m()) {
                akVar.a(c.i);
                akVar.a(cVar.c);
                akVar.c();
            }
            akVar.d();
            akVar.b();
        }
    }

    /* compiled from: IdTracking.java */
    private static class d implements at {
        private d() {
        }

        @Override // com.umeng.commonsdk.proguard.at
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public C0122c b() {
            return new C0122c();
        }
    }

    /* compiled from: IdTracking.java */
    /* renamed from: com.umeng.commonsdk.statistics.proto.c$c, reason: collision with other inner class name */
    private static class C0122c extends av<c> {
        private C0122c() {
        }

        @Override // com.umeng.commonsdk.proguard.as
        public void a(ak akVar, c cVar) throws r {
            aq aqVar = (aq) akVar;
            aqVar.a(cVar.a.size());
            for (Map.Entry<String, com.umeng.commonsdk.statistics.proto.b> entry : cVar.a.entrySet()) {
                aqVar.a(entry.getKey());
                entry.getValue().write(aqVar);
            }
            BitSet bitSet = new BitSet();
            if (cVar.j()) {
                bitSet.set(0);
            }
            if (cVar.m()) {
                bitSet.set(1);
            }
            aqVar.a(bitSet, 2);
            if (cVar.j()) {
                aqVar.a(cVar.b.size());
                Iterator<com.umeng.commonsdk.statistics.proto.a> it = cVar.b.iterator();
                while (it.hasNext()) {
                    it.next().write(aqVar);
                }
            }
            if (cVar.m()) {
                aqVar.a(cVar.c);
            }
        }

        @Override // com.umeng.commonsdk.proguard.as
        public void b(ak akVar, c cVar) throws r {
            aq aqVar = (aq) akVar;
            ah ahVar = new ah((byte) 11, (byte) 12, aqVar.w());
            cVar.a = new HashMap(ahVar.c * 2);
            for (int i = 0; i < ahVar.c; i++) {
                String z = aqVar.z();
                com.umeng.commonsdk.statistics.proto.b bVar = new com.umeng.commonsdk.statistics.proto.b();
                bVar.read(aqVar);
                cVar.a.put(z, bVar);
            }
            cVar.a(true);
            BitSet b = aqVar.b(2);
            if (b.get(0)) {
                ag agVar = new ag((byte) 12, aqVar.w());
                cVar.b = new ArrayList(agVar.b);
                for (int i2 = 0; i2 < agVar.b; i2++) {
                    com.umeng.commonsdk.statistics.proto.a aVar = new com.umeng.commonsdk.statistics.proto.a();
                    aVar.read(aqVar);
                    cVar.b.add(aVar);
                }
                cVar.b(true);
            }
            if (b.get(1)) {
                cVar.c = aqVar.z();
                cVar.c(true);
            }
        }
    }
}
