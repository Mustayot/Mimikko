package io.requery.sql;

/* compiled from: RowCountException.java */
/* loaded from: classes2.dex */
public class ba extends io.requery.w {
    private final long actual;
    private final long expected;

    ba(long j, long j2) {
        super("Expected " + j + " row affected actual " + j2);
        this.expected = j;
        this.actual = j2;
    }

    public long getExpected() {
        return this.expected;
    }

    public long getActual() {
        return this.actual;
    }
}
