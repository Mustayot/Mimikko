package io.requery.meta;

import def.bts;
import def.btu;
import io.requery.query.ExpressionType;
import java.util.LinkedHashSet;
import java.util.Set;

/* compiled from: BaseType.java */
/* loaded from: classes2.dex */
abstract class d<T> implements r<T> {
    bts<T, io.requery.proxy.i<T>> dCX;
    Class<T> dEX;
    Class<? super T> dEY;
    r<?> dEZ;
    boolean dFb;
    boolean dFc;
    boolean dFd;
    boolean dFe;
    Set<a<T, ?>> dFf;
    Set<o<?>> dFg;
    btu<T> dFh;
    String[] dFj;
    String[] dFk;
    btu<?> dFl;
    bts<?, T> dFm;
    Set<a<T, ?>> dFn;
    a<T, ?> dFo;
    String name;
    boolean dFa = true;
    Set<Class<?>> dFi = new LinkedHashSet();

    @Override // io.requery.query.l
    public io.requery.query.l<T> aHa() {
        return null;
    }

    d() {
    }

    @Override // io.requery.meta.r, io.requery.query.l
    public String getName() {
        return this.name;
    }

    @Override // io.requery.meta.r, io.requery.query.l
    public Class<T> aGr() {
        return this.dEX;
    }

    @Override // io.requery.meta.r
    public Class<? super T> aGZ() {
        return this.dEY;
    }

    @Override // io.requery.query.l
    public ExpressionType aGY() {
        return ExpressionType.NAME;
    }

    @Override // io.requery.meta.r
    public boolean aHb() {
        return this.dFl != null;
    }

    @Override // io.requery.meta.r
    public boolean xU() {
        return this.dFa;
    }

    @Override // io.requery.meta.r
    public boolean isImmutable() {
        return this.dFd;
    }

    @Override // io.requery.meta.r
    public boolean isReadOnly() {
        return this.dFc;
    }

    @Override // io.requery.meta.r
    public boolean aHc() {
        return this.dFb;
    }

    @Override // io.requery.meta.r
    public boolean aHd() {
        return this.dFe;
    }

    @Override // io.requery.meta.r
    public Set<a<T, ?>> getAttributes() {
        return this.dFf;
    }

    @Override // io.requery.meta.r
    public Set<a<T, ?>> aHe() {
        return this.dFn;
    }

    @Override // io.requery.meta.r
    public a<T, ?> aHf() {
        return this.dFo;
    }

    @Override // io.requery.meta.r
    public <B> btu<B> aHg() {
        return (btu<B>) this.dFl;
    }

    @Override // io.requery.meta.r
    public <B> bts<B, T> aHh() {
        return this.dFm;
    }

    @Override // io.requery.meta.r
    public btu<T> aHi() {
        return this.dFh;
    }

    @Override // io.requery.meta.r
    public bts<T, io.requery.proxy.i<T>> aHj() {
        return this.dCX;
    }

    @Override // io.requery.meta.r
    public String[] aHk() {
        return this.dFj;
    }

    @Override // io.requery.meta.r
    public String[] aHl() {
        return this.dFk;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof r)) {
            return false;
        }
        r rVar = (r) obj;
        return io.requery.util.i.equals(aGr(), rVar.aGr()) && io.requery.util.i.equals(getName(), rVar.getName());
    }

    public int hashCode() {
        return io.requery.util.i.hash(this.name, this.dEX);
    }

    public String toString() {
        return "classType: " + this.dEX.toString() + " name: " + this.name + " readonly: " + this.dFc + " immutable: " + this.dFd + " stateless: " + this.dFb + " cacheable: " + this.dFa;
    }
}
