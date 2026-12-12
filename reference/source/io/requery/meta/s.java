package io.requery.meta;

import def.bts;
import def.btu;
import io.requery.query.ExpressionType;
import java.util.Comparator;
import java.util.LinkedHashSet;
import java.util.Set;
import java.util.TreeSet;

/* compiled from: TypeBuilder.java */
/* loaded from: classes2.dex */
public class s<T> extends d<T> {
    @Override // io.requery.meta.d, io.requery.query.l
    public /* bridge */ /* synthetic */ ExpressionType aGY() {
        return super.aGY();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ Class aGZ() {
        return super.aGZ();
    }

    @Override // io.requery.meta.d, io.requery.meta.r, io.requery.query.l
    public /* bridge */ /* synthetic */ Class aGr() {
        return super.aGr();
    }

    @Override // io.requery.meta.d, io.requery.query.l
    public /* bridge */ /* synthetic */ io.requery.query.l aHa() {
        return super.aHa();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ boolean aHb() {
        return super.aHb();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ boolean aHc() {
        return super.aHc();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ boolean aHd() {
        return super.aHd();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ Set aHe() {
        return super.aHe();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ a aHf() {
        return super.aHf();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ btu aHg() {
        return super.aHg();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ bts aHh() {
        return super.aHh();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ btu aHi() {
        return super.aHi();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ bts aHj() {
        return super.aHj();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ String[] aHk() {
        return super.aHk();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ String[] aHl() {
        return super.aHl();
    }

    @Override // io.requery.meta.d
    public /* bridge */ /* synthetic */ boolean equals(Object obj) {
        return super.equals(obj);
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ Set getAttributes() {
        return super.getAttributes();
    }

    @Override // io.requery.meta.d, io.requery.meta.r, io.requery.query.l
    public /* bridge */ /* synthetic */ String getName() {
        return super.getName();
    }

    @Override // io.requery.meta.d
    public /* bridge */ /* synthetic */ int hashCode() {
        return super.hashCode();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ boolean isImmutable() {
        return super.isImmutable();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ boolean isReadOnly() {
        return super.isReadOnly();
    }

    @Override // io.requery.meta.d
    public /* bridge */ /* synthetic */ String toString() {
        return super.toString();
    }

    @Override // io.requery.meta.d, io.requery.meta.r
    public /* bridge */ /* synthetic */ boolean xU() {
        return super.xU();
    }

    public s(Class<T> cls, String str) {
        io.requery.util.i.cO(cls);
        this.dEX = cls;
        this.dFf = new TreeSet(new Comparator<a<T, ?>>() { // from class: io.requery.meta.s.1
            @Override // java.util.Comparator
            public int compare(a<T, ?> aVar, a<T, ?> aVar2) {
                if (aVar.aGS()) {
                    return -1;
                }
                if (aVar2.aGS()) {
                    return 1;
                }
                return aVar.getName().compareTo(aVar2.getName());
            }
        });
        this.name = str;
        this.dFi = new LinkedHashSet();
        this.dFg = new LinkedHashSet();
    }

    public s<T> ar(Class<? super T> cls) {
        this.dEY = cls;
        return this;
    }

    public s<T> gj(boolean z) {
        this.dFa = z;
        return this;
    }

    public s<T> gk(boolean z) {
        this.dFd = z;
        return this;
    }

    public s<T> gl(boolean z) {
        this.dFc = z;
        return this;
    }

    public s<T> gm(boolean z) {
        this.dFb = z;
        return this;
    }

    public s<T> gn(boolean z) {
        this.dFe = z;
        return this;
    }

    public s<T> e(btu<T> btuVar) {
        this.dFh = btuVar;
        return this;
    }

    public s<T> a(bts<T, io.requery.proxy.i<T>> btsVar) {
        this.dCX = btsVar;
        return this;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public <B> s<T> f(btu<B> btuVar) {
        this.dFl = btuVar;
        return this;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public <B> s<T> b(bts<B, T> btsVar) {
        this.dFm = btsVar;
        return this;
    }

    public s<T> x(String[] strArr) {
        this.dFj = strArr;
        return this;
    }

    public s<T> y(String[] strArr) {
        this.dFk = strArr;
        return this;
    }

    public s<T> a(a<T, ?> aVar) {
        this.dFf.add(aVar);
        return this;
    }

    public s<T> a(o<?> oVar) {
        this.dFg.add(oVar);
        return this;
    }

    public r<T> aHo() {
        return new j(this);
    }
}
