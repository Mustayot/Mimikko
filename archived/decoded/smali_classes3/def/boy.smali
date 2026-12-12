.class Ldef/boy;
.super Ldef/bpd;
.source "SqlCipherConnection.java"


# instance fields
.field private final dDj:Lnet/sqlcipher/database/SQLiteDatabase;

.field private final dDk:Ldef/bpa;

.field private dDl:Z


# direct methods
.method constructor <init>(Lnet/sqlcipher/database/SQLiteDatabase;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ldef/bpd;-><init>()V

    if-eqz p1, :cond_0

    .line 47
    iput-object p1, p0, Ldef/boy;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    const/4 p1, 0x1

    .line 48
    iput-boolean p1, p0, Ldef/boy;->dDt:Z

    .line 49
    new-instance p1, Ldef/bpa;

    invoke-direct {p1, p0}, Ldef/bpa;-><init>(Ldef/bpd;)V

    iput-object p1, p0, Ldef/boy;->dDk:Ldef/bpa;

    return-void

    .line 45
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "null db"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static a(Lnet/sqlcipher/database/SQLiteException;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 53
    instance-of v0, p0, Lnet/sqlcipher/database/SQLiteConstraintException;

    if-eqz v0, :cond_0

    .line 54
    new-instance v0, Ljava/sql/SQLIntegrityConstraintViolationException;

    invoke-direct {v0, p0}, Ljava/sql/SQLIntegrityConstraintViolationException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 56
    :cond_0
    new-instance v0, Ljava/sql/SQLException;

    invoke-direct {v0, p0}, Ljava/sql/SQLException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method aGf()Lnet/sqlcipher/database/SQLiteDatabase;
    .locals 1

    .line 60
    iget-object v0, p0, Ldef/boy;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    return-object v0
.end method

.method protected aGg()V
    .locals 1

    .line 65
    iget-boolean v0, p0, Ldef/boy;->dDt:Z

    if-nez v0, :cond_0

    .line 66
    iget-object v0, p0, Ldef/boy;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-virtual {v0}, Lnet/sqlcipher/database/SQLiteDatabase;->inTransaction()Z

    move-result v0

    if-nez v0, :cond_0

    .line 67
    iget-object v0, p0, Ldef/boy;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-virtual {v0}, Lnet/sqlcipher/database/SQLiteDatabase;->beginTransaction()V

    const/4 v0, 0x1

    .line 68
    iput-boolean v0, p0, Ldef/boy;->dDl:Z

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

    .line 84
    iget-boolean v0, p0, Ldef/boy;->dDt:Z

    if-nez v0, :cond_1

    .line 87
    iget-object v0, p0, Ldef/boy;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-virtual {v0}, Lnet/sqlcipher/database/SQLiteDatabase;->inTransaction()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Ldef/boy;->dDl:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 89
    :try_start_0
    iget-object v1, p0, Ldef/boy;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-virtual {v1}, Lnet/sqlcipher/database/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    iget-object v1, p0, Ldef/boy;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-virtual {v1}, Lnet/sqlcipher/database/SQLiteDatabase;->endTransaction()V

    .line 94
    iput-boolean v0, p0, Ldef/boy;->dDl:Z

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 91
    :try_start_1
    new-instance v2, Ljava/sql/SQLException;

    invoke-direct {v2, v1}, Ljava/sql/SQLException;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 93
    :goto_0
    iget-object v2, p0, Ldef/boy;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-virtual {v2}, Lnet/sqlcipher/database/SQLiteDatabase;->endTransaction()V

    .line 94
    iput-boolean v0, p0, Ldef/boy;->dDl:Z

    throw v1

    :cond_0
    :goto_1
    return-void

    .line 85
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

    .line 101
    new-instance v0, Ldef/bpc;

    invoke-direct {v0, p0}, Ldef/bpc;-><init>(Ldef/boy;)V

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

    .line 107
    invoke-virtual {p0, p1, p2, v0}, Ldef/boy;->createStatement(III)Ljava/sql/Statement;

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

    .line 117
    new-instance p1, Ldef/bpc;

    invoke-direct {p1, p0}, Ldef/bpc;-><init>(Ldef/boy;)V

    return-object p1

    .line 115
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

    .line 76
    :try_start_0
    iget-object v0, p0, Ldef/boy;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-virtual {v0, p1}, Lnet/sqlcipher/database/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catch Lnet/sqlcipher/database/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 78
    invoke-static {p1}, Ldef/boy;->a(Lnet/sqlcipher/database/SQLiteException;)V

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

    .line 122
    iget-object v0, p0, Ldef/boy;->dDk:Ldef/bpa;

    return-object v0
.end method

.method public isClosed()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 127
    iget-object v0, p0, Ldef/boy;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-virtual {v0}, Lnet/sqlcipher/database/SQLiteDatabase;->isOpen()Z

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

    .line 132
    iget-object v0, p0, Ldef/boy;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-virtual {v0}, Lnet/sqlcipher/database/SQLiteDatabase;->isReadOnly()Z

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

    .line 138
    new-instance v0, Ldef/bpb;

    invoke-direct {v0, p0, p1, p2}, Ldef/bpb;-><init>(Ldef/boy;Ljava/lang/String;I)V

    return-object v0
.end method

.method public prepareStatement(Ljava/lang/String;III)Ljava/sql/PreparedStatement;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 146
    new-instance p2, Ldef/bpb;

    const/4 p3, 0x2

    invoke-direct {p2, p0, p1, p3}, Ldef/bpb;-><init>(Ldef/boy;Ljava/lang/String;I)V

    return-object p2
.end method

.method public prepareStatement(Ljava/lang/String;[Ljava/lang/String;)Ljava/sql/PreparedStatement;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 152
    new-instance p2, Ldef/bpb;

    const/4 v0, 0x1

    invoke-direct {p2, p0, p1, v0}, Ldef/bpb;-><init>(Ldef/boy;Ljava/lang/String;I)V

    return-object p2
.end method

.method public rollback()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 157
    iget-boolean v0, p0, Ldef/boy;->dDt:Z

    if-nez v0, :cond_0

    .line 160
    iget-object v0, p0, Ldef/boy;->dDj:Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-virtual {v0}, Lnet/sqlcipher/database/SQLiteDatabase;->endTransaction()V

    return-void

    .line 158
    :cond_0
    new-instance v0, Ljava/sql/SQLException;

    const-string v1, "commit called while in autoCommit mode"

    invoke-direct {v0, v1}, Ljava/sql/SQLException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
