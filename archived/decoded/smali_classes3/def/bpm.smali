.class Ldef/bpm;
.super Ldef/bpd;
.source "SqliteConnection.java"


# instance fields
.field private final dDO:Ldef/bpn;

.field private dDl:Z

.field private final db:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method constructor <init>(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ldef/bpd;-><init>()V

    if-eqz p1, :cond_0

    .line 43
    iput-object p1, p0, Ldef/bpm;->db:Landroid/database/sqlite/SQLiteDatabase;

    const/4 p1, 0x1

    .line 44
    iput-boolean p1, p0, Ldef/bpm;->dDt:Z

    .line 45
    new-instance p1, Ldef/bpn;

    invoke-direct {p1, p0}, Ldef/bpn;-><init>(Ldef/bpd;)V

    iput-object p1, p0, Ldef/bpm;->dDO:Ldef/bpn;

    return-void

    .line 41
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "null db"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method protected aGg()V
    .locals 1

    .line 54
    iget-boolean v0, p0, Ldef/bpm;->dDt:Z

    if-nez v0, :cond_0

    .line 55
    iget-object v0, p0, Ldef/bpm;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->inTransaction()Z

    move-result v0

    if-nez v0, :cond_0

    .line 56
    iget-object v0, p0, Ldef/bpm;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransactionNonExclusive()V

    const/4 v0, 0x1

    .line 57
    iput-boolean v0, p0, Ldef/bpm;->dDl:Z

    :cond_0
    return-void
.end method

.method public commit()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 73
    iget-boolean v0, p0, Ldef/bpm;->dDt:Z

    if-nez v0, :cond_1

    .line 76
    iget-object v0, p0, Ldef/bpm;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->inTransaction()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Ldef/bpm;->dDl:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 78
    :try_start_0
    iget-object v1, p0, Ldef/bpm;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    iget-object v1, p0, Ldef/bpm;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 83
    iput-boolean v0, p0, Ldef/bpm;->dDl:Z

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 80
    :try_start_1
    new-instance v2, Ljava/sql/SQLException;

    invoke-direct {v2, v1}, Ljava/sql/SQLException;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 82
    :goto_0
    iget-object v2, p0, Ldef/bpm;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 83
    iput-boolean v0, p0, Ldef/bpm;->dDl:Z

    throw v1

    :cond_0
    :goto_1
    return-void

    .line 74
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

    .line 90
    new-instance v0, Ldef/bpp;

    invoke-direct {v0, p0}, Ldef/bpp;-><init>(Ldef/bpm;)V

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

    .line 96
    invoke-virtual {p0, p1, p2, v0}, Ldef/bpm;->createStatement(III)Ljava/sql/Statement;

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

    .line 106
    new-instance p1, Ldef/bpp;

    invoke-direct {p1, p0}, Ldef/bpp;-><init>(Ldef/bpm;)V

    return-object p1

    .line 104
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

    .line 65
    :try_start_0
    iget-object v0, p0, Ldef/bpm;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0, p1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 67
    invoke-static {p1}, Ldef/bpm;->a(Landroid/database/SQLException;)V

    :goto_0
    return-void
.end method

.method getDatabase()Landroid/database/sqlite/SQLiteDatabase;
    .locals 1

    .line 49
    iget-object v0, p0, Ldef/bpm;->db:Landroid/database/sqlite/SQLiteDatabase;

    return-object v0
.end method

.method public getMetaData()Ljava/sql/DatabaseMetaData;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 111
    iget-object v0, p0, Ldef/bpm;->dDO:Ldef/bpn;

    return-object v0
.end method

.method public isClosed()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 116
    iget-object v0, p0, Ldef/bpm;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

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

    .line 121
    iget-object v0, p0, Ldef/bpm;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isReadOnly()Z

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

    .line 127
    new-instance v0, Ldef/bpo;

    invoke-direct {v0, p0, p1, p2}, Ldef/bpo;-><init>(Ldef/bpm;Ljava/lang/String;I)V

    return-object v0
.end method

.method public prepareStatement(Ljava/lang/String;III)Ljava/sql/PreparedStatement;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    const/16 p2, 0x3f0

    if-eq p3, p2, :cond_0

    .line 138
    new-instance p2, Ldef/bpo;

    const/4 p3, 0x2

    invoke-direct {p2, p0, p1, p3}, Ldef/bpo;-><init>(Ldef/bpm;Ljava/lang/String;I)V

    return-object p2

    .line 136
    :cond_0
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    const-string p2, "CONCUR_UPDATABLE not supported"

    invoke-direct {p1, p2}, Ljava/sql/SQLFeatureNotSupportedException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public prepareStatement(Ljava/lang/String;[Ljava/lang/String;)Ljava/sql/PreparedStatement;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 144
    array-length p2, p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 147
    new-instance p2, Ldef/bpo;

    invoke-direct {p2, p0, p1, v0}, Ldef/bpo;-><init>(Ldef/bpm;Ljava/lang/String;I)V

    return-object p2

    .line 145
    :cond_0
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public rollback()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 152
    iget-boolean v0, p0, Ldef/bpm;->dDt:Z

    if-nez v0, :cond_0

    .line 155
    iget-object v0, p0, Ldef/bpm;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    .line 153
    :cond_0
    new-instance v0, Ljava/sql/SQLException;

    const-string v1, "commit called while in autoCommit mode"

    invoke-direct {v0, v1}, Ljava/sql/SQLException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
