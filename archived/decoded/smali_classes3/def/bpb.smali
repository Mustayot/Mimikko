.class Ldef/bpb;
.super Ldef/bpe;
.source "SqlCipherPreparedStatement.java"


# instance fields
.field private final dDq:Ldef/boy;

.field private final dDr:Lnet/sqlcipher/database/SQLiteStatement;

.field private dDs:Landroid/database/Cursor;


# direct methods
.method constructor <init>(Ldef/boy;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 40
    invoke-direct {p0, p1, p2, p3}, Ldef/bpe;-><init>(Ldef/bpd;Ljava/lang/String;I)V

    .line 41
    iput-object p1, p0, Ldef/bpb;->dDq:Ldef/boy;

    .line 42
    invoke-virtual {p1}, Ldef/boy;->aGf()Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object p1

    invoke-virtual {p1, p2}, Lnet/sqlcipher/database/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Lnet/sqlcipher/database/SQLiteStatement;

    move-result-object p1

    iput-object p1, p0, Ldef/bpb;->dDr:Lnet/sqlcipher/database/SQLiteStatement;

    return-void
.end method


# virtual methods
.method protected bindBlob(I[B)V
    .locals 1

    if-nez p2, :cond_0

    .line 80
    iget-object p2, p0, Ldef/bpb;->dDr:Lnet/sqlcipher/database/SQLiteStatement;

    invoke-virtual {p2, p1}, Lnet/sqlcipher/database/SQLiteStatement;->bindNull(I)V

    .line 81
    iget-object p1, p0, Ldef/bpb;->dDB:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 82
    iget-object p1, p0, Ldef/bpb;->dDB:Ljava/util/List;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 85
    :cond_0
    iget-object v0, p0, Ldef/bpb;->dDr:Lnet/sqlcipher/database/SQLiteStatement;

    invoke-virtual {v0, p1, p2}, Lnet/sqlcipher/database/SQLiteStatement;->bindBlob(I[B)V

    .line 86
    iget-object v0, p0, Ldef/bpb;->dDB:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 87
    invoke-virtual {p0, p1, p2}, Ldef/bpb;->g(I[B)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected bindDouble(ID)V
    .locals 1

    .line 71
    iget-object v0, p0, Ldef/bpb;->dDr:Lnet/sqlcipher/database/SQLiteStatement;

    invoke-virtual {v0, p1, p2, p3}, Lnet/sqlcipher/database/SQLiteStatement;->bindDouble(ID)V

    .line 72
    iget-object p1, p0, Ldef/bpb;->dDB:Ljava/util/List;

    if-eqz p1, :cond_0

    .line 73
    iget-object p1, p0, Ldef/bpb;->dDB:Ljava/util/List;

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method protected bindLong(IJ)V
    .locals 1

    .line 63
    iget-object v0, p0, Ldef/bpb;->dDr:Lnet/sqlcipher/database/SQLiteStatement;

    invoke-virtual {v0, p1, p2, p3}, Lnet/sqlcipher/database/SQLiteStatement;->bindLong(IJ)V

    .line 64
    iget-object p1, p0, Ldef/bpb;->dDB:Ljava/util/List;

    if-eqz p1, :cond_0

    .line 65
    iget-object p1, p0, Ldef/bpb;->dDB:Ljava/util/List;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public clearParameters()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 119
    iget-object v0, p0, Ldef/bpb;->dDr:Lnet/sqlcipher/database/SQLiteStatement;

    invoke-virtual {v0}, Lnet/sqlcipher/database/SQLiteStatement;->clearBindings()V

    .line 120
    iget-object v0, p0, Ldef/bpb;->dDB:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 121
    iget-object v0, p0, Ldef/bpb;->dDB:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_0
    return-void
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 94
    invoke-virtual {p0}, Ldef/bpb;->clearParameters()V

    .line 95
    iget-object v0, p0, Ldef/bpb;->dDr:Lnet/sqlcipher/database/SQLiteStatement;

    invoke-virtual {v0}, Lnet/sqlcipher/database/SQLiteStatement;->close()V

    .line 96
    iget-object v0, p0, Ldef/bpb;->dDs:Landroid/database/Cursor;

    if-eqz v0, :cond_0

    .line 97
    iget-object v0, p0, Ldef/bpb;->dDs:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 99
    :cond_0
    invoke-super {p0}, Ldef/bpe;->close()V

    return-void
.end method

.method public execute()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 128
    :try_start_0
    iget-object v0, p0, Ldef/bpb;->dDr:Lnet/sqlcipher/database/SQLiteStatement;

    invoke-virtual {v0}, Lnet/sqlcipher/database/SQLiteStatement;->execute()V
    :try_end_0
    .catch Lnet/sqlcipher/database/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 130
    invoke-static {v0}, Ldef/boy;->a(Lnet/sqlcipher/database/SQLiteException;)V

    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public execute(Ljava/lang/String;I)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 104
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public executeQuery()Ljava/sql/ResultSet;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 138
    :try_start_0
    invoke-virtual {p0}, Ldef/bpb;->aGj()[Ljava/lang/String;

    move-result-object v0

    .line 139
    iget-object v1, p0, Ldef/bpb;->dDq:Ldef/boy;

    invoke-virtual {v1}, Ldef/boy;->aGf()Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {p0}, Ldef/bpb;->getSql()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lnet/sqlcipher/database/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Lnet/sqlcipher/Cursor;

    move-result-object v0

    iput-object v0, p0, Ldef/bpb;->dDs:Landroid/database/Cursor;

    .line 140
    new-instance v0, Ldef/bpg;

    iget-object v1, p0, Ldef/bpb;->dDs:Landroid/database/Cursor;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Ldef/bpg;-><init>(Ljava/sql/Statement;Landroid/database/Cursor;Z)V

    iput-object v0, p0, Ldef/bpb;->dDE:Ljava/sql/ResultSet;
    :try_end_0
    .catch Lnet/sqlcipher/database/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 142
    invoke-static {v0}, Ldef/boy;->a(Lnet/sqlcipher/database/SQLiteException;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public executeQuery(Ljava/lang/String;)Ljava/sql/ResultSet;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 109
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public executeUpdate()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 149
    iget v0, p0, Ldef/bpb;->dDA:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 151
    :try_start_0
    iget-object v0, p0, Ldef/bpb;->dDr:Lnet/sqlcipher/database/SQLiteStatement;

    invoke-virtual {v0}, Lnet/sqlcipher/database/SQLiteStatement;->executeInsert()J

    move-result-wide v2

    .line 152
    new-instance v0, Ldef/bpl;

    invoke-direct {v0, p0, v2, v3}, Ldef/bpl;-><init>(Ljava/sql/Statement;J)V

    iput-object v0, p0, Ldef/bpb;->dDF:Ljava/sql/ResultSet;

    .line 153
    iput v1, p0, Ldef/bpb;->dDG:I
    :try_end_0
    .catch Lnet/sqlcipher/database/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 155
    invoke-static {v0}, Ldef/boy;->a(Lnet/sqlcipher/database/SQLiteException;)V

    goto :goto_0

    .line 159
    :cond_0
    :try_start_1
    iget-object v0, p0, Ldef/bpb;->dDr:Lnet/sqlcipher/database/SQLiteStatement;

    invoke-virtual {v0}, Lnet/sqlcipher/database/SQLiteStatement;->executeUpdateDelete()I

    move-result v0

    iput v0, p0, Ldef/bpb;->dDG:I
    :try_end_1
    .catch Lnet/sqlcipher/database/SQLiteException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 161
    invoke-static {v0}, Ldef/boy;->a(Lnet/sqlcipher/database/SQLiteException;)V

    .line 164
    :goto_0
    iget v0, p0, Ldef/bpb;->dDG:I

    return v0
.end method

.method public executeUpdate(Ljava/lang/String;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 114
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method protected k(ILjava/lang/Object;)V
    .locals 1

    if-nez p2, :cond_0

    .line 48
    iget-object p2, p0, Ldef/bpb;->dDr:Lnet/sqlcipher/database/SQLiteStatement;

    invoke-virtual {p2, p1}, Lnet/sqlcipher/database/SQLiteStatement;->bindNull(I)V

    .line 49
    iget-object p1, p0, Ldef/bpb;->dDB:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 50
    iget-object p1, p0, Ldef/bpb;->dDB:Ljava/util/List;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 53
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 54
    iget-object v0, p0, Ldef/bpb;->dDr:Lnet/sqlcipher/database/SQLiteStatement;

    invoke-virtual {v0, p1, p2}, Lnet/sqlcipher/database/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 55
    iget-object p1, p0, Ldef/bpb;->dDB:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 56
    iget-object p1, p0, Ldef/bpb;->dDB:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    return-void
.end method
