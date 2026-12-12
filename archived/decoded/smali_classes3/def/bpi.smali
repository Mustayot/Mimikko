.class public Ldef/bpi;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "DatabaseSource.java"

# interfaces
.implements Ldef/bph;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/database/sqlite/SQLiteOpenHelper;",
        "Ldef/bph<",
        "Landroid/database/sqlite/SQLiteDatabase;",
        ">;"
    }
.end annotation


# instance fields
.field private configuration:Lio/requery/sql/m;

.field private configured:Z

.field private db:Landroid/database/sqlite/SQLiteDatabase;

.field private loggingEnabled:Z

.field private mapping:Lio/requery/sql/ak;

.field private mode:Lio/requery/sql/TableCreationMode;

.field private final model:Lio/requery/meta/f;

.field private final platform:Lio/requery/sql/aq;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;I)V
    .locals 6

    .line 76
    invoke-static {p1, p2}, Ldef/bpi;->getDefaultDatabaseName(Landroid/content/Context;Lio/requery/meta/f;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V
    .locals 6
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p4

    .line 88
    invoke-direct/range {v0 .. v5}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    .locals 7
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Landroid/database/sqlite/SQLiteDatabase$CursorFactory;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 105
    new-instance v6, Ldef/bsr;

    invoke-direct {v6}, Ldef/bsr;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILdef/bsr;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILdef/bsr;)V
    .locals 0
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Landroid/database/sqlite/SQLiteDatabase$CursorFactory;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 124
    invoke-direct {p0, p1, p3, p4, p5}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    if-eqz p2, :cond_0

    .line 128
    iput-object p6, p0, Ldef/bpi;->platform:Lio/requery/sql/aq;

    .line 129
    iput-object p2, p0, Ldef/bpi;->model:Lio/requery/meta/f;

    .line 130
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p1, p0, Ldef/bpi;->mode:Lio/requery/sql/TableCreationMode;

    return-void

    .line 126
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "null model"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getConnection(Landroid/database/sqlite/SQLiteDatabase;)Ljava/sql/Connection;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 171
    monitor-enter p0

    .line 172
    :try_start_0
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 175
    new-instance v0, Ldef/bpm;

    invoke-direct {v0, p1}, Ldef/bpm;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    monitor-exit p0

    return-object v0

    .line 173
    :cond_0
    new-instance p1, Ljava/sql/SQLNonTransientConnectionException;

    invoke-direct {p1}, Ljava/sql/SQLNonTransientConnectionException;-><init>()V

    throw p1

    :catchall_0
    move-exception p1

    .line 176
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private static getDefaultDatabaseName(Landroid/content/Context;Lio/requery/meta/f;)Ljava/lang/String;
    .locals 1

    .line 144
    invoke-interface {p1}, Lio/requery/meta/f;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 145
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
.method public getConfiguration()Lio/requery/sql/m;
    .locals 2

    .line 181
    iget-object v0, p0, Ldef/bpi;->mapping:Lio/requery/sql/ak;

    if-nez v0, :cond_0

    .line 182
    iget-object v0, p0, Ldef/bpi;->platform:Lio/requery/sql/aq;

    invoke-virtual {p0, v0}, Ldef/bpi;->onCreateMapping(Lio/requery/sql/aq;)Lio/requery/sql/ak;

    move-result-object v0

    iput-object v0, p0, Ldef/bpi;->mapping:Lio/requery/sql/ak;

    .line 184
    :cond_0
    iget-object v0, p0, Ldef/bpi;->mapping:Lio/requery/sql/ak;

    if-eqz v0, :cond_2

    .line 187
    iget-object v0, p0, Ldef/bpi;->configuration:Lio/requery/sql/m;

    if-nez v0, :cond_1

    .line 188
    new-instance v0, Lio/requery/sql/n;

    iget-object v1, p0, Ldef/bpi;->model:Lio/requery/meta/f;

    invoke-direct {v0, p0, v1}, Lio/requery/sql/n;-><init>(Lio/requery/sql/p;Lio/requery/meta/f;)V

    iget-object v1, p0, Ldef/bpi;->mapping:Lio/requery/sql/ak;

    .line 189
    invoke-virtual {v0, v1}, Lio/requery/sql/n;->a(Lio/requery/sql/ak;)Lio/requery/sql/n;

    move-result-object v0

    iget-object v1, p0, Ldef/bpi;->platform:Lio/requery/sql/aq;

    .line 190
    invoke-virtual {v0, v1}, Lio/requery/sql/n;->a(Lio/requery/sql/aq;)Lio/requery/sql/n;

    move-result-object v0

    const/16 v1, 0x3e8

    .line 191
    invoke-virtual {v0, v1}, Lio/requery/sql/n;->qM(I)Lio/requery/sql/n;

    move-result-object v0

    .line 192
    invoke-virtual {p0, v0}, Ldef/bpi;->onConfigure(Lio/requery/sql/n;)V

    .line 193
    invoke-virtual {v0}, Lio/requery/sql/n;->aJY()Lio/requery/sql/m;

    move-result-object v0

    iput-object v0, p0, Ldef/bpi;->configuration:Lio/requery/sql/m;

    .line 195
    :cond_1
    iget-object v0, p0, Ldef/bpi;->configuration:Lio/requery/sql/m;

    return-object v0

    .line 185
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public getConnection()Ljava/sql/Connection;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 228
    monitor-enter p0

    .line 229
    :try_start_0
    iget-object v0, p0, Ldef/bpi;->db:Landroid/database/sqlite/SQLiteDatabase;

    if-nez v0, :cond_0

    .line 230
    invoke-virtual {p0}, Ldef/bpi;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ldef/bpi;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 232
    :cond_0
    iget-boolean v0, p0, Ldef/bpi;->configured:Z

    if-nez v0, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-ge v0, v1, :cond_2

    .line 233
    iget-object v0, p0, Ldef/bpi;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "PRAGMA foreign_keys = ON"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 234
    iget-object v0, p0, Ldef/bpi;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->getPageSize()J

    move-result-wide v0

    const-wide/16 v2, 0x400

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    .line 238
    iget-object v0, p0, Ldef/bpi;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-wide/16 v1, 0x1000

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->setPageSize(J)V

    :cond_1
    const/4 v0, 0x1

    .line 240
    iput-boolean v0, p0, Ldef/bpi;->configured:Z

    .line 242
    :cond_2
    iget-object v0, p0, Ldef/bpi;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-direct {p0, v0}, Ldef/bpi;->getConnection(Landroid/database/sqlite/SQLiteDatabase;)Ljava/sql/Connection;

    move-result-object v0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 243
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public bridge synthetic getReadableDatabase()Ljava/lang/Object;
    .locals 1

    .line 56
    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getWritableDatabase()Ljava/lang/Object;
    .locals 1

    .line 56
    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    return-object v0
.end method

.method public onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1
    .annotation build Landroid/annotation/TargetApi;
        value = 0x10
    .end annotation

    .line 207
    invoke-super {p0, p1}, Landroid/database/sqlite/SQLiteOpenHelper;->onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 208
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->isReadOnly()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 209
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->setForeignKeyConstraintsEnabled(Z)V

    :cond_0
    return-void
.end method

.method protected onConfigure(Lio/requery/sql/n;)V
    .locals 1

    .line 164
    iget-boolean v0, p0, Ldef/bpi;->loggingEnabled:Z

    if-eqz v0, :cond_0

    .line 165
    new-instance v0, Ldef/bos;

    invoke-direct {v0}, Ldef/bos;-><init>()V

    .line 166
    invoke-virtual {p1, v0}, Lio/requery/sql/n;->c(Lio/requery/sql/bj;)Lio/requery/sql/n;

    :cond_0
    return-void
.end method

.method public bridge synthetic onConfigure(Ljava/lang/Object;)V
    .locals 0
    .annotation build Landroid/annotation/TargetApi;
        value = 0x10
    .end annotation

    .line 56
    check-cast p1, Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, p1}, Ldef/bpi;->onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 200
    iput-object p1, p0, Ldef/bpi;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 201
    new-instance p1, Lio/requery/sql/bc;

    invoke-virtual {p0}, Ldef/bpi;->getConfiguration()Lio/requery/sql/m;

    move-result-object v0

    invoke-direct {p1, v0}, Lio/requery/sql/bc;-><init>(Lio/requery/sql/m;)V

    sget-object v0, Lio/requery/sql/TableCreationMode;->CREATE:Lio/requery/sql/TableCreationMode;

    invoke-virtual {p1, v0}, Lio/requery/sql/bc;->a(Lio/requery/sql/TableCreationMode;)V

    return-void
.end method

.method public bridge synthetic onCreate(Ljava/lang/Object;)V
    .locals 0

    .line 56
    check-cast p1, Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, p1}, Ldef/bpi;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method protected onCreateMapping(Lio/requery/sql/aq;)Lio/requery/sql/ak;
    .locals 1

    .line 155
    new-instance v0, Ldef/boq;

    invoke-direct {v0, p1}, Ldef/boq;-><init>(Lio/requery/sql/aq;)V

    return-object v0
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 1

    .line 215
    iput-object p1, p0, Ldef/bpi;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 216
    new-instance p2, Ldef/bpk;

    invoke-virtual {p0}, Ldef/bpi;->getConfiguration()Lio/requery/sql/m;

    move-result-object p3

    new-instance v0, Ldef/bpi$1;

    invoke-direct {v0, p0, p1}, Ldef/bpi$1;-><init>(Ldef/bpi;Landroid/database/sqlite/SQLiteDatabase;)V

    iget-object p1, p0, Ldef/bpi;->mode:Lio/requery/sql/TableCreationMode;

    invoke-direct {p2, p3, v0, p1}, Ldef/bpk;-><init>(Lio/requery/sql/m;Ldef/bts;Lio/requery/sql/TableCreationMode;)V

    .line 223
    invoke-virtual {p2}, Ldef/bpk;->update()V

    return-void
.end method

.method public bridge synthetic onUpgrade(Ljava/lang/Object;II)V
    .locals 0

    .line 56
    check-cast p1, Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, p1, p2, p3}, Ldef/bpi;->onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V

    return-void
.end method

.method public setLoggingEnabled(Z)V
    .locals 0

    .line 135
    iput-boolean p1, p0, Ldef/bpi;->loggingEnabled:Z

    return-void
.end method

.method public setTableCreationMode(Lio/requery/sql/TableCreationMode;)V
    .locals 0

    .line 140
    iput-object p1, p0, Ldef/bpi;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method
