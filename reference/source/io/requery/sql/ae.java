package io.requery.sql;

import def.bpx;
import def.bpz;
import def.bqa;
import def.bqb;
import def.bqc;
import def.bqd;
import def.bqe;
import def.bqf;
import def.bqg;
import def.bqh;
import def.bqo;
import def.bss;
import def.bst;
import def.bsu;
import def.bsv;
import def.bsw;
import def.bsx;
import def.bsy;
import def.bsz;
import def.bta;
import def.btb;
import def.btd;
import def.bte;
import def.btf;
import def.btg;
import def.bth;
import def.bti;
import def.btj;
import def.btk;
import def.btl;
import def.btm;
import def.btn;
import def.bto;
import def.btp;
import def.btq;
import io.requery.query.ExpressionType;
import io.requery.util.LanguageVersion;
import java.math.BigDecimal;
import java.sql.Blob;
import java.sql.Clob;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Time;
import java.sql.Timestamp;
import java.util.Date;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Map;

/* compiled from: GenericMapping.java */
/* loaded from: classes2.dex */
public class ae implements ak {
    private final io.requery.util.b<z> dJj;
    private final io.requery.util.b<io.requery.d<?, ?>> dJk;
    private final Map<io.requery.meta.a, z> dJl;
    private final io.requery.util.b<bqo.b> dJm;
    private final io.requery.util.b<z> dEn = new io.requery.util.b<>();
    private bth dJn = new bta(Integer.TYPE);
    private bti dJo = new bss(Long.TYPE);
    private btj dJp = new btl(Short.TYPE);
    private btd dJr = new bsv(Boolean.TYPE);
    private btg dJs = new bsz(Float.TYPE);
    private btf dJt = new btk(Double.TYPE);
    private bte dJq = new bto(Byte.TYPE);

    public ae(aq aqVar) {
        this.dEn.put(Boolean.TYPE, new bsv(Boolean.TYPE));
        this.dEn.put(Boolean.class, new bsv(Boolean.class));
        this.dEn.put(Integer.TYPE, new bta(Integer.TYPE));
        this.dEn.put(Integer.class, new bta(Integer.class));
        this.dEn.put(Short.TYPE, new btl(Short.TYPE));
        this.dEn.put(Short.class, new btl(Short.class));
        this.dEn.put(Byte.TYPE, new bto(Byte.TYPE));
        this.dEn.put(Byte.class, new bto(Byte.class));
        this.dEn.put(Long.TYPE, new bss(Long.TYPE));
        this.dEn.put(Long.class, new bss(Long.class));
        this.dEn.put(Float.TYPE, new bsz(Float.TYPE));
        this.dEn.put(Float.class, new bsz(Float.class));
        this.dEn.put(Double.TYPE, new btk(Double.TYPE));
        this.dEn.put(Double.class, new btk(Double.class));
        this.dEn.put(BigDecimal.class, new bsy());
        this.dEn.put(byte[].class, new btp());
        this.dEn.put(Date.class, new btb());
        this.dEn.put(java.sql.Date.class, new bsx());
        this.dEn.put(Time.class, new btn());
        this.dEn.put(Timestamp.class, new btm());
        this.dEn.put(String.class, new btq());
        this.dEn.put(Blob.class, new bsu());
        this.dEn.put(Clob.class, new bsw());
        this.dJj = new io.requery.util.b<>();
        this.dJj.put(byte[].class, new bst());
        this.dJm = new io.requery.util.b<>();
        this.dJk = new io.requery.util.b<>();
        this.dJl = new IdentityHashMap();
        HashSet<io.requery.d<?, ?>> hashSet = new HashSet();
        hashSet.add(new bpz(Enum.class));
        hashSet.add(new bqg());
        hashSet.add(new bqe());
        hashSet.add(new bqf());
        hashSet.add(new bpx());
        if (LanguageVersion.current().atLeast(LanguageVersion.JAVA_1_8)) {
            hashSet.add(new bqa());
            hashSet.add(new bqc());
            hashSet.add(new bqb());
            hashSet.add(new bqh());
            hashSet.add(new bqd());
        }
        aqVar.b(this);
        for (io.requery.d<?, ?> dVar : hashSet) {
            Class<?> mappedType = dVar.getMappedType();
            if (!this.dEn.containsKey(mappedType)) {
                this.dJk.put(mappedType, dVar);
            }
        }
    }

    @Override // io.requery.sql.ak
    public ak a(bqo.b bVar, Class<? extends bqo> cls) {
        this.dJm.put(cls, bVar);
        return this;
    }

    @Override // io.requery.sql.ak
    public <T> ak a(int i, z<T> zVar) {
        io.requery.util.i.cO(zVar);
        a(this.dEn, i, zVar);
        a(this.dJj, i, zVar);
        return this;
    }

    private void a(io.requery.util.b<z> bVar, int i, z zVar) {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (Map.Entry<Class<?>, z> entry : bVar.entrySet()) {
            if (entry.getValue().aJz() == i) {
                linkedHashSet.add(entry.getKey());
            }
        }
        Iterator it = linkedHashSet.iterator();
        while (it.hasNext()) {
            bVar.put((Class) it.next(), zVar);
        }
        if (i == this.dJn.aJz() && (zVar instanceof bth)) {
            this.dJn = (bth) zVar;
            return;
        }
        if (i == this.dJo.aJz() && (zVar instanceof bti)) {
            this.dJo = (bti) zVar;
            return;
        }
        if (i == this.dJp.aJz() && (zVar instanceof btj)) {
            this.dJp = (btj) zVar;
            return;
        }
        if (i == this.dJr.aJz() && (zVar instanceof btd)) {
            this.dJr = (btd) zVar;
            return;
        }
        if (i == this.dJs.aJz() && (zVar instanceof btg)) {
            this.dJs = (btg) zVar;
            return;
        }
        if (i == this.dJt.aJz() && (zVar instanceof btf)) {
            this.dJt = (btf) zVar;
        } else if (i == this.dJq.aJz() && (zVar instanceof bte)) {
            this.dJq = (bte) zVar;
        }
    }

    @Override // io.requery.sql.ak
    public <T> ak a(Class<? super T> cls, z<T> zVar) {
        if (cls == null) {
            throw new IllegalArgumentException();
        }
        if (zVar == null) {
            throw new IllegalArgumentException();
        }
        this.dEn.put(cls, zVar);
        return this;
    }

    io.requery.d<?, ?> aB(Class<?> cls) {
        io.requery.d<?, ?> dVar = this.dJk.get(cls);
        return (dVar == null && cls.isEnum()) ? this.dJk.get(Enum.class) : dVar;
    }

    @Override // io.requery.sql.ak
    public z q(io.requery.meta.a<?, ?> aVar) {
        z zVar = this.dJl.get(aVar);
        if (zVar != null) {
            return zVar;
        }
        Class<?> aGr = aVar.aGr();
        if (aVar.aGO() && aVar.aGL() != null) {
            aGr = aVar.aGL().get().aGr();
        }
        if (aVar.aGv() != null) {
            aGr = aVar.aGv().getPersistedType();
        }
        z aC = aC(aGr);
        this.dJl.put(aVar, aC);
        return aC;
    }

    @Override // io.requery.sql.ak
    public bqo.b a(bqo<?> bqoVar) {
        bqo.b bVar = this.dJm.get(bqoVar.getClass());
        return bVar != null ? bVar : bqoVar.aJf();
    }

    @Override // io.requery.sql.ak
    public Class<?> qN(int i) {
        for (Map.Entry<Class<?>, z> entry : this.dEn.entrySet()) {
            if (entry.getValue().aJz() == i) {
                return entry.getKey();
            }
        }
        return String.class;
    }

    private z aC(Class<?> cls) {
        io.requery.d<?, ?> aB = aB(cls);
        if (aB != null) {
            r1 = aB.getPersistedSize() != null ? this.dJj.get(aB.getPersistedType()) : null;
            cls = aB.getPersistedType();
        }
        if (r1 == null) {
            r1 = this.dEn.get(cls);
        }
        return r1 == null ? new btq() : r1;
    }

    @Override // io.requery.sql.ak
    public <A> A a(io.requery.query.l<A> lVar, ResultSet resultSet, int i) throws SQLException {
        Class<A> aGr;
        z aC;
        io.requery.d<?, ?> dVar;
        if (lVar.aGY() == ExpressionType.ATTRIBUTE) {
            io.requery.meta.a aVar = (io.requery.meta.a) lVar;
            dVar = aVar.aGv();
            aGr = aVar.aGr();
            aC = q(aVar);
        } else if (lVar.aGY() == ExpressionType.ALIAS) {
            io.requery.meta.a aVar2 = (io.requery.meta.a) lVar.aHa();
            dVar = aVar2.aGv();
            aGr = aVar2.aGr();
            aC = q(aVar2);
        } else {
            aGr = lVar.aGr();
            aC = aC(aGr);
            dVar = null;
        }
        boolean isPrimitive = aGr.isPrimitive();
        if (dVar == null && !isPrimitive) {
            dVar = aB(aGr);
        }
        Object a = aC.a(resultSet, i);
        if (isPrimitive && resultSet.wasNull()) {
            a = (A) null;
        }
        if (dVar != null) {
            a = (A) a((io.requery.d<A, Object>) dVar, (Class) aGr, a);
        }
        return isPrimitive ? (A) a : aGr.cast(a);
    }

    @Override // io.requery.sql.ak
    public boolean c(ResultSet resultSet, int i) throws SQLException {
        return this.dJr.c(resultSet, i);
    }

    @Override // io.requery.sql.ak
    public byte d(ResultSet resultSet, int i) throws SQLException {
        return this.dJq.d(resultSet, i);
    }

    @Override // io.requery.sql.ak
    public short e(ResultSet resultSet, int i) throws SQLException {
        return this.dJp.e(resultSet, i);
    }

    @Override // io.requery.sql.ak
    public int f(ResultSet resultSet, int i) throws SQLException {
        return this.dJn.f(resultSet, i);
    }

    @Override // io.requery.sql.ak
    public long g(ResultSet resultSet, int i) throws SQLException {
        return this.dJo.g(resultSet, i);
    }

    @Override // io.requery.sql.ak
    public float h(ResultSet resultSet, int i) throws SQLException {
        return this.dJs.h(resultSet, i);
    }

    @Override // io.requery.sql.ak
    public double i(ResultSet resultSet, int i) throws SQLException {
        return this.dJt.i(resultSet, i);
    }

    @Override // io.requery.sql.ak
    public <A> void a(io.requery.query.l<A> lVar, PreparedStatement preparedStatement, int i, A a) throws SQLException {
        Class<A> aGr;
        z aC;
        io.requery.d<?, ?> dVar;
        if (lVar.aGY() == ExpressionType.ATTRIBUTE) {
            io.requery.meta.a aVar = (io.requery.meta.a) lVar;
            dVar = aVar.aGv();
            aC = q(aVar);
            if (aVar.aGO()) {
                aGr = aVar.aGL().get().aGr();
            } else {
                aGr = aVar.aGr();
            }
        } else {
            aGr = lVar.aGr();
            aC = aC(aGr);
            dVar = null;
        }
        if (dVar == null && !aGr.isPrimitive()) {
            dVar = aB(aGr);
        }
        if (dVar != null) {
            a = (A) dVar.convertToPersisted(a);
        }
        aC.a(preparedStatement, i, a);
    }

    @Override // io.requery.sql.ak
    public void a(PreparedStatement preparedStatement, int i, boolean z) throws SQLException {
        this.dJr.a(preparedStatement, i, z);
    }

    @Override // io.requery.sql.ak
    public void a(PreparedStatement preparedStatement, int i, byte b) throws SQLException {
        this.dJq.a(preparedStatement, i, b);
    }

    @Override // io.requery.sql.ak
    public void a(PreparedStatement preparedStatement, int i, short s) throws SQLException {
        this.dJp.a(preparedStatement, i, s);
    }

    @Override // io.requery.sql.ak
    public void a(PreparedStatement preparedStatement, int i, int i2) throws SQLException {
        this.dJn.a(preparedStatement, i, i2);
    }

    @Override // io.requery.sql.ak
    public void a(PreparedStatement preparedStatement, int i, long j) throws SQLException {
        this.dJo.a(preparedStatement, i, j);
    }

    @Override // io.requery.sql.ak
    public void a(PreparedStatement preparedStatement, int i, float f) throws SQLException {
        this.dJs.a(preparedStatement, i, f);
    }

    @Override // io.requery.sql.ak
    public void a(PreparedStatement preparedStatement, int i, double d) throws SQLException {
        this.dJt.a(preparedStatement, i, d);
    }

    public void a(io.requery.d<?, ?> dVar, Class<?>... clsArr) {
        this.dJk.put(dVar.getMappedType(), dVar);
        for (Class<?> cls : clsArr) {
            this.dJk.put(cls, dVar);
        }
    }

    private static <A, B> A a(io.requery.d<A, B> dVar, Class<? extends A> cls, B b) {
        return dVar.convertToMapped(cls, b);
    }
}
