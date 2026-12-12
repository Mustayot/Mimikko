package io.requery.query;

/* compiled from: NamedExpression.java */
/* loaded from: classes2.dex */
public class ad<V> extends m<V> {
    private final Class<V> dEX;
    private final String name;

    public static <V> ad<V> l(String str, Class<V> cls) {
        return new ad<>(str, cls);
    }

    public static ad<Integer> mx(String str) {
        return new ad<>(str, Integer.class);
    }

    public static ad<String> my(String str) {
        return new ad<>(str, String.class);
    }

    private ad(String str, Class<V> cls) {
        this.name = str;
        this.dEX = cls;
    }

    @Override // io.requery.query.m, io.requery.query.l
    public String getName() {
        return this.name;
    }

    @Override // io.requery.query.m, io.requery.query.l
    public Class<V> aGr() {
        return this.dEX;
    }

    @Override // io.requery.query.m, io.requery.query.l
    public ExpressionType aGY() {
        return ExpressionType.NAME;
    }
}
