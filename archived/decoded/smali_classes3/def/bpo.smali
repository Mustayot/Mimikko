.class Ldef/bpo;
.super Ldef/bpe;
.source "SqlitePreparedStatement.java"


# instance fields
.field private final dDR:Ldef/bpm;

.field private final dDS:Landroid/database/sqlite/SQLiteStatement;

.field private dDT:Landroid/database/sqlite/SQLiteCursor;


# direct methods
.method constructor <init>(Ldef/bpm;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1, p2, p3}, Ldef/bpe;-><init>(Ldef/bpd;Ljava/lang/String;I)V

    .line 37
    iput-object p1, p0, Ldef/bpo;->dDR:Ldef/bpm;

    .line 38
    invoke-virtual {p1}, Ldef/bpm;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object p1

    iput-object p1, p0, Ldef/bpo;->dDS:Landroid/database/sqlite/SQLiteStatement;

    return-void
.end method


# virtual methods
.method protected bindBlob(I[B)V
    .locals 1

    if-nez p2, :cond_0

    .line 76
    iget-object p2, p0, Ldef/bpo;->dDS:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {p2, p1}, Landroid/database/sqlite/SQLiteStatement;->bindNull(I)V

    .line 77
    iget-object p1, p0, Ldef/bpo;->dDB:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 78
    iget-object p1, p0, Ldef/bpo;->dDB:Ljava/util/List;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 81
    :cond_0
    iget-object v0, p0, Ldef/bpo;->dDS:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v0, p1, p2}, Landroid/database/sqlite/SQLiteStatement;->bindBlob(I[B)V

    .line 82
    iget-object v0, p0, Ldef/bpo;->dDB:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 83
    invoke-virtual {p0, p1, p2}, Ldef/bpo;->g(I[B)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected bindDouble(ID)V
    .locals 1

    .line 67
    iget-object v0, p0, Ldef/bpo;->dDS:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v0, p1, p2, p3}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 68
    iget-object p1, p0, Ldef/bpo;->dDB:Ljava/util/List;

    if-eqz p1, :cond_0

    .line 69
    iget-object p1, p0, Ldef/bpo;->dDB:Ljava/util/List;

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method protected bindLong(IJ)V
    .locals 1

    .line 59
    iget-object v0, p0, Ldef/bpo;->dDS:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v0, p1, p2, p3}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 60
    iget-object p1, p0, Ldef/bpo;->dDB:Ljava/util/List;

    if-eqz p1, :cond_0

    .line 61
    iget-object p1, p0, Ldef/bpo;->dDB:Ljava/util/List;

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

    .line 115
    invoke-virtual {p0}, Ldef/bpo;->aGl()V

    .line 116
    iget-object v0, p0, Ldef/bpo;->dDS:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->clearBindings()V

    .line 117
    iget-object v0, p0, Ldef/bpo;->dDB:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 118
    iget-object v0, p0, Ldef/bpo;->dDB:Ljava/util/List;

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

    .line 90
    invoke-virtual {p0}, Ldef/bpo;->clearParameters()V

    .line 91
    iget-object v0, p0, Ldef/bpo;->dDS:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->close()V

    .line 92
    iget-object v0, p0, Ldef/bpo;->dDT:Landroid/database/sqlite/SQLiteCursor;

    if-eqz v0, :cond_0

    .line 93
    iget-object v0, p0, Ldef/bpo;->dDT:Landroid/database/sqlite/SQLiteCursor;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteCursor;->close()V

    .line 95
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

    .line 124
    invoke-virtual {p0}, Ldef/bpo;->aGl()V

    .line 126
    :try_start_0
    iget-object v0, p0, Ldef/bpo;->dDS:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->execute()V
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 128
    invoke-static {v0}, Ldef/bpm;->a(Landroid/database/SQLException;)V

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

    .line 100
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public executeQuery()Ljava/sql/ResultSet;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 135
    invoke-virtual {p0}, Ldef/bpo;->aGl()V

    const/4 v0, 0x0

    .line 137
    :try_start_0
    invoke-virtual {p0}, Ldef/bpo;->aGj()[Ljava/lang/String;

    move-result-object v1

    .line 138
    iget-object v2, p0, Ldef/bpo;->dDT:Landroid/database/sqlite/SQLiteCursor;

    if-eqz v2, :cond_0

    .line 139
    iget-object v2, p0, Ldef/bpo;->dDT:Landroid/database/sqlite/SQLiteCursor;

    invoke-virtual {v2, v1}, Landroid/database/sqlite/SQLiteCursor;->setSelectionArguments([Ljava/lang/String;)V

    .line 140
    iget-object v2, p0, Ldef/bpo;->dDT:Landroid/database/sqlite/SQLiteCursor;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteCursor;->requery()Z

    move-result v2

    if-nez v2, :cond_0

    .line 141
    iget-object v2, p0, Ldef/bpo;->dDT:Landroid/database/sqlite/SQLiteCursor;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteCursor;->close()V

    .line 142
    iput-object v0, p0, Ldef/bpo;->dDT:Landroid/database/sqlite/SQLiteCursor;

    .line 145
    :cond_0
    iget-object v2, p0, Ldef/bpo;->dDT:Landroid/database/sqlite/SQLiteCursor;

    if-nez v2, :cond_1

    .line 146
    iget-object v2, p0, Ldef/bpo;->dDR:Ldef/bpm;

    invoke-virtual {v2}, Ldef/bpm;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    invoke-virtual {p0}, Ldef/bpo;->getSql()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    check-cast v1, Landroid/database/sqlite/SQLiteCursor;

    iput-object v1, p0, Ldef/bpo;->dDT:Landroid/database/sqlite/SQLiteCursor;

    .line 148
    :cond_1
    new-instance v1, Ldef/bpg;

    iget-object v2, p0, Ldef/bpo;->dDT:Landroid/database/sqlite/SQLiteCursor;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Ldef/bpg;-><init>(Ljava/sql/Statement;Landroid/database/Cursor;Z)V

    iput-object v1, p0, Ldef/bpo;->dDE:Ljava/sql/ResultSet;
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v1

    .line 150
    invoke-static {v1}, Ldef/bpm;->a(Landroid/database/SQLException;)V

    return-object v0
.end method

.method public executeQuery(Ljava/lang/String;)Ljava/sql/ResultSet;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 105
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

    .line 157
    invoke-virtual {p0}, Ldef/bpo;->aGl()V

    .line 158
    iget v0, p0, Ldef/bpo;->dDA:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 160
    :try_start_0
    iget-object v0, p0, Ldef/bpo;->dDS:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J

    move-result-wide v2

    .line 161
    new-instance v0, Ldef/bpl;

    invoke-direct {v0, p0, v2, v3}, Ldef/bpl;-><init>(Ljava/sql/Statement;J)V

    iput-object v0, p0, Ldef/bpo;->dDF:Ljava/sql/ResultSet;

    .line 162
    iput v1, p0, Ldef/bpo;->dDG:I
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 164
    invoke-static {v0}, Ldef/bpm;->a(Landroid/database/SQLException;)V

    goto :goto_0

    .line 168
    :cond_0
    :try_start_1
    iget-object v0, p0, Ldef/bpo;->dDS:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->executeUpdateDelete()I

    move-result v0

    iput v0, p0, Ldef/bpo;->dDG:I
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 170
    invoke-static {v0}, Ldef/bpm;->a(Landroid/database/SQLException;)V

    .line 173
    :goto_0
    iget v0, p0, Ldef/bpo;->dDG:I

    return v0
.end method

.method public executeUpdate(Ljava/lang/String;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 110
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method protected k(ILjava/lang/Object;)V
    .locals 1

    if-nez p2, :cond_0

    .line 44
    iget-object p2, p0, Ldef/bpo;->dDS:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {p2, p1}, Landroid/database/sqlite/SQLiteStatement;->bindNull(I)V

    .line 45
    iget-object p1, p0, Ldef/bpo;->dDB:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 46
    iget-object p1, p0, Ldef/bpo;->dDB:Ljava/util/List;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 49
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 50
    iget-object v0, p0, Ldef/bpo;->dDS:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v0, p1, p2}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 51
    iget-object p1, p0, Ldef/bpo;->dDB:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 52
    iget-object p1, p0, Ldef/bpo;->dDB:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    return-void
.end method
