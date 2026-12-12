.class Ldef/bpc;
.super Ldef/bpf;
.source "SqlCipherStatement.java"


# instance fields
.field protected final dDq:Ldef/boy;


# direct methods
.method constructor <init>(Ldef/boy;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Ldef/bpf;-><init>(Ldef/bpd;)V

    .line 41
    iput-object p1, p0, Ldef/bpc;->dDq:Ldef/boy;

    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/String;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 48
    :try_start_0
    iget-object v1, p0, Ldef/bpc;->dDq:Ldef/boy;

    invoke-virtual {v1}, Ldef/boy;->aGf()Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v1, p1}, Lnet/sqlcipher/database/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Lnet/sqlcipher/database/SQLiteStatement;

    move-result-object p1
    :try_end_0
    .catch Lnet/sqlcipher/database/SQLiteException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    .line 50
    :try_start_1
    invoke-virtual {p1}, Lnet/sqlcipher/database/SQLiteStatement;->executeInsert()J

    move-result-wide v1

    .line 51
    new-instance p2, Ldef/bpl;

    invoke-direct {p2, p0, v1, v2}, Ldef/bpl;-><init>(Ljava/sql/Statement;J)V

    iput-object p2, p0, Ldef/bpc;->dDF:Ljava/sql/ResultSet;
    :try_end_1
    .catch Lnet/sqlcipher/database/SQLiteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    .line 60
    invoke-virtual {p1}, Lnet/sqlcipher/database/SQLiteStatement;->close()V

    :cond_0
    return v0

    :catchall_0
    move-exception p2

    goto :goto_2

    :catch_0
    move-exception p2

    move-object v0, p1

    goto :goto_0

    .line 54
    :cond_1
    :try_start_2
    invoke-virtual {p1}, Lnet/sqlcipher/database/SQLiteStatement;->execute()V
    :try_end_2
    .catch Lnet/sqlcipher/database/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_2

    .line 60
    invoke-virtual {p1}, Lnet/sqlcipher/database/SQLiteStatement;->close()V

    goto :goto_1

    :catchall_1
    move-exception p2

    move-object p1, v0

    goto :goto_2

    :catch_1
    move-exception p2

    .line 57
    :goto_0
    :try_start_3
    invoke-static {p2}, Ldef/boy;->a(Lnet/sqlcipher/database/SQLiteException;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_2

    .line 60
    invoke-virtual {v0}, Lnet/sqlcipher/database/SQLiteStatement;->close()V

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return p1

    :goto_2
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lnet/sqlcipher/database/SQLiteStatement;->close()V

    :cond_3
    throw p2
.end method

.method public executeQuery(Ljava/lang/String;)Ljava/sql/ResultSet;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 70
    :try_start_0
    iget-object v1, p0, Ldef/bpc;->dDq:Ldef/boy;

    invoke-virtual {v1}, Ldef/boy;->aGf()Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lnet/sqlcipher/database/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Lnet/sqlcipher/Cursor;

    move-result-object p1

    .line 71
    new-instance v1, Ldef/bpg;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, v2}, Ldef/bpg;-><init>(Ljava/sql/Statement;Landroid/database/Cursor;Z)V

    iput-object v1, p0, Ldef/bpc;->dDE:Ljava/sql/ResultSet;
    :try_end_0
    .catch Lnet/sqlcipher/database/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p1

    .line 73
    invoke-static {p1}, Ldef/boy;->a(Lnet/sqlcipher/database/SQLiteException;)V

    return-object v0
.end method

.method public executeUpdate(Ljava/lang/String;I)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 82
    :try_start_0
    iget-object v1, p0, Ldef/bpc;->dDq:Ldef/boy;

    invoke-virtual {v1}, Ldef/boy;->aGf()Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v1, p1}, Lnet/sqlcipher/database/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Lnet/sqlcipher/database/SQLiteStatement;

    move-result-object p1
    :try_end_0
    .catch Lnet/sqlcipher/database/SQLiteException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    .line 84
    :try_start_1
    invoke-virtual {p1}, Lnet/sqlcipher/database/SQLiteStatement;->executeInsert()J

    move-result-wide v1

    .line 85
    new-instance p2, Ldef/bpl;

    invoke-direct {p2, p0, v1, v2}, Ldef/bpl;-><init>(Ljava/sql/Statement;J)V

    iput-object p2, p0, Ldef/bpc;->dDF:Ljava/sql/ResultSet;
    :try_end_1
    .catch Lnet/sqlcipher/database/SQLiteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    .line 94
    invoke-virtual {p1}, Lnet/sqlcipher/database/SQLiteStatement;->close()V

    :cond_0
    return v0

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_0
    move-exception p2

    move-object v0, p1

    goto :goto_0

    .line 88
    :cond_1
    :try_start_2
    invoke-virtual {p1}, Lnet/sqlcipher/database/SQLiteStatement;->executeUpdateDelete()I

    move-result p2

    iput p2, p0, Ldef/bpc;->dDG:I
    :try_end_2
    .catch Lnet/sqlcipher/database/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_2

    .line 94
    invoke-virtual {p1}, Lnet/sqlcipher/database/SQLiteStatement;->close()V

    :cond_2
    return p2

    :catchall_1
    move-exception p2

    move-object p1, v0

    goto :goto_1

    :catch_1
    move-exception p2

    .line 91
    :goto_0
    :try_start_3
    invoke-static {p2}, Ldef/boy;->a(Lnet/sqlcipher/database/SQLiteException;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_3

    .line 94
    invoke-virtual {v0}, Lnet/sqlcipher/database/SQLiteStatement;->close()V

    :cond_3
    const/4 p1, 0x0

    return p1

    :goto_1
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lnet/sqlcipher/database/SQLiteStatement;->close()V

    :cond_4
    throw p2
.end method
