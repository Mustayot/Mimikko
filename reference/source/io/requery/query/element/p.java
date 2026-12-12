package io.requery.query.element;

import io.requery.query.ag;
import io.requery.query.al;
import io.requery.query.ap;
import io.requery.query.as;
import io.requery.query.ay;
import io.requery.query.y;
import java.util.Set;

/* compiled from: WhereConditionElement.java */
/* loaded from: classes2.dex */
public class p<E> extends a<p<E>, ay<E>> implements ay<E>, i, m<E> {
    private final k<E> dGt;

    @Override // io.requery.query.element.a, io.requery.query.element.i
    public /* bridge */ /* synthetic */ io.requery.query.f aIt() {
        return super.aIt();
    }

    @Override // io.requery.query.element.a, io.requery.query.element.i
    public /* bridge */ /* synthetic */ LogicalOperator aIu() {
        return super.aIu();
    }

    @Override // io.requery.query.element.a
    public /* bridge */ /* synthetic */ boolean equals(Object obj) {
        return super.equals(obj);
    }

    @Override // io.requery.query.element.a
    public /* bridge */ /* synthetic */ int hashCode() {
        return super.hashCode();
    }

    p(k<E> kVar, Set<p<E>> set, io.requery.query.f<?, ?> fVar, LogicalOperator logicalOperator) {
        super(set, fVar, logicalOperator);
        this.dGt = kVar;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // io.requery.query.element.a
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public p<E> a(Set<p<E>> set, io.requery.query.f<?, ?> fVar, LogicalOperator logicalOperator) {
        return new p<>(this.dGt, set, fVar, logicalOperator);
    }

    @Override // io.requery.query.p
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public as<E> b(io.requery.query.l<?>... lVarArr) {
        return this.dGt.e(lVarArr);
    }

    @Override // io.requery.query.p
    /* renamed from: D, reason: merged with bridge method [inline-methods] */
    public <V> as<E> z(io.requery.query.l<V> lVar) {
        return this.dGt.z(lVar);
    }

    @Override // io.requery.query.y
    public ag<E> qG(int i) {
        return this.dGt.qG(i);
    }

    @Override // io.requery.query.al, def.btu
    public E get() {
        return this.dGt.get();
    }

    @Override // io.requery.query.ah
    /* renamed from: C, reason: merged with bridge method [inline-methods] */
    public <V> y<E> B(io.requery.query.l<V> lVar) {
        return this.dGt.B(lVar);
    }

    @Override // io.requery.query.ah
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public y<E> c(io.requery.query.l<?>... lVarArr) {
        return this.dGt.c(lVarArr);
    }

    @Override // io.requery.query.element.m
    public k<E> aIz() {
        return this.dGt;
    }

    @Override // io.requery.query.at
    /* renamed from: aIA, reason: merged with bridge method [inline-methods] */
    public ap<E> aIo() {
        return this.dGt.aIo();
    }

    @Override // io.requery.query.at
    /* renamed from: aIB, reason: merged with bridge method [inline-methods] */
    public ap<E> aIp() {
        return this.dGt.aIp();
    }

    @Override // io.requery.query.at
    /* renamed from: aIC, reason: merged with bridge method [inline-methods] */
    public ap<E> aIq() {
        return this.dGt.aIq();
    }

    @Override // io.requery.query.at
    /* renamed from: aID, reason: merged with bridge method [inline-methods] */
    public ap<E> aIr() {
        return this.dGt.aIr();
    }

    @Override // io.requery.query.a
    /* renamed from: mz, reason: merged with bridge method [inline-methods] */
    public al<E> mp(String str) {
        return this.dGt.mp(str);
    }

    @Override // io.requery.query.a
    public String aHH() {
        return this.dGt.aHH();
    }
}
