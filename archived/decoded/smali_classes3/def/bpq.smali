.class Ldef/bpq;
.super Ldef/bpd;
.source "SqlitexConnection.java"


# instance fields
.field private final dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

.field private final dDV:Ldef/bps;

.field private dDl:Z


# direct methods
.method constructor <init>(Lio/requery/android/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ldef/bpd;-><init>()V

    .line 37
    iput-object p1, p0, Ldef/bpq;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    const/4 p1, 0x1

    .line 38
    iput-boolean p1, p0, Ldef/bpq;->dDt:Z

    .line 39
    new-instance p1, Ldef/bps;

    invoke-direct {p1, p0}, Ldef/bps;-><init>(Ldef/bpd;)V

    iput-object p1, p0, Ldef/bpq;->dDV:Ldef/bps;

    return-void
.end method


# virtual methods
.method protected aGg()V
    .locals 1

    .line 48
    iget-boolean v0, p0, Ldef/bpq;->dDt:Z

    if-nez v0, :cond_0

    .line 49
    iget-object v0, p0, Ldef/bpq;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Lio/requery/android/database/sqlite/SQLiteDatabase;->inTransaction()Z

    move-result v0

    if-nez v0, :cond_0

    .line 50
    iget-object v0, p0, Ldef/bpq;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Lio/requery/android/database/sqlite/SQLiteDatabase;->beginTransaction()V

    const/4 v0, 0x1

    .line 51
    iput-boolean v0, p0, Ldef/bpq;->dDl:Z

    :cond_0
    return-void
.end method

.method aGm()Lio/requery/android/database/sqlite/SQLiteDatabase;
    .locals 1

    .line 43
    iget-object v0, p0, Ldef/bpq;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    return-object v0
.end method

.method public commit()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 67
    iget-boolean v0, p0, Ldef/bpq;->dDt:Z

    if-nez v0, :cond_1

    .line 70
    iget-object v0, p0, Ldef/bpq;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Lio/requery/android/database/sqlite/SQLiteDatabase;->inTransaction()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Ldef/bpq;->dDl:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 72
    :try_start_0
    iget-object v1, p0, Ldef/bpq;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1}, Lio/requery/android/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    iget-object v1, p0, Ldef/bpq;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1}, Lio/requery/android/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 77
    iput-boolean v0, p0, Ldef/bpq;->dDl:Z

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 74
    :try_start_1
    new-instance v2, Ljava/sql/SQLException;

    invoke-direct {v2, v1}, Ljava/sql/SQLException;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 76
    :goto_0
    iget-object v2, p0, Ldef/bpq;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-virtual {v2}, Lio/requery/android/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 77
    iput-boolean v0, p0, Ldef/bpq;->dDl:Z

    throw v1

    :cond_0
    :goto_1
    return-void

    .line 68
    :cond_1
    new-instance v0, Ljava/sql/SQLException;

    const-string v1, "commit called while in autoCommit mode"

    invoke-direct {v0, v1}, Ljava/sql/SQLException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public createStatement()Ljava/sql/Statement;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 84
    new-instance v0, Ldef/bpu;

    invoke-direct {v0, p0}, Ldef/bpu;-><init>(Ldef/bpq;)V

    return-object v0
.end method

.method public createStatement(II)Ljava/sql/Statement;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 90
    invoke-virtual {p0, p1, p2, v0}, Ldef/bpq;->createStatement(III)Ljava/sql/Statement;

    move-result-object p1

    return-object p1
.end method

.method public createStatement(III)Ljava/sql/Statement;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    const/16 p1, 0x3f0

    if-eq p2, p1, :cond_0

    .line 100
    new-instance p1, Ldef/bpu;

    invoke-direct {p1, p0}, Ldef/bpu;-><init>(Ldef/bpq;)V

    return-object p1

    .line 98
    :cond_0
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    const-string p2, "CONCUR_UPDATABLE not supported"

    invoke-direct {p1, p2}, Ljava/sql/SQLFeatureNotSupportedException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected execSQL(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 59
    :try_start_0
    iget-object v0, p0, Ldef/bpq;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0, p1}, Lio/requery/android/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 61
    invoke-static {p1}, Ldef/bpq;->a(Landroid/database/SQLException;)V

    :goto_0
    return-void
.end method

.method public getMetaData()Ljava/sql/DatabaseMetaData;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 105
    iget-object v0, p0, Ldef/bpq;->dDV:Ldef/bps;

    return-object v0
.end method

.method public isClosed()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 110
    iget-object v0, p0, Ldef/bpq;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Lio/requery/android/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public isReadOnly()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 115
    iget-object v0, p0, Ldef/bpq;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Lio/requery/android/database/sqlite/SQLiteDatabase;->isReadOnly()Z

    move-result v0

    return v0
.end method

.method public prepareStatement(Ljava/lang/String;I)Ljava/sql/PreparedStatement;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 121
    new-instance v0, Ldef/bpt;

    invoke-direct {v0, p0, p1, p2}, Ldef/bpt;-><init>(Ldef/bpq;Ljava/lang/String;I)V

    return-object v0
.end method

.method public prepareStatement(Ljava/lang/String;III)Ljava/sql/PreparedStatement;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 129
    new-instance p2, Ldef/bpt;

    const/4 p3, 0x2

    invoke-direct {p2, p0, p1, p3}, Ldef/bpt;-><init>(Ldef/bpq;Ljava/lang/String;I)V

    return-object p2
.end method

.method public prepareStatement(Ljava/lang/String;[Ljava/lang/String;)Ljava/sql/PreparedStatement;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 135
    new-instance p2, Ldef/bpt;

    const/4 v0, 0x1

    invoke-direct {p2, p0, p1, v0}, Ldef/bpt;-><init>(Ldef/bpq;Ljava/lang/String;I)V

    return-object p2
.end method

.method public rollback()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 140
    iget-boolean v0, p0, Ldef/bpq;->dDt:Z

    if-nez v0, :cond_0

    .line 143
    iget-object v0, p0, Ldef/bpq;->dDU:Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Lio/requery/android/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    .line 141
    :cond_0
    new-instance v0, Ljava/sql/SQLException;

    const-string v1, "commit called while in autoCommit mode"

    invoke-direct {v0, v1}, Ljava/sql/SQLException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
