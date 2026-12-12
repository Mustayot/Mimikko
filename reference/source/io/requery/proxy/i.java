package io.requery.proxy;

import java.util.LinkedHashMap;

/* compiled from: EntityProxy.java */
/* loaded from: classes2.dex */
public class i<E> implements ac<E>, l, n<E> {
    private final io.requery.meta.r<E> dCW;
    private boolean dFA;
    private final boolean dFb;
    private z<E> dFy;
    private e<E> dFz;
    private final E entity;
    private Object key;

    public Object aHE() {
        return this;
    }

    public i(E e, io.requery.meta.r<E> rVar) {
        this.entity = e;
        this.dCW = rVar;
        this.dFb = rVar.aHc();
    }

    private PropertyState b(io.requery.meta.a<E, ?> aVar) {
        if (this.dFb) {
            return null;
        }
        PropertyState l = l(aVar);
        if (l == PropertyState.FETCH && this.dFy != null) {
            this.dFy.a(this.entity, this, aVar);
        }
        return l;
    }

    @Override // io.requery.proxy.n
    public <V> V c(io.requery.meta.a<E, V> aVar) {
        return (V) a((io.requery.meta.a) aVar, true);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.proxy.n
    public <V> V a(io.requery.meta.a<E, V> aVar, boolean z) {
        PropertyState b = z ? b(aVar) : l(aVar);
        V v = (V) aVar.aGJ().get(this.entity);
        if (v != null) {
            return v;
        }
        if ((b != PropertyState.FETCH && !this.dFb) || aVar.aGC() == null) {
            return v;
        }
        V v2 = (V) aVar.aGC().a(this, aVar);
        set(aVar, v2, PropertyState.FETCH);
        return v2;
    }

    @Override // io.requery.proxy.n
    public int d(io.requery.meta.a<E, Integer> aVar) {
        p pVar = (p) aVar.aGJ();
        b(aVar);
        return pVar.getInt(this.entity);
    }

    @Override // io.requery.proxy.n
    public long e(io.requery.meta.a<E, Long> aVar) {
        q qVar = (q) aVar.aGJ();
        b(aVar);
        return qVar.getLong(this.entity);
    }

    @Override // io.requery.proxy.n
    public short f(io.requery.meta.a<E, Short> aVar) {
        ad adVar = (ad) aVar.aGJ();
        b(aVar);
        return adVar.getShort(this.entity);
    }

    @Override // io.requery.proxy.n
    public byte g(io.requery.meta.a<E, Byte> aVar) {
        b bVar = (b) aVar.aGJ();
        b(aVar);
        return bVar.getByte(this.entity);
    }

    @Override // io.requery.proxy.n
    public float h(io.requery.meta.a<E, Float> aVar) {
        m mVar = (m) aVar.aGJ();
        b(aVar);
        return mVar.getFloat(this.entity);
    }

    @Override // io.requery.proxy.n
    public double i(io.requery.meta.a<E, Double> aVar) {
        g gVar = (g) aVar.aGJ();
        b(aVar);
        return gVar.getDouble(this.entity);
    }

    @Override // io.requery.proxy.n
    public boolean j(io.requery.meta.a<E, Boolean> aVar) {
        a aVar2 = (a) aVar.aGJ();
        b(aVar);
        return aVar2.getBoolean(this.entity);
    }

    @Override // io.requery.proxy.ac
    public <V> void set(io.requery.meta.a<E, V> aVar, V v) {
        set(aVar, v, PropertyState.MODIFIED);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.proxy.ac
    public <V> void set(io.requery.meta.a<E, V> aVar, V v, PropertyState propertyState) {
        aVar.aGJ().set(this.entity, v);
        a(aVar, propertyState);
        k(aVar);
    }

    @Override // io.requery.proxy.ac
    public void setObject(io.requery.meta.a<E, ?> aVar, Object obj, PropertyState propertyState) {
        aVar.aGJ().set(this.entity, obj);
        a(aVar, propertyState);
        k(aVar);
    }

    @Override // io.requery.proxy.ac
    public void setInt(io.requery.meta.a<E, Integer> aVar, int i, PropertyState propertyState) {
        ((p) aVar.aGJ()).setInt(this.entity, i);
        a(aVar, propertyState);
        k(aVar);
    }

    @Override // io.requery.proxy.ac
    public void setLong(io.requery.meta.a<E, Long> aVar, long j, PropertyState propertyState) {
        ((q) aVar.aGJ()).setLong(this.entity, j);
        a(aVar, propertyState);
        k(aVar);
    }

    @Override // io.requery.proxy.ac
    public void setShort(io.requery.meta.a<E, Short> aVar, short s, PropertyState propertyState) {
        ((ad) aVar.aGJ()).setShort(this.entity, s);
        a(aVar, propertyState);
    }

    @Override // io.requery.proxy.ac
    public void setByte(io.requery.meta.a<E, Byte> aVar, byte b, PropertyState propertyState) {
        ((b) aVar.aGJ()).setByte(this.entity, b);
        a(aVar, propertyState);
    }

    @Override // io.requery.proxy.ac
    public void setFloat(io.requery.meta.a<E, Float> aVar, float f, PropertyState propertyState) {
        ((m) aVar.aGJ()).setFloat(this.entity, f);
        a(aVar, propertyState);
    }

    @Override // io.requery.proxy.ac
    public void setDouble(io.requery.meta.a<E, Double> aVar, double d, PropertyState propertyState) {
        ((g) aVar.aGJ()).setDouble(this.entity, d);
        a(aVar, propertyState);
    }

    @Override // io.requery.proxy.ac
    public void setBoolean(io.requery.meta.a<E, Boolean> aVar, boolean z, PropertyState propertyState) {
        ((a) aVar.aGJ()).setBoolean(this.entity, z);
        a(aVar, propertyState);
    }

    private void k(io.requery.meta.a<E, ?> aVar) {
        if (aVar.aGS()) {
            this.dFA = true;
        }
    }

    public void a(io.requery.meta.a<E, ?> aVar, PropertyState propertyState) {
        if (this.dFb) {
            return;
        }
        aVar.aGK().set(this.entity, propertyState);
    }

    public PropertyState l(io.requery.meta.a<E, ?> aVar) {
        if (this.dFb) {
            return null;
        }
        PropertyState propertyState = aVar.aGK().get(this.entity);
        return propertyState == null ? PropertyState.FETCH : propertyState;
    }

    public Object aHz() {
        if (this.dFA || this.key == null) {
            if (this.dCW.aHf() != null) {
                this.key = m(this.dCW.aHf());
            } else if (this.dCW.aHe().size() > 1) {
                LinkedHashMap linkedHashMap = new LinkedHashMap(this.dCW.aHe().size());
                for (io.requery.meta.a<E, ?> aVar : this.dCW.aHe()) {
                    linkedHashMap.put(aVar, m(aVar));
                }
                this.key = new f(linkedHashMap);
            } else {
                this.key = this;
            }
        }
        return this.key;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public Object m(io.requery.meta.a<E, ?> aVar) {
        i iVar;
        if (aVar.aGO()) {
            io.requery.meta.a aVar2 = aVar.aGL().get();
            Object a = a((io.requery.meta.a<E, Object>) aVar, false);
            if (a == null || (iVar = (i) aVar2.aGw().aHj().apply(a)) == null) {
                return null;
            }
            return iVar.a(aVar2, false);
        }
        return a((io.requery.meta.a) aVar, false);
    }

    public boolean aHA() {
        boolean z;
        synchronized (aHE()) {
            z = this.dFy != null;
        }
        return z;
    }

    public void a(z<E> zVar) {
        synchronized (aHE()) {
            this.dFy = zVar;
        }
    }

    public void aHB() {
        synchronized (aHE()) {
            this.dFy = null;
        }
    }

    public E aHC() {
        PropertyState l;
        E e = this.dCW.aHi().get();
        i<E> apply = this.dCW.aHj().apply(e);
        apply.a(this.dFy);
        for (io.requery.meta.a<E, ?> aVar : this.dCW.getAttributes()) {
            if (!aVar.aGO() && ((l = l(aVar)) == PropertyState.LOADED || l == PropertyState.MODIFIED)) {
                apply.set(aVar, a((io.requery.meta.a) aVar, false), l);
            }
        }
        return e;
    }

    public io.requery.meta.r<E> aHD() {
        return this.dCW;
    }

    public j<E> aHF() {
        if (this.dFz == null) {
            this.dFz = new e<>(this.entity);
        }
        return this.dFz;
    }

    private l aHG() {
        return this.dFz == null ? l.dFI : this.dFz;
    }

    @Override // io.requery.proxy.l
    public void aHr() {
        aHG().aHr();
    }

    @Override // io.requery.proxy.l
    public void aHs() {
        aHG().aHs();
    }

    @Override // io.requery.proxy.l
    public void aHt() {
        aHG().aHt();
    }

    @Override // io.requery.proxy.l
    public void aHu() {
        aHG().aHu();
    }

    @Override // io.requery.proxy.l
    public void aHv() {
        aHG().aHv();
    }

    @Override // io.requery.proxy.l
    public void aHw() {
        aHG().aHw();
    }

    @Override // io.requery.proxy.l
    public void aHx() {
        aHG().aHx();
    }

    public boolean equals(Object obj) {
        if (obj instanceof i) {
            i iVar = (i) obj;
            if (iVar.entity.getClass().equals(this.entity.getClass())) {
                for (io.requery.meta.a<E, ?> aVar : this.dCW.getAttributes()) {
                    if (!aVar.aGO() && !io.requery.util.i.equals(a((io.requery.meta.a) aVar, false), iVar.a((io.requery.meta.a) aVar, false))) {
                        return false;
                    }
                }
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        int i = 31;
        for (io.requery.meta.a<E, ?> aVar : this.dCW.getAttributes()) {
            if (!aVar.aGO()) {
                i = (i * 31) + io.requery.util.i.hashCode(a((io.requery.meta.a) aVar, false));
            }
        }
        return i;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(this.dCW.getName());
        sb.append(" [");
        int i = 0;
        for (io.requery.meta.a<E, ?> aVar : this.dCW.getAttributes()) {
            if (i > 0) {
                sb.append(", ");
            }
            Object a = a((io.requery.meta.a<E, Object>) aVar, false);
            if (a == null) {
                sb.append("null");
            } else if (aVar.aGO()) {
                sb.append(a.getClass().getName());
            } else {
                sb.append(a.toString());
            }
            i++;
        }
        sb.append("]");
        return sb.toString();
    }
}
