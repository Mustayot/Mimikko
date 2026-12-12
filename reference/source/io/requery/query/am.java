package io.requery.query;

import java.util.Collection;

/* compiled from: RowExpression.java */
/* loaded from: classes2.dex */
public class am extends m<Collection<?>> {
    private Collection<? extends l<?>> dGj;

    public static am k(Collection<? extends l<?>> collection) {
        return new am(collection);
    }

    private am(Collection<? extends l<?>> collection) {
        this.dGj = collection;
    }

    @Override // io.requery.query.m, io.requery.query.l
    public String getName() {
        StringBuilder sb = new StringBuilder();
        sb.append("(");
        int i = 0;
        for (l<?> lVar : this.dGj) {
            if (i > 0) {
                sb.append(", ");
            }
            sb.append(lVar);
            i++;
        }
        sb.append(")");
        return sb.toString();
    }

    @Override // io.requery.query.m, io.requery.query.l
    public Class<Collection<?>> aGr() {
        return this.dGj.getClass();
    }

    @Override // io.requery.query.m, io.requery.query.l
    public ExpressionType aGY() {
        return ExpressionType.ROW;
    }

    public Collection<? extends l<?>> aIn() {
        return this.dGj;
    }
}
