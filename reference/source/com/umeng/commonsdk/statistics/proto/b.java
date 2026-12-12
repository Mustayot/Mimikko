package com.umeng.commonsdk.statistics.proto;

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

/* compiled from: IdSnapshot.java */
/* loaded from: classes2.dex */
public class b implements l<b, e>, Serializable, Cloneable {
    public static final Map<e, x> d;
    private static final long e = -6496538196005191531L;
    private static final ap f = new ap("IdSnapshot");
    private static final af g = new af("identity", (byte) 11, 1);
    private static final af h = new af("ts", (byte) 10, 2);
    private static final af i = new af(ShareRequestParam.REQ_PARAM_VERSION, (byte) 8, 3);
    private static final Map<Class<? extends as>, at> j = new HashMap();
    private static final int k = 0;
    private static final int l = 1;
    public String a;
    public long b;
    public int c;
    private byte m;

    static {
        j.put(au.class, new C0121b());
        j.put(av.class, new d());
        EnumMap enumMap = new EnumMap(e.class);
        enumMap.put((EnumMap) e.IDENTITY, (e) new x("identity", (byte) 1, new y((byte) 11)));
        enumMap.put((EnumMap) e.TS, (e) new x("ts", (byte) 1, new y((byte) 10)));
        enumMap.put((EnumMap) e.VERSION, (e) new x(ShareRequestParam.REQ_PARAM_VERSION, (byte) 1, new y((byte) 8)));
        d = Collections.unmodifiableMap(enumMap);
        x.a(b.class, d);
    }

    /* compiled from: IdSnapshot.java */
    public enum e implements s {
        IDENTITY(1, "identity"),
        TS(2, "ts"),
        VERSION(3, ShareRequestParam.REQ_PARAM_VERSION);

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
                    return IDENTITY;
                case 2:
                    return TS;
                case 3:
                    return VERSION;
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

    public b() {
        this.m = (byte) 0;
    }

    public b(String str, long j2, int i2) {
        this();
        this.a = str;
        this.b = j2;
        b(true);
        this.c = i2;
        c(true);
    }

    public b(b bVar) {
        this.m = (byte) 0;
        this.m = bVar.m;
        if (bVar.d()) {
            this.a = bVar.a;
        }
        this.b = bVar.b;
        this.c = bVar.c;
    }

    @Override // com.umeng.commonsdk.proguard.l
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public b deepCopy() {
        return new b(this);
    }

    @Override // com.umeng.commonsdk.proguard.l
    public void clear() {
        this.a = null;
        b(false);
        this.b = 0L;
        c(false);
        this.c = 0;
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

    public void a(boolean z) {
        if (z) {
            return;
        }
        this.a = null;
    }

    public long e() {
        return this.b;
    }

    public b a(long j2) {
        this.b = j2;
        b(true);
        return this;
    }

    public void f() {
        this.m = i.b(this.m, 0);
    }

    public boolean g() {
        return i.a(this.m, 0);
    }

    public void b(boolean z) {
        this.m = i.a(this.m, 0, z);
    }

    public int h() {
        return this.c;
    }

    public b a(int i2) {
        this.c = i2;
        c(true);
        return this;
    }

    public void i() {
        this.m = i.b(this.m, 1);
    }

    public boolean j() {
        return i.a(this.m, 1);
    }

    public void c(boolean z) {
        this.m = i.a(this.m, 1, z);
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
        StringBuilder sb = new StringBuilder("IdSnapshot(");
        sb.append("identity:");
        if (this.a == null) {
            sb.append("null");
        } else {
            sb.append(this.a);
        }
        sb.append(", ");
        sb.append("ts:");
        sb.append(this.b);
        sb.append(", ");
        sb.append("version:");
        sb.append(this.c);
        sb.append(")");
        return sb.toString();
    }

    public void k() throws r {
        if (this.a != null) {
            return;
        }
        throw new al("Required field 'identity' was not present! Struct: " + toString());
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
            this.m = (byte) 0;
            read(new ae(new aw(objectInputStream)));
        } catch (r e2) {
            throw new IOException(e2.getMessage());
        }
    }

    /* compiled from: IdSnapshot.java */
    /* renamed from: com.umeng.commonsdk.statistics.proto.b$b, reason: collision with other inner class name */
    private static class C0121b implements at {
        private C0121b() {
        }

        @Override // com.umeng.commonsdk.proguard.at
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public a b() {
            return new a();
        }
    }

    /* compiled from: IdSnapshot.java */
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
                            if (l.b == 10) {
                                bVar.b = akVar.x();
                                bVar.b(true);
                                break;
                            } else {
                                an.a(akVar, l.b);
                                break;
                            }
                        case 3:
                            if (l.b == 8) {
                                bVar.c = akVar.w();
                                bVar.c(true);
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
                    if (!bVar.g()) {
                        throw new al("Required field 'ts' was not found in serialized data! Struct: " + toString());
                    }
                    if (!bVar.j()) {
                        throw new al("Required field 'version' was not found in serialized data! Struct: " + toString());
                    }
                    bVar.k();
                    return;
                }
            }
        }

        @Override // com.umeng.commonsdk.proguard.as
        /* renamed from: b, reason: merged with bridge method [inline-methods] */
        public void a(ak akVar, b bVar) throws r {
            bVar.k();
            akVar.a(b.f);
            if (bVar.a != null) {
                akVar.a(b.g);
                akVar.a(bVar.a);
                akVar.c();
            }
            akVar.a(b.h);
            akVar.a(bVar.b);
            akVar.c();
            akVar.a(b.i);
            akVar.a(bVar.c);
            akVar.c();
            akVar.d();
            akVar.b();
        }
    }

    /* compiled from: IdSnapshot.java */
    private static class d implements at {
        private d() {
        }

        @Override // com.umeng.commonsdk.proguard.at
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public c b() {
            return new c();
        }
    }

    /* compiled from: IdSnapshot.java */
    private static class c extends av<b> {
        private c() {
        }

        @Override // com.umeng.commonsdk.proguard.as
        public void a(ak akVar, b bVar) throws r {
            aq aqVar = (aq) akVar;
            aqVar.a(bVar.a);
            aqVar.a(bVar.b);
            aqVar.a(bVar.c);
        }

        @Override // com.umeng.commonsdk.proguard.as
        public void b(ak akVar, b bVar) throws r {
            aq aqVar = (aq) akVar;
            bVar.a = aqVar.z();
            bVar.a(true);
            bVar.b = aqVar.x();
            bVar.b(true);
            bVar.c = aqVar.w();
            bVar.c(true);
        }
    }
}
