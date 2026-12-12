.class Ldef/bpu;
.super Ldef/bpf;
.source "SqlitexStatement.java"


# instance fields
.field protected final dDY:Ldef/bpq;


# direct methods
.method constructor <init>(Ldef/bpq;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Ldef/bpf;-><init>(Ldef/bpd;)V

    .line 36
    iput-object p1, p0, Ldef/bpu;->dDY:Ldef/bpq;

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

    .line 43
    :try_start_0
    iget-object v1, p0, Ldef/bpu;->dDY:Ldef/bpq;

    invoke-virtual {v1}, Ldef/bpq;->aGm()Lio/requery/android/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v1, p1}, Lio/requery/android/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Lio/requery/android/database/sqlite/SQLiteStatement;

    move-result-object p1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    .line 45
    :try_start_1
    invoke-virtual {p1}, Lio/requery/android/database/sqlite/SQLiteStatement;->executeInsert()J

    move-result-wide v1

    .line 46
    new-instance p2, Ldef/bpl;

    invoke-direct {p2, p0, v1, v2}, Ldef/bpl;-><init>(Ljava/sql/Statement;J)V

    iput-object p2, p0, Ldef/bpu;->dDF:Ljava/sql/ResultSet;
    :try_end_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    .line 55
    invoke-virtual {p1}, Lio/requery/android/database/sqlite/SQLiteStatement;->close()V

    :cond_0
    return v0

    :catchall_0
    move-exception p2

    goto :goto_2

    :catch_0
    move-exception p2

    move-object v0, p1

    goto :goto_0

    .line 49
    :cond_1
    :try_start_2
    invoke-virtual {p1}, Lio/requery/android/database/sqlite/SQLiteStatement;->execute()V
    :try_end_2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_2

    .line 55
    invoke-virtual {p1}, Lio/requery/android/database/sqlite/SQLiteStatement;->close()V

    goto :goto_1

    :catchall_1
    move-exception p2

    move-object p1, v0

    goto :goto_2

    :catch_1
    move-exception p2

    .line 52
    :goto_0
    :try_start_3
    invoke-static {p2}, Ldef/bpq;->a(Landroid/database/SQLException;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_2

    .line 55
    invoke-virtual {v0}, Lio/requery/android/database/sqlite/SQLiteStatement;->close()V

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return p1

    :goto_2
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lio/requery/android/database/sqlite/SQLiteStatement;->close()V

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

    .line 65
    :try_start_0
    iget-object v1, p0, Ldef/bpu;->dDY:Ldef/bpq;

    invoke-virtual {v1}, Ldef/bpq;->aGm()Lio/requery/android/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lio/requery/android/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/Object;)Landroid/database/Cursor;

    move-result-object p1

    .line 66
    new-instance v1, Ldef/bpg;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, v2}, Ldef/bpg;-><init>(Ljava/sql/Statement;Landroid/database/Cursor;Z)V

    iput-object v1, p0, Ldef/bpu;->dDE:Ljava/sql/ResultSet;
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p1

    .line 68
    invoke-static {p1}, Ldef/bpq;->a(Landroid/database/SQLException;)V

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

    .line 77
    :try_start_0
    iget-object v1, p0, Ldef/bpu;->dDY:Ldef/bpq;

    invoke-virtual {v1}, Ldef/bpq;->aGm()Lio/requery/android/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v1, p1}, Lio/requery/android/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Lio/requery/android/database/sqlite/SQLiteStatement;

    move-result-object p1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 79
    :try_start_1
    invoke-virtual {p1}, Lio/requery/android/database/sqlite/SQLiteStatement;->executeInsert()J

    move-result-wide v1

    .line 80
    new-instance p2, Ldef/bpl;

    invoke-direct {p2, p0, v1, v2}, Ldef/bpl;-><init>(Ljava/sql/Statement;J)V

    iput-object p2, p0, Ldef/bpu;->dDF:Ljava/sql/ResultSet;

    .line 81
    iput v0, p0, Ldef/bpu;->dDG:I

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_3

    :catch_0
    move-exception p2

    move-object v0, p1

    goto :goto_1

    .line 83
    :cond_0
    invoke-virtual {p1}, Lio/requery/android/database/sqlite/SQLiteStatement;->executeUpdateDelete()I

    move-result p2

    iput p2, p0, Ldef/bpu;->dDG:I
    :try_end_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    if-eqz p1, :cond_1

    .line 89
    invoke-virtual {p1}, Lio/requery/android/database/sqlite/SQLiteStatement;->close()V

    goto :goto_2

    :catchall_1
    move-exception p2

    move-object p1, v0

    goto :goto_3

    :catch_1
    move-exception p2

    .line 86
    :goto_1
    :try_start_2
    invoke-static {p2}, Ldef/bpq;->a(Landroid/database/SQLException;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_1

    .line 89
    invoke-virtual {v0}, Lio/requery/android/database/sqlite/SQLiteStatement;->close()V

    .line 92
    :cond_1
    :goto_2
    iget p1, p0, Ldef/bpu;->dDG:I

    return p1

    :goto_3
    if-eqz p1, :cond_2

    .line 89
    invoke-virtual {p1}, Lio/requery/android/database/sqlite/SQLiteStatement;->close()V

    :cond_2
    throw p2
.end method
