.class Ldef/bpt;
.super Ldef/bpe;
.source "SqlitexPreparedStatement.java"


# instance fields
.field private final dDY:Ldef/bpq;

.field private final dDZ:Lio/requery/android/database/sqlite/SQLiteStatement;

.field private dDs:Landroid/database/Cursor;


# direct methods
.method constructor <init>(Ldef/bpq;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2, p3}, Ldef/bpe;-><init>(Ldef/bpd;Ljava/lang/String;I)V

    .line 38
    iput-object p1, p0, Ldef/bpt;->dDY:Ldef/bpq;

    .line 39
    invoke-virtual {p1}, Ldef/bpq;->aGm()Lio/requery/android/database/sqlite/SQLiteDatabase;

    move-result-object p1

    invoke-virtual {p1, p2}, Lio/requery/android/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Lio/requery/android/database/sqlite/SQLiteStatement;

    move-result-object p1

    iput-object p1, p0, Ldef/bpt;->dDZ:Lio/requery/android/database/sqlite/SQLiteStatement;

    return-void
.end method


# virtual methods
.method protected bindBlob(I[B)V
    .locals 1

    if-nez p2, :cond_0

    .line 77
    iget-object p2, p0, Ldef/bpt;->dDZ:Lio/requery/android/database/sqlite/SQLiteStatement;

    invoke-virtual {p2, p1}, Lio/requery/android/database/sqlite/SQLiteStatement;->bindNull(I)V

    .line 78
    iget-object p1, p0, Ldef/bpt;->dDB:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 79
    iget-object p1, p0, Ldef/bpt;->dDB:Ljava/util/List;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 82
    :cond_0
    iget-object v0, p0, Ldef/bpt;->dDZ:Lio/requery/android/database/sqlite/SQLiteStatement;

    invoke-virtual {v0, p1, p2}, Lio/requery/android/database/sqlite/SQLiteStatement;->bindBlob(I[B)V

    .line 83
    iget-object v0, p0, Ldef/bpt;->dDB:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 84
    invoke-virtual {p0, p1, p2}, Ldef/bpt;->g(I[B)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected bindDouble(ID)V
    .locals 1

    .line 68
    iget-object v0, p0, Ldef/bpt;->dDZ:Lio/requery/android/database/sqlite/SQLiteStatement;

    invoke-virtual {v0, p1, p2, p3}, Lio/requery/android/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 69
    iget-object p1, p0, Ldef/bpt;->dDB:Ljava/util/List;

    if-eqz p1, :cond_0

    .line 70
    iget-object p1, p0, Ldef/bpt;->dDB:Ljava/util/List;

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method protected bindLong(IJ)V
    .locals 1

    .line 60
    iget-object v0, p0, Ldef/bpt;->dDZ:Lio/requery/android/database/sqlite/SQLiteStatement;

    invoke-virtual {v0, p1, p2, p3}, Lio/requery/android/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 61
    iget-object p1, p0, Ldef/bpt;->dDB:Ljava/util/List;

    if-eqz p1, :cond_0

    .line 62
    iget-object p1, p0, Ldef/bpt;->dDB:Ljava/util/List;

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

    .line 116
    iget-object v0, p0, Ldef/bpt;->dDZ:Lio/requery/android/database/sqlite/SQLiteStatement;

    invoke-virtual {v0}, Lio/requery/android/database/sqlite/SQLiteStatement;->clearBindings()V

    .line 117
    iget-object v0, p0, Ldef/bpt;->dDB:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 118
    iget-object v0, p0, Ldef/bpt;->dDB:Ljava/util/List;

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

    .line 91
    invoke-virtual {p0}, Ldef/bpt;->clearParameters()V

    .line 92
    iget-object v0, p0, Ldef/bpt;->dDZ:Lio/requery/android/database/sqlite/SQLiteStatement;

    invoke-virtual {v0}, Lio/requery/android/database/sqlite/SQLiteStatement;->close()V

    .line 93
    iget-object v0, p0, Ldef/bpt;->dDs:Landroid/database/Cursor;

    if-eqz v0, :cond_0

    .line 94
    iget-object v0, p0, Ldef/bpt;->dDs:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 96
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

    .line 125
    :try_start_0
    iget-object v0, p0, Ldef/bpt;->dDZ:Lio/requery/android/database/sqlite/SQLiteStatement;

    invoke-virtual {v0}, Lio/requery/android/database/sqlite/SQLiteStatement;->execute()V
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 127
    invoke-static {v0}, Ldef/bpq;->a(Landroid/database/SQLException;)V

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

    .line 101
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

    .line 135
    :try_start_0
    invoke-virtual {p0}, Ldef/bpt;->aGj()[Ljava/lang/String;

    move-result-object v0

    .line 136
    iget-object v1, p0, Ldef/bpt;->dDY:Ldef/bpq;

    invoke-virtual {v1}, Ldef/bpq;->aGm()Lio/requery/android/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {p0}, Ldef/bpt;->getSql()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lio/requery/android/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/Object;)Landroid/database/Cursor;

    move-result-object v0

    iput-object v0, p0, Ldef/bpt;->dDs:Landroid/database/Cursor;

    .line 137
    new-instance v0, Ldef/bpg;

    iget-object v1, p0, Ldef/bpt;->dDs:Landroid/database/Cursor;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Ldef/bpg;-><init>(Ljava/sql/Statement;Landroid/database/Cursor;Z)V

    iput-object v0, p0, Ldef/bpt;->dDE:Ljava/sql/ResultSet;
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 139
    invoke-static {v0}, Ldef/bpq;->a(Landroid/database/SQLException;)V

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

    .line 106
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

    .line 146
    iget v0, p0, Ldef/bpt;->dDA:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 148
    :try_start_0
    iget-object v0, p0, Ldef/bpt;->dDZ:Lio/requery/android/database/sqlite/SQLiteStatement;

    invoke-virtual {v0}, Lio/requery/android/database/sqlite/SQLiteStatement;->executeInsert()J

    move-result-wide v2

    .line 149
    new-instance v0, Ldef/bpl;

    invoke-direct {v0, p0, v2, v3}, Ldef/bpl;-><init>(Ljava/sql/Statement;J)V

    iput-object v0, p0, Ldef/bpt;->dDF:Ljava/sql/ResultSet;

    .line 150
    iput v1, p0, Ldef/bpt;->dDG:I
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 152
    invoke-static {v0}, Ldef/bpq;->a(Landroid/database/SQLException;)V

    goto :goto_0

    .line 156
    :cond_0
    :try_start_1
    iget-object v0, p0, Ldef/bpt;->dDZ:Lio/requery/android/database/sqlite/SQLiteStatement;

    invoke-virtual {v0}, Lio/requery/android/database/sqlite/SQLiteStatement;->executeUpdateDelete()I

    move-result v0

    iput v0, p0, Ldef/bpt;->dDG:I
    :try_end_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 158
    invoke-static {v0}, Ldef/bpq;->a(Landroid/database/SQLException;)V

    .line 161
    :goto_0
    iget v0, p0, Ldef/bpt;->dDG:I

    return v0
.end method

.method public executeUpdate(Ljava/lang/String;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 111
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method protected k(ILjava/lang/Object;)V
    .locals 1

    if-nez p2, :cond_0

    .line 45
    iget-object p2, p0, Ldef/bpt;->dDZ:Lio/requery/android/database/sqlite/SQLiteStatement;

    invoke-virtual {p2, p1}, Lio/requery/android/database/sqlite/SQLiteStatement;->bindNull(I)V

    .line 46
    iget-object p1, p0, Ldef/bpt;->dDB:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 47
    iget-object p1, p0, Ldef/bpt;->dDB:Ljava/util/List;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 50
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 51
    iget-object v0, p0, Ldef/bpt;->dDZ:Lio/requery/android/database/sqlite/SQLiteStatement;

    invoke-virtual {v0, p1, p2}, Lio/requery/android/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 52
    iget-object p1, p0, Ldef/bpt;->dDB:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 53
    iget-object p1, p0, Ldef/bpt;->dDB:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    return-void
.end method
