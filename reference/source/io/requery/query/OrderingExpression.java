package io.requery.query;

/* loaded from: classes2.dex */
public interface OrderingExpression<V> extends l<V> {

    public enum NullOrder {
        FIRST,
        LAST
    }

    @Override // io.requery.query.l
    l<V> aHa();

    OrderingExpression<V> aIi();

    OrderingExpression<V> aIj();

    Order aIk();

    NullOrder aIl();
}
