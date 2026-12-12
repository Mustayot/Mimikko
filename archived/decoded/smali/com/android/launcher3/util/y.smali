.class public abstract Lcom/android/launcher3/util/y;
.super Ljava/lang/Object;
.source "SQLiteCacheHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/util/y$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SQLiteCacheHelper"

.field private static final anc:Z = false


# instance fields
.field private final and:Ljava/lang/String;

.field private final ane:Lcom/android/launcher3/util/y$a;

.field private anf:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    sget-boolean v0, Lcom/android/launcher3/util/y;->anc:Z

    if-eqz v0, :cond_0

    const/4 p2, 0x0

    .line 38
    :cond_0
    iput-object p4, p0, Lcom/android/launcher3/util/y;->and:Ljava/lang/String;

    .line 39
    new-instance p4, Lcom/android/launcher3/util/y$a;

    invoke-direct {p4, p0, p1, p2, p3}, Lcom/android/launcher3/util/y$a;-><init>(Lcom/android/launcher3/util/y;Landroid/content/Context;Ljava/lang/String;I)V

    iput-object p4, p0, Lcom/android/launcher3/util/y;->ane:Lcom/android/launcher3/util/y$a;

    const/4 p1, 0x0

    .line 41
    iput-boolean p1, p0, Lcom/android/launcher3/util/y;->anf:Z

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/util/y;)Ljava/lang/String;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/android/launcher3/util/y;->and:Ljava/lang/String;

    return-object p0
.end method

.method private a(Landroid/database/sqlite/SQLiteFullException;)V
    .locals 2

    const-string v0, "SQLiteCacheHelper"

    const-string v1, "Disk full, all write operations will be ignored"

    .line 123
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x1

    .line 124
    iput-boolean p1, p0, Lcom/android/launcher3/util/y;->anf:Z

    return-void
.end method


# virtual methods
.method public a([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9

    .line 131
    iget-object v0, p0, Lcom/android/launcher3/util/y;->ane:Lcom/android/launcher3/util/y$a;

    invoke-virtual {v0}, Lcom/android/launcher3/util/y$a;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/util/y;->and:Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 2

    .line 48
    iget-boolean v0, p0, Lcom/android/launcher3/util/y;->anf:Z

    if-eqz v0, :cond_0

    return-void

    .line 52
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/util/y;->ane:Lcom/android/launcher3/util/y$a;

    invoke-virtual {v0}, Lcom/android/launcher3/util/y$a;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/util/y;->and:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "SQLiteCacheHelper"

    const-string v0, "Ignoring sqlite exception"

    .line 56
    invoke-static {p2, v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception p1

    .line 54
    invoke-direct {p0, p1}, Lcom/android/launcher3/util/y;->a(Landroid/database/sqlite/SQLiteFullException;)V

    :goto_0
    return-void
.end method

.method public clear()V
    .locals 2

    .line 136
    iget-object v0, p0, Lcom/android/launcher3/util/y;->ane:Lcom/android/launcher3/util/y$a;

    iget-object v1, p0, Lcom/android/launcher3/util/y;->ane:Lcom/android/launcher3/util/y$a;

    invoke-virtual {v1}, Lcom/android/launcher3/util/y$a;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/launcher3/util/y$a;->a(Lcom/android/launcher3/util/y$a;Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method public d(Ljava/util/List;Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_6

    .line 86
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_4

    :cond_0
    const/4 v0, 0x0

    .line 93
    :try_start_0
    iget-object v2, p0, Lcom/android/launcher3/util/y;->ane:Lcom/android/launcher3/util/y$a;

    invoke-virtual {v2}, Lcom/android/launcher3/util/y$a;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 94
    :try_start_1
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 95
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ContentValues;

    const/4 v4, 0x5

    .line 96
    invoke-virtual {v2, p2, v0, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-gez v7, :cond_1

    const/4 v1, 0x0

    :cond_2
    if-eqz v1, :cond_3

    .line 103
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    if-eqz v2, :cond_4

    .line 111
    :try_start_2
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 112
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v0, v2

    goto :goto_0

    :catchall_1
    move-exception p1

    move-object v2, v0

    goto :goto_2

    :catch_1
    move-exception p1

    .line 107
    :goto_0
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_4

    .line 111
    :try_start_4
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 112
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_2
    move-exception p1

    .line 115
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_1
    return-void

    :goto_2
    if-eqz v2, :cond_5

    .line 111
    :try_start_5
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 112
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_3

    :catch_3
    move-exception p2

    .line 115
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 117
    :cond_5
    :goto_3
    throw p1

    :cond_6
    :goto_4
    return-void
.end method

.method public e(Landroid/content/ContentValues;)V
    .locals 4

    .line 64
    iget-boolean v0, p0, Lcom/android/launcher3/util/y;->anf:Z

    if-eqz v0, :cond_0

    return-void

    .line 68
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/util/y;->ane:Lcom/android/launcher3/util/y$a;

    invoke-virtual {v0}, Lcom/android/launcher3/util/y$a;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/util/y;->and:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x5

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "SQLiteCacheHelper"

    const-string v1, "Ignoring sqlite exception"

    .line 73
    invoke-static {v0, v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception p1

    .line 71
    invoke-direct {p0, p1}, Lcom/android/launcher3/util/y;->a(Landroid/database/sqlite/SQLiteFullException;)V

    :goto_0
    return-void
.end method

.method protected abstract f(Landroid/database/sqlite/SQLiteDatabase;)V
.end method
