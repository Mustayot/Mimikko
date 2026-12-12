package io.requery.sql;

/* compiled from: SelectCountOperation.java */
/* loaded from: classes2.dex */
class bd implements io.requery.query.element.l<io.requery.query.an<Integer>> {
    private final bb dJE;
    private final bp dJY;

    bd(bb bbVar) {
        this.dJE = bbVar;
        this.dJY = new bp(bbVar);
    }

    @Override // io.requery.query.element.l
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public io.requery.query.an<Integer> a(final io.requery.query.element.k<io.requery.query.an<Integer>> kVar) {
        return new io.requery.query.e<Integer>(this.dJE.aJW()) { // from class: io.requery.sql.bd.1
            @Override // io.requery.query.e
            /* renamed from: aKn, reason: merged with bridge method [inline-methods] */
            public Integer aHK() {
                bf bfVar = new bf(bd.this.dJE, kVar, bd.this.dJY);
                Throwable th = null;
                try {
                    Integer num = (Integer) ((io.requery.query.au) bfVar.first()).get(0);
                    bfVar.close();
                    return num;
                } catch (Throwable th2) {
                    if (0 != 0) {
                        try {
                            bfVar.close();
                        } catch (Throwable th3) {
                            th.addSuppressed(th3);
                        }
                    } else {
                        bfVar.close();
                    }
                    throw th2;
                }
            }
        };
    }
}
