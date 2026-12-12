.class Ldef/bpp;
.super Ldef/bpf;
.source "SqliteStatement.java"


# instance fields
.field protected final dDR:Ldef/bpm;


# direct methods
.method constructor <init>(Ldef/bpm;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Ldef/bpf;-><init>(Ldef/bpd;)V

    .line 37
    iput-object p1, p0, Ldef/bpp;->dDR:Ldef/bpm;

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

    .line 44
    :try_start_0
    iget-object v1, p0, Ldef/bpp;->dDR:Ldef/bpm;

    invoke-virtual {v1}, Ldef/bpm;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object p1
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    .line 46
    :try_start_1
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J

    move-result-wide v1

    .line 47
    new-instance p2, Ldef/bpl;

    invoke-direct {p2, p0, v1, v2}, Ldef/bpl;-><init>(Ljava/sql/Statement;J)V

    iput-object p2, p0, Ldef/bpp;->dDF:Ljava/sql/ResultSet;
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    .line 56
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->close()V

    :cond_0
    return v0

    :catchall_0
    move-exception p2

    goto :goto_2

    :catch_0
    move-exception p2

    move-object v0, p1

    goto :goto_0

    .line 50
    :cond_1
    :try_start_2
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->execute()V
    :try_end_2
    .catch Landroid/database/SQLException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_2

    .line 56
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->close()V

    goto :goto_1

    :catchall_1
    move-exception p2

    move-object p1, v0

    goto :goto_2

    :catch_1
    move-exception p2

    .line 53
    :goto_0
    :try_start_3
    invoke-static {p2}, Ldef/bpm;->a(Landroid/database/SQLException;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_2

    .line 56
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->close()V

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return p1

    :goto_2
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->close()V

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

    .line 64
    invoke-virtual {p0}, Ldef/bpp;->aGl()V

    const/4 v0, 0x0

    .line 67
    :try_start_0
    iget-object v1, p0, Ldef/bpp;->dDR:Ldef/bpm;

    invoke-virtual {v1}, Ldef/bpm;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 68
    new-instance v1, Ldef/bpg;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, v2}, Ldef/bpg;-><init>(Ljava/sql/Statement;Landroid/database/Cursor;Z)V

    iput-object v1, p0, Ldef/bpp;->dDE:Ljava/sql/ResultSet;
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p1

    .line 70
    invoke-static {p1}, Ldef/bpm;->a(Landroid/database/SQLException;)V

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

    .line 79
    :try_start_0
    iget-object v1, p0, Ldef/bpp;->dDR:Ldef/bpm;

    invoke-virtual {v1}, Ldef/bpm;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object p1
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 81
    :try_start_1
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J

    move-result-wide v1

    .line 82
    new-instance p2, Ldef/bpl;

    invoke-direct {p2, p0, v1, v2}, Ldef/bpl;-><init>(Ljava/sql/Statement;J)V

    iput-object p2, p0, Ldef/bpp;->dDF:Ljava/sql/ResultSet;

    .line 83
    iput v0, p0, Ldef/bpp;->dDG:I

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_3

    :catch_0
    move-exception p2

    move-object v0, p1

    goto :goto_1

    .line 85
    :cond_0
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->executeUpdateDelete()I

    move-result p2

    iput p2, p0, Ldef/bpp;->dDG:I
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    if-eqz p1, :cond_1

    .line 91
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->close()V

    goto :goto_2

    :catchall_1
    move-exception p2

    move-object p1, v0

    goto :goto_3

    :catch_1
    move-exception p2

    .line 88
    :goto_1
    :try_start_2
    invoke-static {p2}, Ldef/bpm;->a(Landroid/database/SQLException;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_1

    .line 91
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->close()V

    .line 94
    :cond_1
    :goto_2
    iget p1, p0, Ldef/bpp;->dDG:I

    return p1

    :goto_3
    if-eqz p1, :cond_2

    .line 91
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->close()V

    :cond_2
    throw p2
.end method
