package io.requery.sql;

/* compiled from: IdentityColumnDefinition.java */
/* loaded from: classes2.dex */
public class af implements aa {
    @Override // io.requery.sql.aa
    public boolean aJx() {
        return false;
    }

    @Override // io.requery.sql.aa
    public boolean aJy() {
        return false;
    }

    @Override // io.requery.sql.aa
    public void a(av avVar, io.requery.meta.a aVar) {
        avVar.a(Keyword.GENERATED, Keyword.ALWAYS, Keyword.AS, Keyword.IDENTITY);
        avVar.aKK().a(Keyword.START, Keyword.WITH).cN(1).aKN().a(Keyword.INCREMENT, Keyword.BY).cN(1).aKL().aKM();
    }
}
