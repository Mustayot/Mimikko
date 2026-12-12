package io.requery.meta;

import def.btu;
import io.requery.CascadeAction;
import io.requery.ReferentialAction;
import io.requery.proxy.PropertyState;
import io.requery.proxy.y;
import io.requery.query.ExpressionType;
import io.requery.query.Order;
import java.util.Collections;
import java.util.Set;

/* compiled from: BaseAttribute.java */
/* loaded from: classes2.dex */
abstract class c<T, V> extends io.requery.query.m<V> implements n<T, V>, t<T> {
    Class<?> dEA;
    Set<String> dEB;
    io.requery.proxy.o<T, V> dEC;
    boolean dED;
    boolean dEE;
    boolean dEF;
    boolean dEG;
    boolean dEH;
    boolean dEI;
    boolean dEJ;
    boolean dEK;
    Integer dEL;
    Class<?> dEM;
    btu<a> dEN;
    btu<a> dEO;
    Order dEP;
    PrimitiveKind dEQ;
    y<T, V> dER;
    String dES;
    y<T, PropertyState> dET;
    btu<a> dEU;
    Class<?> dEV;
    ReferentialAction dEW;
    y<?, V> dEq;
    Cardinality dEr;
    Set<CascadeAction> dEs;
    Class<V> dEt;
    String dEu;
    io.requery.d<V, ?> dEv;
    r<T> dEw;
    String dEx;
    String dEy;
    ReferentialAction dEz;
    boolean isKey;
    String name;

    c() {
    }

    public y<?, V> aGq() {
        return this.dEq;
    }

    @Override // io.requery.query.m, io.requery.query.l
    public Class<V> aGr() {
        return this.dEt;
    }

    public Cardinality aGt() {
        return this.dEr;
    }

    public Set<CascadeAction> aGu() {
        return this.dEs == null ? Collections.emptySet() : this.dEs;
    }

    public String aGs() {
        return this.dEu;
    }

    public io.requery.d<V, ?> aGv() {
        return this.dEv;
    }

    public r<T> aGw() {
        return this.dEw;
    }

    public String aGx() {
        return this.dEx;
    }

    public String aGy() {
        return this.dEy;
    }

    public ReferentialAction aGz() {
        return this.dEz;
    }

    public Class<?> aGA() {
        return this.dEA;
    }

    @Override // io.requery.query.m, io.requery.query.l
    public ExpressionType aGY() {
        return ExpressionType.ATTRIBUTE;
    }

    public Set<String> aGB() {
        return this.dEB;
    }

    public io.requery.proxy.o<T, V> aGC() {
        return this.dEC;
    }

    public Integer aGD() {
        return this.dEv != null ? this.dEv.getPersistedSize() : this.dEL;
    }

    public Class<?> aGE() {
        return this.dEM;
    }

    public btu<a> aGF() {
        return this.dEN;
    }

    @Override // io.requery.query.m, io.requery.query.l
    public String getName() {
        return this.name;
    }

    public btu<a> aGH() {
        return this.dEO;
    }

    public Order aGI() {
        return this.dEP;
    }

    public PrimitiveKind aGG() {
        return this.dEQ;
    }

    public y<T, V> aGJ() {
        return this.dER;
    }

    public String getPropertyName() {
        return this.dES;
    }

    public y<T, PropertyState> aGK() {
        return this.dET;
    }

    public btu<a> aGL() {
        return this.dEU;
    }

    public Class<?> aGM() {
        return this.dEV;
    }

    public ReferentialAction aGN() {
        return this.dEW;
    }

    public boolean aGO() {
        return this.dEr != null;
    }

    public boolean aGP() {
        return this.dED;
    }

    public boolean aGQ() {
        return this.dEE;
    }

    public boolean aGR() {
        return this.dEF;
    }

    public boolean aGS() {
        return this.isKey;
    }

    public boolean aGT() {
        return this.dEG;
    }

    public boolean aGU() {
        return this.dEH;
    }

    public boolean aGV() {
        return this.dEJ;
    }

    public boolean isReadOnly() {
        return this.dEI;
    }

    public boolean aGW() {
        return this.dEK;
    }

    @Override // io.requery.query.m
    public boolean equals(Object obj) {
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        return io.requery.util.i.equals(this.name, aVar.getName()) && io.requery.util.i.equals(this.dEt, aVar.aGr()) && io.requery.util.i.equals(this.dEw, aVar.aGw());
    }

    @Override // io.requery.query.m
    public int hashCode() {
        return io.requery.util.i.hash(this.name, this.dEt, this.dEw);
    }

    public String toString() {
        if (aGw() == null) {
            return getName();
        }
        return aGw().getName() + "." + getName();
    }

    public void c(r<T> rVar) {
        this.dEw = rVar;
    }
}
