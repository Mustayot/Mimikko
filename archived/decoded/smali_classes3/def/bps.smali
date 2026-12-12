.class Ldef/bps;
.super Ldef/bpn;
.source "SqlitexMetaData.java"


# direct methods
.method constructor <init>(Ldef/bpd;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Ldef/bpn;-><init>(Ldef/bpd;)V

    return-void
.end method


# virtual methods
.method protected a(Ldef/bts;Ljava/lang/String;)Ljava/lang/Object;
    .locals 2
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

    const/4 v1, 0x0

    .line 36
    invoke-static {v0, v1}, Lio/requery/android/database/sqlite/SQLiteDatabase;->openOrCreateDatabase(Ljava/lang/String;Lio/requery/android/database/sqlite/SQLiteDatabase$CursorFactory;)Lio/requery/android/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 37
    invoke-virtual {v0, p2, v1}, Lio/requery/android/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/Object;)Landroid/database/Cursor;

    move-result-object p2

    .line 38
    invoke-virtual {p0, v0, p2}, Ldef/bps;->a(Ljava/io/Closeable;Landroid/database/Cursor;)Landroid/database/CursorWrapper;

    move-result-object p2

    invoke-interface {p1, p2}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 40
    new-instance p2, Ljava/sql/SQLException;

    invoke-direct {p2, p1}, Ljava/sql/SQLException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method
