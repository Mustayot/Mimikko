package io.requery.query;

/* compiled from: AliasedExpression.java */
/* loaded from: classes2.dex */
public class b<V> extends m<V> {
    private final l<V> dFK;
    private final String dFL;
    private final String name;

    public b(l<V> lVar, String str) {
        this(lVar, lVar.getName(), str);
    }

    public b(l<V> lVar, String str, String str2) {
        this.dFK = lVar;
        this.dFL = str2;
        this.name = str;
    }

    @Override // io.requery.query.m, io.requery.query.l
    public String getName() {
        return this.name;
    }

    @Override // io.requery.query.m, io.requery.query.l
    public Class<V> aGr() {
        return this.dFK.aGr();
    }

    @Override // io.requery.query.m, io.requery.query.l
    public ExpressionType aGY() {
        return ExpressionType.ALIAS;
    }

    @Override // io.requery.query.m, io.requery.query.a
    public String aHH() {
        return this.dFL;
    }

    @Override // io.requery.query.m, io.requery.query.l
    public l<V> aHa() {
        return this.dFK;
    }
}
