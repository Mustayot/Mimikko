.class Ldef/bpa;
.super Ldef/bpn;
.source "SqlCipherMetaData.java"


# direct methods
.method constructor <init>(Ldef/bpd;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Ldef/bpn;-><init>(Ldef/bpd;)V

    return-void
.end method


# virtual methods
.method protected a(Ldef/bts;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/bts<",
            "Landroid/database/Cursor;",
            "TR;>;",
            "Ljava/lang/String;",
            ")TR;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    :try_start_0
    const-string v0, ":memory:"

    const-string v1, ""

    const/4 v2, 0x0

    .line 40
    invoke-static {v0, v1, v2}, Lnet/sqlcipher/database/SQLiteDatabase;->openOrCreateDatabase(Ljava/lang/String;Ljava/lang/String;Lnet/sqlcipher/database/SQLiteDatabase$CursorFactory;)Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object v0

    .line 41
    invoke-virtual {v0, p2, v2}, Lnet/sqlcipher/database/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Lnet/sqlcipher/Cursor;

    move-result-object p2

    .line 42
    new-instance v1, Ldef/bpa$1;

    invoke-direct {v1, p0, v0}, Ldef/bpa$1;-><init>(Ldef/bpa;Lnet/sqlcipher/database/SQLiteDatabase;)V

    invoke-virtual {p0, v1, p2}, Ldef/bpa;->a(Ljava/io/Closeable;Landroid/database/Cursor;)Landroid/database/CursorWrapper;

    move-result-object p2

    invoke-interface {p1, p2}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Lnet/sqlcipher/database/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 49
    new-instance p2, Ljava/sql/SQLException;

    invoke-direct {p2, p1}, Ljava/sql/SQLException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method
