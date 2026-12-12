package io.requery.sql;

/* compiled from: AutoIncrementColumnDefinition.java */
/* loaded from: classes2.dex */
public class b implements aa {
    private final String dHB;

    @Override // io.requery.sql.aa
    public boolean aJx() {
        return false;
    }

    @Override // io.requery.sql.aa
    public boolean aJy() {
        return true;
    }

    public b() {
        this("auto_increment");
    }

    public b(String str) {
        this.dHB = str;
    }

    @Override // io.requery.sql.aa
    public void a(av avVar, io.requery.meta.a aVar) {
        avVar.cM(this.dHB);
    }
}
