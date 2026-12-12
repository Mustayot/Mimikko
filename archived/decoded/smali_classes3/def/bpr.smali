.class public Ldef/bpr;
.super Lio/requery/android/database/sqlite/SQLiteOpenHelper;
.source "SqlitexDatabaseSource.java"

# interfaces
.implements Ldef/bph;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/android/database/sqlite/SQLiteOpenHelper;",
        "Ldef/bph<",
        "Lio/requery/android/database/sqlite/SQLiteDatabase;",
        ">;"
    }
.end annotation


# instance fields
.field private configuration:Lio/requery/sql/m;

.field private dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

.field private loggingEnabled:Z

.field private mapping:Lio/requery/sql/ak;

.field private mode:Lio/requery/sql/TableCreationMode;

.field private final model:Lio/requery/meta/f;

.field private final platform:Lio/requery/sql/aq;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;I)V
    .locals 1

    .line 67
    invoke-static {p1, p2}, Ldef/bpr;->getDefaultDatabaseName(Landroid/content/Context;Lio/requery/meta/f;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0, p3}, Ldef/bpr;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 74
    invoke-direct {p0, p1, p3, v0, p4}, Lio/requery/android/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Lio/requery/android/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    if-eqz p2, :cond_0

    .line 78
    new-instance p1, Ldef/bsr;

    invoke-direct {p1}, Ldef/bsr;-><init>()V

    iput-object p1, p0, Ldef/bpr;->platform:Lio/requery/sql/aq;

    .line 79
    iput-object p2, p0, Ldef/bpr;->model:Lio/requery/meta/f;

    .line 80
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p1, p0, Ldef/bpr;->mode:Lio/requery/sql/TableCreationMode;

    return-void

    .line 76
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "null model"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private a(Lio/requery/android/database/sqlite/SQLiteDatabase;)Ljava/sql/Connection;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 110
    monitor-enter p0

    .line 111
    :try_start_0
    new-instance v0, Ldef/bpq;

    invoke-direct {v0, p1}, Ldef/bpq;-><init>(Lio/requery/android/database/sqlite/SQLiteDatabase;)V

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    .line 112
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private static getDefaultDatabaseName(Landroid/content/Context;Lio/requery/meta/f;)Ljava/lang/String;
    .locals 1

    .line 84
    invoke-interface {p1}, Lio/requery/meta/f;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 85
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lio/requery/meta/f;->getName()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public a(Lio/requery/android/database/sqlite/SQLiteDatabase;II)V
    .locals 1

    .line 147
    iput-object p1, p0, Ldef/bpr;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    .line 148
    new-instance p2, Ldef/bpk;

    invoke-virtual {p0}, Ldef/bpr;->getConfiguration()Lio/requery/sql/m;

    move-result-object p3

    new-instance v0, Ldef/bpr$1;

    invoke-direct {v0, p0, p1}, Ldef/bpr$1;-><init>(Ldef/bpr;Lio/requery/android/database/sqlite/SQLiteDatabase;)V

    iget-object p1, p0, Ldef/bpr;->mode:Lio/requery/sql/TableCreationMode;

    invoke-direct {p2, p3, v0, p1}, Ldef/bpk;-><init>(Lio/requery/sql/m;Ldef/bts;Lio/requery/sql/TableCreationMode;)V

    .line 155
    invoke-virtual {p2}, Ldef/bpk;->update()V

    return-void
.end method

.method public b(Lio/requery/android/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 136
    iput-object p1, p0, Ldef/bpr;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    .line 137
    new-instance p1, Lio/requery/sql/bc;

    invoke-virtual {p0}, Ldef/bpr;->getConfiguration()Lio/requery/sql/m;

    move-result-object v0

    invoke-direct {p1, v0}, Lio/requery/sql/bc;-><init>(Lio/requery/sql/m;)V

    sget-object v0, Lio/requery/sql/TableCreationMode;->CREATE:Lio/requery/sql/TableCreationMode;

    invoke-virtual {p1, v0}, Lio/requery/sql/bc;->a(Lio/requery/sql/TableCreationMode;)V

    return-void
.end method

.method public c(Lio/requery/android/database/sqlite/SQLiteDatabase;)V
    .locals 1

    const/4 v0, 0x1

    .line 142
    invoke-virtual {p1, v0}, Lio/requery/android/database/sqlite/SQLiteDatabase;->setForeignKeyConstraintsEnabled(Z)V

    return-void
.end method

.method public getConfiguration()Lio/requery/sql/m;
    .locals 2

    .line 117
    iget-object v0, p0, Ldef/bpr;->mapping:Lio/requery/sql/ak;

    if-nez v0, :cond_0

    .line 118
    iget-object v0, p0, Ldef/bpr;->platform:Lio/requery/sql/aq;

    invoke-virtual {p0, v0}, Ldef/bpr;->onCreateMapping(Lio/requery/sql/aq;)Lio/requery/sql/ak;

    move-result-object v0

    iput-object v0, p0, Ldef/bpr;->mapping:Lio/requery/sql/ak;

    .line 120
    :cond_0
    iget-object v0, p0, Ldef/bpr;->mapping:Lio/requery/sql/ak;

    if-eqz v0, :cond_2

    .line 123
    iget-object v0, p0, Ldef/bpr;->configuration:Lio/requery/sql/m;

    if-nez v0, :cond_1

    .line 124
    new-instance v0, Lio/requery/sql/n;

    iget-object v1, p0, Ldef/bpr;->model:Lio/requery/meta/f;

    invoke-direct {v0, p0, v1}, Lio/requery/sql/n;-><init>(Lio/requery/sql/p;Lio/requery/meta/f;)V

    iget-object v1, p0, Ldef/bpr;->mapping:Lio/requery/sql/ak;

    .line 125
    invoke-virtual {v0, v1}, Lio/requery/sql/n;->a(Lio/requery/sql/ak;)Lio/requery/sql/n;

    move-result-object v0

    iget-object v1, p0, Ldef/bpr;->platform:Lio/requery/sql/aq;

    .line 126
    invoke-virtual {v0, v1}, Lio/requery/sql/n;->a(Lio/requery/sql/aq;)Lio/requery/sql/n;

    move-result-object v0

    const/16 v1, 0x3e8

    .line 127
    invoke-virtual {v0, v1}, Lio/requery/sql/n;->qM(I)Lio/requery/sql/n;

    move-result-object v0

    .line 128
    invoke-virtual {p0, v0}, Ldef/bpr;->onConfigure(Lio/requery/sql/n;)V

    .line 129
    invoke-virtual {v0}, Lio/requery/sql/n;->aJY()Lio/requery/sql/m;

    move-result-object v0

    iput-object v0, p0, Ldef/bpr;->configuration:Lio/requery/sql/m;

    .line 131
    :cond_1
    iget-object v0, p0, Ldef/bpr;->configuration:Lio/requery/sql/m;

    return-object v0

    .line 121
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public getConnection()Ljava/sql/Connection;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 160
    monitor-enter p0

    .line 161
    :try_start_0
    iget-object v0, p0, Ldef/bpr;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    if-nez v0, :cond_0

    .line 162
    invoke-virtual {p0}, Ldef/bpr;->getWritableDatabase()Lio/requery/android/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ldef/bpr;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    .line 164
    :cond_0
    iget-object v0, p0, Ldef/bpr;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-direct {p0, v0}, Ldef/bpr;->a(Lio/requery/android/database/sqlite/SQLiteDatabase;)Ljava/sql/Connection;

    move-result-object v0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 165
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public bridge synthetic getReadableDatabase()Ljava/lang/Object;
    .locals 1

    .line 55
    invoke-super {p0}, Lio/requery/android/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Lio/requery/android/database/sqlite/SQLiteDatabase;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getWritableDatabase()Ljava/lang/Object;
    .locals 1

    .line 55
    invoke-super {p0}, Lio/requery/android/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Lio/requery/android/database/sqlite/SQLiteDatabase;

    move-result-object v0

    return-object v0
.end method

.method protected onConfigure(Lio/requery/sql/n;)V
    .locals 1

    .line 103
    iget-boolean v0, p0, Ldef/bpr;->loggingEnabled:Z

    if-eqz v0, :cond_0

    .line 104
    new-instance v0, Ldef/bos;

    invoke-direct {v0}, Ldef/bos;-><init>()V

    .line 105
    invoke-virtual {p1, v0}, Lio/requery/sql/n;->c(Lio/requery/sql/bj;)Lio/requery/sql/n;

    :cond_0
    return-void
.end method

.method public synthetic onConfigure(Ljava/lang/Object;)V
    .locals 0

    .line 55
    check-cast p1, Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, p1}, Ldef/bpr;->c(Lio/requery/android/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method public synthetic onCreate(Ljava/lang/Object;)V
    .locals 0

    .line 55
    check-cast p1, Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, p1}, Ldef/bpr;->b(Lio/requery/android/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method protected onCreateMapping(Lio/requery/sql/aq;)Lio/requery/sql/ak;
    .locals 1

    .line 99
    new-instance v0, Ldef/boq;

    invoke-direct {v0, p1}, Ldef/boq;-><init>(Lio/requery/sql/aq;)V

    return-object v0
.end method

.method public synthetic onUpgrade(Ljava/lang/Object;II)V
    .locals 0

    .line 55
    check-cast p1, Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, p1, p2, p3}, Ldef/bpr;->a(Lio/requery/android/database/sqlite/SQLiteDatabase;II)V

    return-void
.end method

.method public setLoggingEnabled(Z)V
    .locals 0

    .line 90
    iput-boolean p1, p0, Ldef/bpr;->loggingEnabled:Z

    return-void
.end method

.method public setTableCreationMode(Lio/requery/sql/TableCreationMode;)V
    .locals 0

    .line 95
    iput-object p1, p0, Ldef/bpr;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method
