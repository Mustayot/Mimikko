.class public Ldef/boz;
.super Lnet/sqlcipher/database/SQLiteOpenHelper;
.source "SqlCipherDatabaseSource.java"

# interfaces
.implements Ldef/bph;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lnet/sqlcipher/database/SQLiteOpenHelper;",
        "Ldef/bph<",
        "Lnet/sqlcipher/database/SQLiteDatabase;",
        ">;"
    }
.end annotation


# instance fields
.field private configuration:Lio/requery/sql/m;

.field private dDj:Lnet/sqlcipher/database/SQLiteDatabase;

.field private loggingEnabled:Z

.field private final mapping:Lio/requery/sql/ak;

.field private mode:Lio/requery/sql/TableCreationMode;

.field private final model:Lio/requery/meta/f;

.field private final password:Ljava/lang/String;

.field private final platform:Lio/requery/sql/aq;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 57
    invoke-direct {p0, p1, p3, v0, p5}, Lnet/sqlcipher/database/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Lnet/sqlcipher/database/SQLiteDatabase$CursorFactory;I)V

    if-eqz p2, :cond_0

    .line 61
    new-instance p3, Ldef/bsr;

    invoke-direct {p3}, Ldef/bsr;-><init>()V

    iput-object p3, p0, Ldef/boz;->platform:Lio/requery/sql/aq;

    .line 62
    iget-object p3, p0, Ldef/boz;->platform:Lio/requery/sql/aq;

    invoke-virtual {p0, p3}, Ldef/boz;->onCreateMapping(Lio/requery/sql/aq;)Lio/requery/sql/ak;

    move-result-object p3

    iput-object p3, p0, Ldef/boz;->mapping:Lio/requery/sql/ak;

    .line 63
    iput-object p2, p0, Ldef/boz;->model:Lio/requery/meta/f;

    .line 64
    iput-object p4, p0, Ldef/boz;->password:Ljava/lang/String;

    .line 65
    sget-object p2, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p2, p0, Ldef/boz;->mode:Lio/requery/sql/TableCreationMode;

    .line 66
    invoke-static {p1}, Lnet/sqlcipher/database/SQLiteDatabase;->loadLibs(Landroid/content/Context;)V

    return-void

    .line 59
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "null model"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private a(Lnet/sqlcipher/database/SQLiteDatabase;)Ljava/sql/Connection;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 91
    monitor-enter p0

    .line 92
    :try_start_0
    new-instance v0, Ldef/boy;

    invoke-direct {v0, p1}, Ldef/boy;-><init>(Lnet/sqlcipher/database/SQLiteDatabase;)V

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    .line 93
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method


# virtual methods
.method public a(Lnet/sqlcipher/database/SQLiteDatabase;II)V
    .locals 1

    .line 129
    iput-object p1, p0, Ldef/boz;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    .line 130
    new-instance p2, Ldef/bpk;

    invoke-virtual {p0}, Ldef/boz;->getConfiguration()Lio/requery/sql/m;

    move-result-object p3

    new-instance v0, Ldef/boz$1;

    invoke-direct {v0, p0, p1}, Ldef/boz$1;-><init>(Ldef/boz;Lnet/sqlcipher/database/SQLiteDatabase;)V

    iget-object p1, p0, Ldef/boz;->mode:Lio/requery/sql/TableCreationMode;

    invoke-direct {p2, p3, v0, p1}, Ldef/bpk;-><init>(Lio/requery/sql/m;Ldef/bts;Lio/requery/sql/TableCreationMode;)V

    .line 137
    invoke-virtual {p2}, Ldef/bpk;->update()V

    return-void
.end method

.method public aGh()Lnet/sqlcipher/database/SQLiteDatabase;
    .locals 1

    .line 152
    iget-object v0, p0, Ldef/boz;->password:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ldef/boz;->getReadableDatabase(Ljava/lang/String;)Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object v0

    return-object v0
.end method

.method public aGi()Lnet/sqlcipher/database/SQLiteDatabase;
    .locals 1

    .line 157
    iget-object v0, p0, Ldef/boz;->password:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ldef/boz;->getWritableDatabase(Ljava/lang/String;)Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object v0

    return-object v0
.end method

.method public b(Lnet/sqlcipher/database/SQLiteDatabase;)V
    .locals 1

    .line 111
    iput-object p1, p0, Ldef/boz;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    .line 112
    new-instance p1, Lio/requery/sql/bc;

    invoke-virtual {p0}, Ldef/boz;->getConfiguration()Lio/requery/sql/m;

    move-result-object v0

    invoke-direct {p1, v0}, Lio/requery/sql/bc;-><init>(Lio/requery/sql/m;)V

    sget-object v0, Lio/requery/sql/TableCreationMode;->CREATE:Lio/requery/sql/TableCreationMode;

    invoke-virtual {p1, v0}, Lio/requery/sql/bc;->a(Lio/requery/sql/TableCreationMode;)V

    return-void
.end method

.method public c(Lnet/sqlcipher/database/SQLiteDatabase;)V
    .locals 0

    return-void
.end method

.method public d(Lnet/sqlcipher/database/SQLiteDatabase;)V
    .locals 1

    .line 121
    invoke-super {p0, p1}, Lnet/sqlcipher/database/SQLiteOpenHelper;->onOpen(Lnet/sqlcipher/database/SQLiteDatabase;)V

    .line 122
    invoke-virtual {p1}, Lnet/sqlcipher/database/SQLiteDatabase;->isReadOnly()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "PRAGMA foreign_keys = ON"

    .line 123
    invoke-virtual {p1, v0}, Lnet/sqlcipher/database/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public getConfiguration()Lio/requery/sql/m;
    .locals 2

    .line 98
    iget-object v0, p0, Ldef/boz;->configuration:Lio/requery/sql/m;

    if-nez v0, :cond_0

    .line 99
    new-instance v0, Lio/requery/sql/n;

    iget-object v1, p0, Ldef/boz;->model:Lio/requery/meta/f;

    invoke-direct {v0, p0, v1}, Lio/requery/sql/n;-><init>(Lio/requery/sql/p;Lio/requery/meta/f;)V

    iget-object v1, p0, Ldef/boz;->mapping:Lio/requery/sql/ak;

    .line 100
    invoke-virtual {v0, v1}, Lio/requery/sql/n;->a(Lio/requery/sql/ak;)Lio/requery/sql/n;

    move-result-object v0

    iget-object v1, p0, Ldef/boz;->platform:Lio/requery/sql/aq;

    .line 101
    invoke-virtual {v0, v1}, Lio/requery/sql/n;->a(Lio/requery/sql/aq;)Lio/requery/sql/n;

    move-result-object v0

    const/16 v1, 0x3e8

    .line 102
    invoke-virtual {v0, v1}, Lio/requery/sql/n;->qM(I)Lio/requery/sql/n;

    move-result-object v0

    .line 103
    invoke-virtual {p0, v0}, Ldef/boz;->onConfigure(Lio/requery/sql/n;)V

    .line 104
    invoke-virtual {v0}, Lio/requery/sql/n;->aJY()Lio/requery/sql/m;

    move-result-object v0

    iput-object v0, p0, Ldef/boz;->configuration:Lio/requery/sql/m;

    .line 106
    :cond_0
    iget-object v0, p0, Ldef/boz;->configuration:Lio/requery/sql/m;

    return-object v0
.end method

.method public getConnection()Ljava/sql/Connection;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 142
    monitor-enter p0

    .line 143
    :try_start_0
    iget-object v0, p0, Ldef/boz;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    if-nez v0, :cond_0

    .line 144
    iget-object v0, p0, Ldef/boz;->password:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ldef/boz;->getWritableDatabase(Ljava/lang/String;)Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ldef/boz;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    .line 146
    :cond_0
    iget-object v0, p0, Ldef/boz;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-direct {p0, v0}, Ldef/boz;->a(Lnet/sqlcipher/database/SQLiteDatabase;)Ljava/sql/Connection;

    move-result-object v0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 147
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public synthetic getReadableDatabase()Ljava/lang/Object;
    .locals 1

    .line 40
    invoke-virtual {p0}, Ldef/boz;->aGh()Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object v0

    return-object v0
.end method

.method public synthetic getWritableDatabase()Ljava/lang/Object;
    .locals 1

    .line 40
    invoke-virtual {p0}, Ldef/boz;->aGi()Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object v0

    return-object v0
.end method

.method protected onConfigure(Lio/requery/sql/n;)V
    .locals 1

    .line 84
    iget-boolean v0, p0, Ldef/boz;->loggingEnabled:Z

    if-eqz v0, :cond_0

    .line 85
    new-instance v0, Ldef/bos;

    invoke-direct {v0}, Ldef/bos;-><init>()V

    .line 86
    invoke-virtual {p1, v0}, Lio/requery/sql/n;->c(Lio/requery/sql/bj;)Lio/requery/sql/n;

    :cond_0
    return-void
.end method

.method public synthetic onConfigure(Ljava/lang/Object;)V
    .locals 0

    .line 40
    check-cast p1, Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-virtual {p0, p1}, Ldef/boz;->c(Lnet/sqlcipher/database/SQLiteDatabase;)V

    return-void
.end method

.method public synthetic onCreate(Ljava/lang/Object;)V
    .locals 0

    .line 40
    check-cast p1, Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-virtual {p0, p1}, Ldef/boz;->b(Lnet/sqlcipher/database/SQLiteDatabase;)V

    return-void
.end method

.method protected onCreateMapping(Lio/requery/sql/aq;)Lio/requery/sql/ak;
    .locals 1

    .line 80
    new-instance v0, Ldef/boq;

    invoke-direct {v0, p1}, Ldef/boq;-><init>(Lio/requery/sql/aq;)V

    return-object v0
.end method

.method public synthetic onUpgrade(Ljava/lang/Object;II)V
    .locals 0

    .line 40
    check-cast p1, Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-virtual {p0, p1, p2, p3}, Ldef/boz;->a(Lnet/sqlcipher/database/SQLiteDatabase;II)V

    return-void
.end method

.method public setLoggingEnabled(Z)V
    .locals 0

    .line 71
    iput-boolean p1, p0, Ldef/boz;->loggingEnabled:Z

    return-void
.end method

.method public setTableCreationMode(Lio/requery/sql/TableCreationMode;)V
    .locals 0

    .line 76
    iput-object p1, p0, Ldef/boz;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method
