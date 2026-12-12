.class public Lcom/android/launcher3/LauncherProvider$b;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "LauncherProvider.java"

# interfaces
.implements Lcom/android/launcher3/f$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/LauncherProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final Du:Landroid/os/Handler;

.field private Dv:J

.field private Dw:J

.field private final mContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 1

    const-string v0, "launcher.db"

    .line 621
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/LauncherProvider$b;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;)V

    const-string p1, "favorites"

    .line 625
    invoke-direct {p0, p1}, Lcom/android/launcher3/LauncherProvider$b;->aA(Ljava/lang/String;)Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    const-string p1, "workspaceScreens"

    invoke-direct {p0, p1}, Lcom/android/launcher3/LauncherProvider$b;->aA(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    const-string p1, "LauncherProvider"

    const-string v0, "Tables are missing after onCreate has been called. Trying to recreate"

    .line 626
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 628
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/LauncherProvider$b;->a(Landroid/database/sqlite/SQLiteDatabase;Z)V

    .line 629
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/LauncherProvider$b;->b(Landroid/database/sqlite/SQLiteDatabase;Z)V

    :cond_1
    const-string p1, "app_hide"

    .line 634
    invoke-direct {p0, p1}, Lcom/android/launcher3/LauncherProvider$b;->aA(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 635
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/LauncherProvider$b;->c(Landroid/database/sqlite/SQLiteDatabase;Z)V

    .line 639
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider$b;->lo()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;)V
    .locals 3

    .line 647
    new-instance v0, Lcom/android/launcher3/util/s;

    invoke-direct {v0, p1}, Lcom/android/launcher3/util/s;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    const/16 v2, 0x1b

    invoke-direct {p0, v0, p3, v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    const-wide/16 v0, -0x1

    .line 617
    iput-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dv:J

    .line 618
    iput-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    .line 648
    iput-object p1, p0, Lcom/android/launcher3/LauncherProvider$b;->mContext:Landroid/content/Context;

    .line 649
    iput-object p2, p0, Lcom/android/launcher3/LauncherProvider$b;->Du:Landroid/os/Handler;

    return-void
.end method

.method private a(Landroid/database/sqlite/SQLiteDatabase;Z)V
    .locals 2

    .line 719
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider$b;->lq()J

    move-result-wide v0

    invoke-static {p1, v0, v1, p2}, Lcom/android/launcher3/al$d;->a(Landroid/database/sqlite/SQLiteDatabase;JZ)V

    return-void
.end method

.method private a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;J)Z
    .locals 4

    .line 1095
    :try_start_0
    new-instance v0, Ldef/hh$a;

    invoke-direct {v0, p1}, Ldef/hh$a;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v1, 0x0

    .line 1096
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ALTER TABLE favorites ADD COLUMN "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " INTEGER NOT NULL DEFAULT "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ";"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 1098
    invoke-virtual {v0}, Ldef/hh$a;->commit()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1099
    :try_start_2
    invoke-virtual {v0}, Ldef/hh$a;->close()V
    :try_end_2
    .catch Landroid/database/SQLException; {:try_start_2 .. :try_end_2} :catch_2

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 1095
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz v1, :cond_0

    .line 1099
    :try_start_4
    invoke-virtual {v0}, Ldef/hh$a;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Landroid/database/SQLException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_1
    move-exception p2

    :try_start_5
    invoke-virtual {v1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Ldef/hh$a;->close()V

    :goto_1
    throw p1
    :try_end_5
    .catch Landroid/database/SQLException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception p1

    const-string p2, "LauncherProvider"

    .line 1100
    invoke-virtual {p1}, Landroid/database/SQLException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    return p1
.end method

.method private aA(Ljava/lang/String;)Z
    .locals 13

    .line 664
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider$b;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v2, "sqlite_master"

    const-string v1, "tbl_name"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "tbl_name = ?"

    const/4 v11, 0x1

    new-array v5, v11, [Ljava/lang/String;

    const/4 v12, 0x0

    aput-object p1, v5, v12

    const/4 v1, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v0 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(ZLjava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p1

    .line 669
    :try_start_0
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v11, 0x0

    .line 671
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return v11

    :catchall_0
    move-exception v0

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 672
    throw v0
.end method

.method private b(Landroid/database/sqlite/SQLiteDatabase;Z)V
    .locals 2

    if-eqz p2, :cond_0

    const-string p2, " IF NOT EXISTS "

    goto :goto_0

    :cond_0
    const-string p2, ""

    .line 724
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CREATE TABLE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "workspaceScreens"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " ("

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "_id"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " INTEGER PRIMARY KEY,"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "screenRank"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " INTEGER,"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "modified"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " INTEGER NOT NULL DEFAULT 0);"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method private c(Landroid/database/sqlite/SQLiteDatabase;Z)V
    .locals 2

    if-eqz p2, :cond_0

    const-string p2, " IF NOT EXISTS "

    goto :goto_0

    :cond_0
    const-string p2, ""

    .line 735
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CREATE TABLE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "app_hide"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " ("

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "componentName"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " TEXT NOT NULL, "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "profileId"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " INTEGER NOT NULL, "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "is_hide"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " INTEGER NOT NULL DEFAULT 0, PRIMARY KEY ("

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "componentName"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "profileId"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ") );"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method private g(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    const-string v0, "DELETE FROM favorites WHERE screen NOT IN (SELECT _id FROM workspaceScreens) AND container = -100"

    .line 756
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "DELETE FROM favorites WHERE container <> -100 AND container <> -101 AND container NOT IN (SELECT _id FROM favorites WHERE itemType = 2)"

    .line 773
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method private m(Landroid/database/sqlite/SQLiteDatabase;)Z
    .locals 3

    const-string v0, "profileId"

    .line 1091
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider$b;->lq()J

    move-result-wide v1

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/android/launcher3/LauncherProvider$b;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;J)Z

    move-result p1

    return p1
.end method

.method private n(Landroid/database/sqlite/SQLiteDatabase;)J
    .locals 2

    const-string v0, "favorites"

    .line 1139
    invoke-static {p1, v0}, Lcom/android/launcher3/LauncherProvider;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method private o(Landroid/database/sqlite/SQLiteDatabase;)J
    .locals 2

    const-string v0, "workspaceScreens"

    .line 1160
    invoke-static {p1, v0}, Lcom/android/launcher3/LauncherProvider;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method


# virtual methods
.method a(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/launcher3/f;)I
    .locals 8

    .line 1164
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1166
    invoke-virtual {p2, p1, v0}, Lcom/android/launcher3/f;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/ArrayList;)I

    move-result p2

    .line 1169
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 1171
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 1172
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 1173
    invoke-virtual {v1}, Landroid/content/ContentValues;->clear()V

    const-string v4, "_id"

    .line 1174
    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v3, "screenRank"

    .line 1175
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "workspaceScreens"

    const/4 v4, 0x0

    .line 1176
    invoke-static {p0, p1, v3, v4, v1}, Lcom/android/launcher3/LauncherProvider;->a(Lcom/android/launcher3/LauncherProvider$b;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-ltz v7, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1177
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Failed initialize screen tablefrom default layout"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1184
    :cond_1
    invoke-direct {p0, p1}, Lcom/android/launcher3/LauncherProvider$b;->n(Landroid/database/sqlite/SQLiteDatabase;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dv:J

    .line 1185
    invoke-direct {p0, p1}, Lcom/android/launcher3/LauncherProvider$b;->o(Landroid/database/sqlite/SQLiteDatabase;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    return p2
.end method

.method public a(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)J
    .locals 2

    const-string v0, "favorites"

    const/4 v1, 0x0

    .line 1126
    invoke-static {p0, p1, v0, v1, p2}, Lcom/android/launcher3/LauncherProvider;->a(Lcom/android/launcher3/LauncherProvider$b;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1

    return-wide p1
.end method

.method public b(Ljava/lang/String;Landroid/content/ContentValues;)V
    .locals 2

    const-string v0, "_id"

    .line 1130
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-string p2, "workspaceScreens"

    .line 1131
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1132
    iget-wide p1, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    goto :goto_0

    .line 1134
    :cond_0
    iget-wide p1, p0, Lcom/android/launcher3/LauncherProvider$b;->Dv:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/launcher3/LauncherProvider$b;->Dv:J

    :goto_0
    return-void
.end method

.method d(Landroid/database/sqlite/SQLiteDatabase;Z)Z
    .locals 11

    const/4 v0, 0x0

    .line 1062
    :try_start_0
    new-instance v1, Ldef/hh$a;

    invoke-direct {v1, p1}, Ldef/hh$a;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    :try_start_1
    const-string p2, "ALTER TABLE favorites ADD COLUMN rank INTEGER NOT NULL DEFAULT 0;"

    .line 1065
    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_0
    move-exception p1

    move-object v2, p1

    goto :goto_2

    :cond_0
    :goto_0
    const-string p2, "SELECT container, MAX(cellX) FROM favorites WHERE container IN (SELECT _id FROM favorites WHERE itemType = ?) GROUP BY container;"

    const/4 v3, 0x1

    .line 1069
    new-array v4, v3, [Ljava/lang/String;

    const/4 v5, 0x2

    .line 1072
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v0

    .line 1069
    invoke-virtual {p1, p2, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2

    .line 1074
    :goto_1
    invoke-interface {p2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "UPDATE favorites SET rank=cellX+(cellY*?) WHERE container=? AND cellX IS NOT NULL AND cellY IS NOT NULL;"

    .line 1075
    new-array v6, v5, [Ljava/lang/Object;

    .line 1077
    invoke-interface {p2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    const-wide/16 v9, 0x1

    add-long/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aput-object v7, v6, v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aput-object v7, v6, v3

    .line 1075
    invoke-virtual {p1, v4, v6}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    .line 1080
    :cond_1
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    .line 1081
    invoke-virtual {v1}, Ldef/hh$a;->commit()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1082
    :try_start_2
    invoke-virtual {v1}, Ldef/hh$a;->close()V
    :try_end_2
    .catch Landroid/database/SQLException; {:try_start_2 .. :try_end_2} :catch_2

    return v3

    .line 1062
    :goto_2
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_3
    if-eqz v2, :cond_2

    .line 1082
    :try_start_4
    invoke-virtual {v1}, Ldef/hh$a;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Landroid/database/SQLException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_4

    :catch_1
    move-exception p2

    :try_start_5
    invoke-virtual {v2, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_4

    :cond_2
    invoke-virtual {v1}, Ldef/hh$a;->close()V

    :goto_4
    throw p1
    :try_end_5
    .catch Landroid/database/SQLException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception p1

    const-string p2, "LauncherProvider"

    .line 1084
    invoke-virtual {p1}, Landroid/database/SQLException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public gS()J
    .locals 5

    .line 1113
    iget-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dv:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    .line 1116
    iget-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dv:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dv:J

    .line 1117
    iget-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dv:J

    return-wide v0

    .line 1114
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Error: max item id was not initialized"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected h(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 6

    .line 808
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider$b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object v0

    .line 809
    invoke-virtual {v0}, Lcom/android/launcher3/compat/s;->getUserProfiles()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    .line 810
    invoke-virtual {v0, v2}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v2

    .line 811
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "update favorites set intent = replace(intent, \';l.profile="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ";\', \';\') where itemType = 0;"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 813
    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public i(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 3

    .line 934
    new-instance v0, Ldef/hh$a;

    invoke-direct {v0, p1}, Ldef/hh$a;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "DROP TABLE IF EXISTS favorites"

    .line 935
    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v2, "DROP TABLE IF EXISTS workspaceScreens"

    .line 936
    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 937
    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherProvider$b;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 938
    invoke-virtual {v0}, Ldef/hh$a;->commit()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 939
    invoke-virtual {v0}, Ldef/hh$a;->close()V

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 934
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    if-eqz v1, :cond_0

    .line 939
    :try_start_2
    invoke-virtual {v0}, Ldef/hh$a;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Ldef/hh$a;->close()V

    :goto_1
    throw p1
.end method

.method public j(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 11
    .annotation build Landroid/annotation/TargetApi;
        value = 0x1a
    .end annotation

    .line 949
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider$b;->lr()Landroid/appwidget/AppWidgetHost;

    move-result-object v0

    .line 954
    :try_start_0
    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->getAppWidgetIds()[I

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/IncompatibleClassChangeError; {:try_start_0 .. :try_end_0} :catch_4

    .line 959
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    :try_start_1
    const-string v4, "favorites"

    const-string v3, "appWidgetId"

    .line 960
    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v5

    const-string v6, "itemType=4"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v3, p1

    invoke-virtual/range {v3 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_3

    const/4 v3, 0x0

    .line 963
    :goto_0
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    .line 964
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 966
    :try_start_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Landroid/database/SQLException; {:try_start_3 .. :try_end_3} :catch_3

    .line 970
    :cond_1
    array-length p1, v1

    :goto_1
    if-ge v5, p1, :cond_3

    aget v3, v1, v5

    .line 971
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    :try_start_4
    const-string v4, "LauncherProvider"

    .line 973
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Deleting invalid widget "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Ldef/hc;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 974
    invoke-virtual {v0, v3}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    return-void

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    move-object v3, v0

    .line 960
    :try_start_5
    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :goto_2
    if-eqz p1, :cond_5

    if-eqz v3, :cond_4

    .line 966
    :try_start_6
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_2
    .catch Landroid/database/SQLException; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_3

    :catch_2
    move-exception p1

    :try_start_7
    invoke-virtual {v3, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_4
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_5
    :goto_3
    throw v0
    :try_end_7
    .catch Landroid/database/SQLException; {:try_start_7 .. :try_end_7} :catch_3

    :catch_3
    move-exception p1

    const-string v0, "LauncherProvider"

    const-string v1, "Error getting widgets list"

    .line 967
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catch_4
    move-exception p1

    const-string v0, "LauncherProvider"

    const-string v1, "getAppWidgetIds not supported"

    .line 956
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method k(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 11

    .line 987
    :try_start_0
    new-instance v0, Ldef/hh$a;

    invoke-direct {v0, p1}, Ldef/hh$a;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_7

    const/4 v1, 0x0

    :try_start_1
    const-string v3, "favorites"

    const-string v2, "_id"

    const-string v4, "intent"

    .line 989
    filled-new-array {v2, v4}, [Ljava/lang/String;

    move-result-object v4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "itemType=1 AND profileId="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 992
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider$b;->lq()J

    move-result-wide v5

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, p1

    .line 989
    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_5
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    const-string v3, "UPDATE favorites SET itemType=0 WHERE _id=?"

    .line 994
    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    const-string v3, "_id"

    .line 997
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    const-string v4, "intent"

    .line 998
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 1000
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1001
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/4 v6, 0x0

    .line 1004
    :try_start_4
    invoke-static {v5, v6}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v5
    :try_end_4
    .catch Ljava/net/URISyntaxException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1010
    :try_start_5
    invoke-static {v5}, Lcom/android/launcher3/bf;->e(Landroid/content/Intent;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_0

    .line 1014
    :cond_0
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    const/4 v7, 0x1

    .line 1015
    invoke-virtual {p1, v7, v5, v6}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 1016
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->executeUpdateDelete()I

    goto :goto_0

    :catch_0
    move-exception v5

    const-string v6, "LauncherProvider"

    const-string v7, "Unable to parse intent"

    .line 1006
    invoke-static {v6, v7, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 1018
    :cond_1
    invoke-virtual {v0}, Ldef/hh$a;->commit()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz p1, :cond_2

    .line 1019
    :try_start_6
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->close()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :cond_2
    if-eqz v2, :cond_3

    :try_start_7
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_5
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :cond_3
    :try_start_8
    invoke-virtual {v0}, Ldef/hh$a;->close()V
    :try_end_8
    .catch Landroid/database/SQLException; {:try_start_8 .. :try_end_8} :catch_7

    goto :goto_7

    :catchall_0
    move-exception v3

    move-object v4, v1

    goto :goto_1

    :catch_1
    move-exception v3

    .line 987
    :try_start_9
    throw v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :catchall_1
    move-exception v4

    move-object v10, v4

    move-object v4, v3

    move-object v3, v10

    :goto_1
    if-eqz p1, :cond_5

    if-eqz v4, :cond_4

    .line 1019
    :try_start_a
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->close()V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    goto :goto_2

    :catch_2
    move-exception p1

    :try_start_b
    invoke-virtual {v4, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_4
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->close()V

    :cond_5
    :goto_2
    throw v3
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    :catchall_2
    move-exception p1

    move-object v3, v1

    goto :goto_3

    :catch_3
    move-exception p1

    .line 987
    :try_start_c
    throw p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    :catchall_3
    move-exception v3

    move-object v10, v3

    move-object v3, p1

    move-object p1, v10

    :goto_3
    if-eqz v2, :cond_7

    if-eqz v3, :cond_6

    .line 1019
    :try_start_d
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_d} :catch_4
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    goto :goto_4

    :catch_4
    move-exception v2

    :try_start_e
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_4

    :cond_6
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_7
    :goto_4
    throw p1
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_e} :catch_5
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    :catchall_4
    move-exception p1

    goto :goto_5

    :catch_5
    move-exception p1

    move-object v1, p1

    .line 987
    :try_start_f
    throw v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    :goto_5
    if-eqz v1, :cond_8

    .line 1019
    :try_start_10
    invoke-virtual {v0}, Ldef/hh$a;->close()V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_10} :catch_6
    .catch Landroid/database/SQLException; {:try_start_10 .. :try_end_10} :catch_7

    goto :goto_6

    :catch_6
    move-exception v0

    :try_start_11
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_6

    :cond_8
    invoke-virtual {v0}, Ldef/hh$a;->close()V

    :goto_6
    throw p1
    :try_end_11
    .catch Landroid/database/SQLException; {:try_start_11 .. :try_end_11} :catch_7

    :catch_7
    move-exception p1

    const-string v0, "LauncherProvider"

    const-string v1, "Error deduping shortcuts"

    .line 1020
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_7
    return-void
.end method

.method public l(Landroid/database/sqlite/SQLiteDatabase;)Z
    .locals 12

    const/4 v0, 0x0

    .line 1028
    :try_start_0
    new-instance v1, Ldef/hh$a;

    invoke-direct {v1, p1}, Ldef/hh$a;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_4

    const/4 v2, 0x0

    :try_start_1
    const-string v4, "workspaceScreens"

    const-string v3, "_id"

    .line 1031
    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v10, "screenRank"

    move-object v3, p1

    invoke-virtual/range {v3 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1036
    :try_start_2
    new-instance v4, Ljava/util/ArrayList;

    new-instance v5, Ljava/util/LinkedHashSet;

    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1037
    invoke-static {v3, v0, v5}, Ldef/hh;->a(Landroid/database/Cursor;ILjava/util/Collection;)Ljava/util/Collection;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v3, :cond_0

    .line 1038
    :try_start_3
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_0
    const-string v3, "DROP TABLE IF EXISTS workspaceScreens"

    .line 1039
    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 1040
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/LauncherProvider$b;->b(Landroid/database/sqlite/SQLiteDatabase;Z)V

    .line 1043
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_1

    .line 1045
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    const-string v7, "_id"

    .line 1046
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v7, "screenRank"

    .line 1047
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1048
    invoke-static {v6}, Lcom/android/launcher3/LauncherProvider;->c(Landroid/content/ContentValues;)V

    const-string v7, "workspaceScreens"

    .line 1049
    invoke-virtual {p1, v7, v2, v6}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1051
    :cond_1
    invoke-virtual {v1}, Ldef/hh$a;->commit()V

    .line 1052
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    const-wide/16 v3, 0x0

    goto :goto_1

    :cond_2
    invoke-static {v4}, Ljava/util/Collections;->max(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    :goto_1
    iput-wide v3, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 1053
    :try_start_4
    invoke-virtual {v1}, Ldef/hh$a;->close()V
    :try_end_4
    .catch Landroid/database/SQLException; {:try_start_4 .. :try_end_4} :catch_4

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    move-object v4, v2

    goto :goto_2

    :catch_0
    move-exception p1

    .line 1031
    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v4

    move-object v11, v4

    move-object v4, p1

    move-object p1, v11

    :goto_2
    if-eqz v3, :cond_4

    if-eqz v4, :cond_3

    .line 1038
    :try_start_6
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_3

    :catch_1
    move-exception v3

    :try_start_7
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_3
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_4
    :goto_3
    throw p1
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p1

    goto :goto_4

    :catch_2
    move-exception p1

    move-object v2, p1

    .line 1028
    :try_start_8
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :goto_4
    if-eqz v2, :cond_5

    .line 1053
    :try_start_9
    invoke-virtual {v1}, Ldef/hh$a;->close()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_3
    .catch Landroid/database/SQLException; {:try_start_9 .. :try_end_9} :catch_4

    goto :goto_5

    :catch_3
    move-exception v1

    :try_start_a
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_5

    :cond_5
    invoke-virtual {v1}, Ldef/hh$a;->close()V

    :goto_5
    throw p1
    :try_end_a
    .catch Landroid/database/SQLException; {:try_start_a .. :try_end_a} :catch_4

    :catch_4
    move-exception p1

    const-string v1, "LauncherProvider"

    .line 1055
    invoke-virtual {p1}, Landroid/database/SQLException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method protected lo()V
    .locals 5

    .line 655
    iget-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dv:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 656
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/launcher3/LauncherProvider$b;->n(Landroid/database/sqlite/SQLiteDatabase;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dv:J

    .line 658
    :cond_0
    iget-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    .line 659
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/launcher3/LauncherProvider$b;->o(Landroid/database/sqlite/SQLiteDatabase;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    :cond_1
    return-void
.end method

.method protected lp()V
    .locals 3

    .line 699
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Du:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 700
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider$b;->lr()Landroid/appwidget/AppWidgetHost;

    move-result-object v0

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->deleteHost()V

    .line 701
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Du:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 706
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider$b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "EMPTY_DATABASE_CREATED"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 709
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/LauncherProvider$b;->mContext:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/android/launcher3/util/q;->a(Ljava/util/List;Landroid/content/Context;)V

    return-void
.end method

.method public lq()J
    .locals 2

    .line 714
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider$b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object v0

    .line 715
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    .line 714
    invoke-virtual {v0, v1}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v0

    return-wide v0
.end method

.method public lr()Landroid/appwidget/AppWidgetHost;
    .locals 2

    .line 1121
    new-instance v0, Lcom/android/launcher3/ae;

    iget-object v1, p0, Lcom/android/launcher3/LauncherProvider$b;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/launcher3/ae;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public ls()J
    .locals 7

    .line 1148
    iget-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    .line 1151
    iget-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    .line 1152
    iget-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    const-wide/16 v4, 0x3e9

    cmp-long v6, v0, v4

    if-nez v6, :cond_0

    .line 1154
    iget-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    .line 1156
    :cond_0
    iget-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    return-wide v0

    .line 1149
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Error: max screen id was not initialized"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 2

    const-wide/16 v0, 0x1

    .line 679
    iput-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dv:J

    const-wide/16 v0, 0x0

    .line 680
    iput-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    const/4 v0, 0x1

    .line 682
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/LauncherProvider$b;->a(Landroid/database/sqlite/SQLiteDatabase;Z)V

    .line 683
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/LauncherProvider$b;->b(Landroid/database/sqlite/SQLiteDatabase;Z)V

    .line 686
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/LauncherProvider$b;->c(Landroid/database/sqlite/SQLiteDatabase;Z)V

    .line 690
    invoke-direct {p0, p1}, Lcom/android/launcher3/LauncherProvider$b;->n(Landroid/database/sqlite/SQLiteDatabase;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dv:J

    .line 691
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider$b;->lp()V

    return-void
.end method

.method public onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 4

    .line 921
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider$b;->mContext:Landroid/content/Context;

    const-string v1, "downgrade_schema.json"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/model/e;->e(Ljava/io/File;)Lcom/android/launcher3/model/e;

    move-result-object v0

    .line 922
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/launcher3/model/e;->onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "LauncherProvider"

    .line 924
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to downgrade from: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " to "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ". Wiping databse."

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 926
    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherProvider$b;->i(Landroid/database/sqlite/SQLiteDatabase;)V

    :goto_0
    return-void
.end method

.method public onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 4

    .line 778
    invoke-super {p0, p1}, Landroid/database/sqlite/SQLiteOpenHelper;->onOpen(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 780
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider$b;->mContext:Landroid/content/Context;

    const-string v1, "downgrade_schema.json"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 781
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 782
    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherProvider$b;->h(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 784
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/LauncherProvider$b;->mContext:Landroid/content/Context;

    sget v2, Lcom/android/launcher3/ba$p;->downgrade_schema:I

    const/16 v3, 0x1b

    invoke-static {v0, v3, v1, v2}, Lcom/android/launcher3/model/e;->a(Ljava/io/File;ILandroid/content/Context;I)V

    .line 789
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le v0, v3, :cond_1

    .line 791
    :try_start_0
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->disableWriteAheadLogging()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "LauncherProvider"

    .line 793
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DatabaseHelper disableWriteAheadLogging e = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 3

    const/4 p3, 0x0

    const-wide/16 v0, 0x0

    packed-switch p2, :pswitch_data_0

    goto/16 :goto_4

    .line 826
    :pswitch_0
    iput-wide v0, p0, Lcom/android/launcher3/LauncherProvider$b;->Dw:J

    const/4 p2, 0x0

    .line 827
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/LauncherProvider$b;->b(Landroid/database/sqlite/SQLiteDatabase;Z)V

    .line 830
    :pswitch_1
    :try_start_0
    new-instance p2, Ldef/hh$a;

    invoke-direct {p2, p1}, Ldef/hh$a;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_5

    :try_start_1
    const-string v2, "ALTER TABLE favorites ADD COLUMN appWidgetProvider TEXT;"

    .line 832
    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 834
    invoke-virtual {p2}, Ldef/hh$a;->commit()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 835
    :try_start_2
    invoke-virtual {p2}, Ldef/hh$a;->close()V
    :try_end_2
    .catch Landroid/database/SQLException; {:try_start_2 .. :try_end_2} :catch_5

    .line 842
    :pswitch_2
    :try_start_3
    new-instance p2, Ldef/hh$a;

    invoke-direct {p2, p1}, Ldef/hh$a;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_3
    .catch Landroid/database/SQLException; {:try_start_3 .. :try_end_3} :catch_2

    :try_start_4
    const-string v2, "ALTER TABLE favorites ADD COLUMN modified INTEGER NOT NULL DEFAULT 0;"

    .line 844
    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v2, "ALTER TABLE workspaceScreens ADD COLUMN modified INTEGER NOT NULL DEFAULT 0;"

    .line 846
    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 848
    invoke-virtual {p2}, Ldef/hh$a;->commit()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 849
    :try_start_5
    invoke-virtual {p2}, Ldef/hh$a;->close()V
    :try_end_5
    .catch Landroid/database/SQLException; {:try_start_5 .. :try_end_5} :catch_2

    :pswitch_3
    const-string p2, "restored"

    .line 856
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/launcher3/LauncherProvider$b;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;J)Z

    move-result p2

    if-nez p2, :cond_0

    goto/16 :goto_4

    .line 872
    :cond_0
    :pswitch_4
    invoke-direct {p0, p1}, Lcom/android/launcher3/LauncherProvider$b;->g(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 876
    :pswitch_5
    invoke-direct {p0, p1}, Lcom/android/launcher3/LauncherProvider$b;->m(Landroid/database/sqlite/SQLiteDatabase;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_4

    :cond_1
    :pswitch_6
    const/4 p2, 0x1

    .line 882
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/LauncherProvider$b;->d(Landroid/database/sqlite/SQLiteDatabase;Z)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_4

    .line 887
    :cond_2
    :pswitch_7
    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherProvider$b;->l(Landroid/database/sqlite/SQLiteDatabase;)Z

    move-result p2

    if-nez p2, :cond_3

    goto :goto_4

    :cond_3
    :pswitch_8
    const-string p2, "options"

    .line 891
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/launcher3/LauncherProvider$b;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;J)Z

    move-result p2

    if-nez p2, :cond_4

    goto :goto_4

    .line 899
    :cond_4
    :pswitch_9
    iget-object p2, p0, Lcom/android/launcher3/LauncherProvider$b;->mContext:Landroid/content/Context;

    invoke-static {p2}, Lcom/android/launcher3/util/q;->aQ(Landroid/content/Context;)V

    .line 901
    :pswitch_a
    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherProvider$b;->k(Landroid/database/sqlite/SQLiteDatabase;)V

    :pswitch_b
    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception p3

    .line 842
    :try_start_6
    throw p3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :goto_0
    if-eqz p3, :cond_5

    .line 849
    :try_start_7
    invoke-virtual {p2}, Ldef/hh$a;->close()V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_1
    .catch Landroid/database/SQLException; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_1

    :catch_1
    move-exception p2

    :try_start_8
    invoke-virtual {p3, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_5
    invoke-virtual {p2}, Ldef/hh$a;->close()V

    :goto_1
    throw v0
    :try_end_8
    .catch Landroid/database/SQLException; {:try_start_8 .. :try_end_8} :catch_2

    :catch_2
    move-exception p2

    const-string p3, "LauncherProvider"

    .line 850
    invoke-virtual {p2}, Landroid/database/SQLException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4

    :catchall_1
    move-exception v0

    goto :goto_2

    :catch_3
    move-exception p3

    .line 830
    :try_start_9
    throw p3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :goto_2
    if-eqz p3, :cond_6

    .line 835
    :try_start_a
    invoke-virtual {p2}, Ldef/hh$a;->close()V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_a} :catch_4
    .catch Landroid/database/SQLException; {:try_start_a .. :try_end_a} :catch_5

    goto :goto_3

    :catch_4
    move-exception p2

    :try_start_b
    invoke-virtual {p3, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_6
    invoke-virtual {p2}, Ldef/hh$a;->close()V

    :goto_3
    throw v0
    :try_end_b
    .catch Landroid/database/SQLException; {:try_start_b .. :try_end_b} :catch_5

    :catch_5
    move-exception p2

    const-string p3, "LauncherProvider"

    .line 836
    invoke-virtual {p2}, Landroid/database/SQLException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4
    const-string p2, "LauncherProvider"

    const-string p3, "Destroying all old data."

    .line 914
    invoke-static {p2, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 915
    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherProvider$b;->i(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void

    :pswitch_data_0
    .packed-switch 0xc
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_b
    .end packed-switch
.end method
