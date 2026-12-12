.class public Lcom/android/launcher3/LauncherProvider;
.super Landroid/content/ContentProvider;
.source "LauncherProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/LauncherProvider$a;,
        Lcom/android/launcher3/LauncherProvider$c;,
        Lcom/android/launcher3/LauncherProvider$b;
    }
.end annotation


# static fields
.field public static AUTHORITY:Ljava/lang/String; = null

.field private static final Dg:Ljava/lang/String; = "downgrade_schema.json"

.field public static final Dh:I = 0x1b

.field static final Di:Ljava/lang/String; = "EMPTY_DATABASE_CREATED"

.field private static final Dj:Ljava/lang/String; = "workspace.configuration.package.name"

.field private static final LOGD:Z = false

.field private static final TAG:Ljava/lang/String; = "LauncherProvider"


# instance fields
.field private final Dk:Lcom/android/launcher3/LauncherProvider$a;

.field private Dl:Landroid/os/Handler;

.field protected Dm:Lcom/android/launcher3/LauncherProvider$b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "com.android.launcher3.settings"

    .line 98
    invoke-virtual {v0}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/launcher3/LauncherProvider;->AUTHORITY:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 87
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 104
    new-instance v0, Lcom/android/launcher3/LauncherProvider$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/launcher3/LauncherProvider$a;-><init>(Lcom/android/launcher3/LauncherProvider$1;)V

    iput-object v0, p0, Lcom/android/launcher3/LauncherProvider;->Dk:Lcom/android/launcher3/LauncherProvider$a;

    return-void
.end method

.method static a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)J
    .locals 4

    .line 1195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SELECT MAX(_id) FROM "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    const-wide/16 v0, -0x1

    if-eqz p0, :cond_0

    .line 1198
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    .line 1199
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    goto :goto_0

    :cond_0
    move-wide v2, v0

    :goto_0
    if-eqz p0, :cond_1

    .line 1202
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_1
    cmp-long p0, v2, v0

    if-eqz p0, :cond_2

    return-wide v2

    .line 1206
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error: could not query max id in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static a(Lcom/android/launcher3/LauncherProvider$b;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J
    .locals 1

    if-eqz p4, :cond_1

    const-string v0, "_id"

    .line 207
    invoke-virtual {p4, v0}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 210
    invoke-virtual {p0, p2, p4}, Lcom/android/launcher3/LauncherProvider$b;->b(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 211
    invoke-virtual {p1, p2, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p0

    return-wide p0

    .line 208
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Error: attempting to add item without specifying an id"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 205
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Error: attempting to insert null values"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private a(Landroid/appwidget/AppWidgetHost;)Lcom/android/launcher3/f;
    .locals 5

    .line 573
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "user"

    .line 574
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserManager;

    .line 575
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/UserManager;->getApplicationRestrictions(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    const-string v3, "workspace.configuration.package.name"

    .line 580
    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 583
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 584
    invoke-virtual {v3, v1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v3

    .line 585
    iget-object v4, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-static {v0, v1, v3, p1, v4}, Lcom/android/launcher3/f;->a(Landroid/content/Context;Ljava/lang/String;Landroid/content/res/Resources;Landroid/appwidget/AppWidgetHost;Lcom/android/launcher3/f$d;)Lcom/android/launcher3/f;

    move-result-object p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const-string v0, "LauncherProvider"

    const-string v1, "Target package for restricted profile not found"

    .line 588
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v2

    :cond_1
    return-object v2
.end method

.method private b(Landroid/appwidget/AppWidgetHost;)Lcom/android/launcher3/j;
    .locals 8

    .line 596
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v0

    .line 597
    iget v1, v0, Lcom/android/launcher3/y;->defaultLayoutId:I

    .line 599
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object v2

    .line 600
    invoke-virtual {v2}, Lcom/android/launcher3/compat/s;->isDemoUser()Z

    move-result v2

    if-eqz v2, :cond_0

    iget v2, v0, Lcom/android/launcher3/y;->demoModeLayoutId:I

    if-eqz v2, :cond_0

    .line 601
    iget v1, v0, Lcom/android/launcher3/y;->demoModeLayoutId:I

    :cond_0
    move v7, v1

    .line 606
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v5, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    .line 607
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    move-object v2, v0

    move-object v4, p1

    invoke-direct/range {v2 .. v7}, Lcom/mimikko/mimikkoui/launcher3/a;-><init>(Landroid/content/Context;Landroid/appwidget/AppWidgetHost;Lcom/android/launcher3/f$d;Landroid/content/res/Resources;I)V

    return-object v0
.end method

.method private b(Landroid/content/ContentValues;)Z
    .locals 8

    .line 262
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {v0}, Lcom/android/launcher3/LauncherProvider$b;->gS()J

    move-result-wide v0

    const-string v2, "_id"

    .line 263
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v0, "itemType"

    .line 267
    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 269
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_1

    const-string v0, "appWidgetId"

    .line 270
    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 272
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    const-string v2, "appWidgetProvider"

    .line 274
    invoke-virtual {p1, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 273
    invoke-static {v2}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 278
    :try_start_0
    iget-object v3, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {v3}, Lcom/android/launcher3/LauncherProvider$b;->lr()Landroid/appwidget/AppWidgetHost;

    move-result-object v3

    .line 279
    invoke-virtual {v3}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v4

    const-string v5, "appWidgetId"

    .line 280
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p1, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 281
    invoke-virtual {v0, v4, v2}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 282
    invoke-virtual {v3, v4}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    move-exception p1

    const-string v0, "LauncherProvider"

    const-string v2, "Failed to initialize external widget"

    .line 286
    invoke-static {v0, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1

    :cond_0
    return v1

    :cond_1
    const-string v0, "screen"

    .line 295
    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const/4 p1, 0x0

    .line 298
    :try_start_1
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {v0}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v4, "INSERT OR IGNORE INTO workspaceScreens (_id, screenRank) select ?, (ifnull(MAX(screenRank), -1)+1) from workspaceScreens"

    invoke-virtual {v0, v4}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 p1, 0x1

    .line 301
    :try_start_2
    invoke-virtual {v0, p1, v2, v3}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 303
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    const-string v3, "_id"

    .line 304
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 305
    iget-object v3, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    const-string v4, "workspaceScreens"

    invoke-virtual {v3, v4, v2}, Lcom/android/launcher3/LauncherProvider$b;->b(Ljava/lang/String;Landroid/content/ContentValues;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 310
    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Ljava/io/Closeable;)V

    return p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v7, v0

    move-object v0, p1

    move-object p1, v7

    :goto_0
    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Ljava/io/Closeable;)V

    .line 311
    throw p1

    :catch_1
    move-object v0, p1

    .line 310
    :catch_2
    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Ljava/io/Closeable;)V

    return v1
.end method

.method static c(Landroid/content/ContentValues;)V
    .locals 3

    const-string v0, "modified"

    .line 506
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    return-void
.end method

.method private lk()V
    .locals 2

    .line 215
    sget-boolean v0, Lcom/android/launcher3/bf;->Jt:Z

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 216
    invoke-static {}, Lcom/android/launcher3/ad;->kv()Lcom/android/launcher3/ad;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 218
    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->la()V

    :cond_0
    return-void
.end method

.method private ll()Ljava/util/ArrayList;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 472
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 473
    iget-object v1, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {v1}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 474
    :try_start_0
    new-instance v10, Ldef/hh$a;

    invoke-direct {v10, v1}, Ldef/hh$a;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_4

    const/4 v11, 0x0

    :try_start_1
    const-string v5, "itemType = 2 AND _id NOT IN (SELECT container FROM favorites)"

    const-string v3, "favorites"

    const-string v2, "_id"

    .line 481
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, v1

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v3, 0x0

    .line 484
    :try_start_2
    invoke-static {v2, v3, v0}, Ldef/hh;->a(Landroid/database/Cursor;ILjava/util/Collection;)Ljava/util/Collection;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v2, :cond_0

    .line 485
    :try_start_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 486
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "favorites"

    const-string v3, "_id"

    .line 487
    invoke-static {v3, v0}, Lcom/android/launcher3/bf;->a(Ljava/lang/String;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v11}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 490
    :cond_1
    invoke-virtual {v10}, Ldef/hh$a;->commit()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 491
    :try_start_4
    invoke-virtual {v10}, Ldef/hh$a;->close()V
    :try_end_4
    .catch Landroid/database/SQLException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catchall_0
    move-exception v1

    move-object v3, v11

    goto :goto_0

    :catch_0
    move-exception v1

    .line 481
    :try_start_5
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v3

    move-object v12, v3

    move-object v3, v1

    move-object v1, v12

    :goto_0
    if-eqz v2, :cond_3

    if-eqz v3, :cond_2

    .line 485
    :try_start_6
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_1

    :catch_1
    move-exception v2

    :try_start_7
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_2
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_3
    :goto_1
    throw v1
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception v1

    goto :goto_2

    :catch_2
    move-exception v1

    move-object v11, v1

    .line 474
    :try_start_8
    throw v11
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :goto_2
    if-eqz v11, :cond_4

    .line 491
    :try_start_9
    invoke-virtual {v10}, Ldef/hh$a;->close()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_3
    .catch Landroid/database/SQLException; {:try_start_9 .. :try_end_9} :catch_4

    goto :goto_3

    :catch_3
    move-exception v2

    :try_start_a
    invoke-virtual {v11, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_4
    invoke-virtual {v10}, Ldef/hh$a;->close()V

    :goto_3
    throw v1
    :try_end_a
    .catch Landroid/database/SQLException; {:try_start_a .. :try_end_a} :catch_4

    :catch_4
    move-exception v1

    const-string v2, "LauncherProvider"

    .line 492
    invoke-virtual {v1}, Landroid/database/SQLException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 493
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :goto_4
    return-object v0
.end method

.method private lm()V
    .locals 2

    .line 510
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "EMPTY_DATABASE_CREATED"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private declared-synchronized ln()V
    .locals 9

    monitor-enter p0

    .line 521
    :try_start_0
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "EMPTY_DATABASE_CREATED"

    const/4 v2, 0x0

    .line 523
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "LauncherProvider"

    const-string v1, "loading default workspace"

    .line 524
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {v0}, Lcom/android/launcher3/LauncherProvider$b;->lr()Landroid/appwidget/AppWidgetHost;

    move-result-object v0

    .line 527
    invoke-direct {p0, v0}, Lcom/android/launcher3/LauncherProvider;->a(Landroid/appwidget/AppWidgetHost;)Lcom/android/launcher3/f;

    move-result-object v1

    if-nez v1, :cond_0

    .line 529
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-static {v1, v0, v3}, Lcom/android/launcher3/f;->a(Landroid/content/Context;Landroid/appwidget/AppWidgetHost;Lcom/android/launcher3/f$d;)Lcom/android/launcher3/f;

    move-result-object v1

    :cond_0
    if-nez v1, :cond_1

    .line 532
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-static {v3}, Lcom/android/launcher3/au;->b(Landroid/content/pm/PackageManager;)Lcom/android/launcher3/au;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 533
    invoke-virtual {v3}, Lcom/android/launcher3/au;->md()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 534
    invoke-virtual {v3}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const-string v4, "partner_default_layout"

    const-string v5, "xml"

    .line 536
    invoke-virtual {v3}, Lcom/android/launcher3/au;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 535
    invoke-virtual {v7, v4, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    if-eqz v8, :cond_1

    .line 540
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v6, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    move-object v3, v1

    move-object v5, v0

    invoke-direct/range {v3 .. v8}, Lcom/mimikko/mimikkoui/launcher3/a;-><init>(Landroid/content/Context;Landroid/appwidget/AppWidgetHost;Lcom/android/launcher3/f$d;Landroid/content/res/Resources;I)V

    :cond_1
    if-eqz v1, :cond_2

    const/4 v2, 0x1

    :cond_2
    if-nez v1, :cond_3

    .line 549
    invoke-direct {p0, v0}, Lcom/android/launcher3/LauncherProvider;->b(Landroid/appwidget/AppWidgetHost;)Lcom/android/launcher3/j;

    move-result-object v1

    .line 554
    :cond_3
    iget-object v3, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    iget-object v4, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {v4}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/launcher3/LauncherProvider$b;->i(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 556
    iget-object v3, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    iget-object v4, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {v4}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Lcom/android/launcher3/LauncherProvider$b;->a(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/launcher3/f;)I

    move-result v1

    if-gtz v1, :cond_4

    if-eqz v2, :cond_4

    .line 559
    iget-object v1, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    iget-object v2, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {v2}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/launcher3/LauncherProvider$b;->i(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 560
    iget-object v1, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    iget-object v2, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {v2}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 561
    invoke-direct {p0, v0}, Lcom/android/launcher3/LauncherProvider;->b(Landroid/appwidget/AppWidgetHost;)Lcom/android/launcher3/j;

    move-result-object v0

    .line 560
    invoke-virtual {v1, v2, v0}, Lcom/android/launcher3/LauncherProvider$b;->a(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/launcher3/f;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 565
    :cond_4
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 520
    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public a(Lcom/android/launcher3/aj;)V
    .locals 1

    .line 147
    invoke-static {}, Lcom/android/launcher3/util/v;->ta()V

    .line 148
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider;->Dk:Lcom/android/launcher3/LauncherProvider$a;

    invoke-static {v0, p1}, Lcom/android/launcher3/LauncherProvider$a;->a(Lcom/android/launcher3/LauncherProvider$a;Lcom/android/launcher3/aj;)Lcom/android/launcher3/aj;

    return-void
.end method

.method public applyBatch(Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/content/ContentProviderOperation;",
            ">;)[",
            "Landroid/content/ContentProviderResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/OperationApplicationException;
        }
    .end annotation

    .line 339
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->lj()V

    .line 340
    new-instance v0, Ldef/hh$a;

    iget-object v1, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {v1}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/hh$a;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    const/4 v1, 0x0

    .line 341
    :try_start_0
    invoke-super {p0, p1}, Landroid/content/ContentProvider;->applyBatch(Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;

    move-result-object p1

    .line 342
    invoke-virtual {v0}, Ldef/hh$a;->commit()V

    .line 343
    invoke-direct {p0}, Lcom/android/launcher3/LauncherProvider;->lk()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 345
    invoke-virtual {v0}, Ldef/hh$a;->close()V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 340
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    if-eqz v1, :cond_0

    .line 345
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

.method protected bH()V
    .locals 2

    .line 502
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider;->Dl:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public bulkInsert(Landroid/net/Uri;[Landroid/content/ContentValues;)I
    .locals 11

    .line 316
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->lj()V

    .line 317
    new-instance v0, Lcom/android/launcher3/LauncherProvider$c;

    invoke-direct {v0, p1}, Lcom/android/launcher3/LauncherProvider$c;-><init>(Landroid/net/Uri;)V

    .line 319
    iget-object p1, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {p1}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    .line 320
    new-instance v1, Ldef/hh$a;

    invoke-direct {v1, p1}, Ldef/hh$a;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    const/4 v2, 0x0

    .line 321
    :try_start_0
    array-length v3, p2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_1

    .line 323
    aget-object v6, p2, v5

    invoke-static {v6}, Lcom/android/launcher3/LauncherProvider;->c(Landroid/content/ContentValues;)V

    .line 324
    iget-object v6, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    iget-object v7, v0, Lcom/android/launcher3/LauncherProvider$c;->Dx:Ljava/lang/String;

    aget-object v8, p2, v5

    invoke-static {v6, p1, v7, v2, v8}, Lcom/android/launcher3/LauncherProvider;->a(Lcom/android/launcher3/LauncherProvider$b;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-gez v10, :cond_0

    .line 329
    invoke-virtual {v1}, Ldef/hh$a;->close()V

    return v4

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 328
    :cond_1
    :try_start_1
    invoke-virtual {v1}, Ldef/hh$a;->commit()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 329
    invoke-virtual {v1}, Ldef/hh$a;->close()V

    .line 331
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->bH()V

    .line 332
    invoke-direct {p0}, Lcom/android/launcher3/LauncherProvider;->lk()V

    .line 333
    array-length p1, p2

    return p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v2, p1

    .line 320
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_1
    if-eqz v2, :cond_2

    .line 329
    :try_start_3
    invoke-virtual {v1}, Ldef/hh$a;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_2

    :catch_1
    move-exception p2

    invoke-virtual {v2, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Ldef/hh$a;->close()V

    :goto_2
    throw p1
.end method

.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 7

    .line 383
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p2

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const/4 v1, 0x0

    if-eq p2, v0, :cond_0

    return-object v1

    .line 386
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->lj()V

    const/4 p2, -0x1

    .line 388
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v2, 0x6

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v6, 0x2

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "create_empty_db"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p2, 0x6

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "get_empty_db_flag"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p2, 0x2

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "load_default_favorites"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p2, 0x7

    goto/16 :goto_0

    :sswitch_3
    const-string v0, "changed_hotseat_drawable"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p2, 0x9

    goto :goto_0

    :sswitch_4
    const-string v0, "method_reload_launcher"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p2, 0xc

    goto :goto_0

    :sswitch_5
    const-string v0, "set_extracted_colors_and_wallpaper_id_setting"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p2, 0x0

    goto :goto_0

    :sswitch_6
    const-string v0, "clear_empty_db_flag"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :sswitch_7
    const-string v0, "generate_new_screen_id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p2, 0x5

    goto :goto_0

    :sswitch_8
    const-string v0, "generate_new_item_id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p2, 0x4

    goto :goto_0

    :sswitch_9
    const-string v0, "profile_change"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p2, 0xb

    goto :goto_0

    :sswitch_a
    const-string v0, "remove_ghost_widgets"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p2, 0x8

    goto :goto_0

    :sswitch_b
    const-string v0, "toggle_scroll_wallpaper"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p2, 0xa

    goto :goto_0

    :sswitch_c
    const-string v0, "delete_empty_folders"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p2, 0x3

    :cond_1
    :goto_0
    packed-switch p2, :pswitch_data_0

    return-object v1

    .line 459
    :pswitch_0
    iget-object p1, p0, Lcom/android/launcher3/LauncherProvider;->Dl:Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-object v1

    .line 450
    :pswitch_1
    invoke-static {p3}, Lcom/mimikko/common/settings/a;->n(Landroid/os/Bundle;)Landroid/os/Parcelable;

    move-result-object p1

    .line 451
    instance-of p2, p1, Lcom/mimikko/common/settings/LauncherProfileState;

    if-eqz p2, :cond_2

    .line 452
    check-cast p1, Lcom/mimikko/common/settings/LauncherProfileState;

    const-string p2, "LauncherProvider"

    .line 453
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "call receive profileState="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-object v1

    .line 446
    :pswitch_2
    iget-object p1, p0, Lcom/android/launcher3/LauncherProvider;->Dl:Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-object v1

    .line 441
    :pswitch_3
    iget-object p1, p0, Lcom/android/launcher3/LauncherProvider;->Dl:Landroid/os/Handler;

    invoke-virtual {p1, v4}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-object v1

    .line 436
    :pswitch_4
    iget-object p1, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    iget-object p2, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {p2}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/launcher3/LauncherProvider$b;->j(Landroid/database/sqlite/SQLiteDatabase;)V

    return-object v1

    .line 432
    :pswitch_5
    invoke-direct {p0}, Lcom/android/launcher3/LauncherProvider;->ln()V

    return-object v1

    .line 428
    :pswitch_6
    iget-object p1, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    iget-object p2, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {p2}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/launcher3/LauncherProvider$b;->i(Landroid/database/sqlite/SQLiteDatabase;)V

    return-object v1

    .line 423
    :pswitch_7
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string p2, "value"

    .line 424
    iget-object p3, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {p3}, Lcom/android/launcher3/LauncherProvider$b;->ls()J

    move-result-wide v0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    return-object p1

    .line 418
    :pswitch_8
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string p2, "value"

    .line 419
    iget-object p3, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {p3}, Lcom/android/launcher3/LauncherProvider$b;->gS()J

    move-result-wide v0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    return-object p1

    .line 413
    :pswitch_9
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string p2, "value"

    .line 414
    invoke-direct {p0}, Lcom/android/launcher3/LauncherProvider;->ll()Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    return-object p1

    .line 407
    :pswitch_a
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string p2, "value"

    .line 409
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p3

    const-string v0, "EMPTY_DATABASE_CREATED"

    invoke-interface {p3, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    .line 408
    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object p1

    .line 403
    :pswitch_b
    invoke-direct {p0}, Lcom/android/launcher3/LauncherProvider;->lm()V

    return-object v1

    :pswitch_c
    const-string p1, "extra_extractedColors"

    .line 390
    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "extra_wallpaperId"

    .line 392
    invoke-virtual {p3, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    .line 393
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string v0, "pref_extractedColors"

    .line 394
    invoke-interface {p3, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string v0, "pref_wallpaperId"

    .line 395
    invoke-interface {p3, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 396
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 397
    iget-object p2, p0, Lcom/android/launcher3/LauncherProvider;->Dl:Landroid/os/Handler;

    invoke-virtual {p2, v6}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 398
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    const-string p3, "value"

    .line 399
    invoke-virtual {p2, p3, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x772f6ec1 -> :sswitch_c
        -0x66e13365 -> :sswitch_b
        -0x5d566b7c -> :sswitch_a
        -0x445cf8fa -> :sswitch_9
        -0x4200a9a2 -> :sswitch_8
        -0x3d63635b -> :sswitch_7
        -0x3c1ca8d7 -> :sswitch_6
        -0x38ac0c1c -> :sswitch_5
        -0x2d0d3fd8 -> :sswitch_4
        0x1968a896 -> :sswitch_3
        0x1c6a9ec0 -> :sswitch_2
        0x28c62c72 -> :sswitch_1
        0x7e36b893 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1

    .line 350
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->lj()V

    .line 351
    new-instance v0, Lcom/android/launcher3/LauncherProvider$c;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/launcher3/LauncherProvider$c;-><init>(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)V

    .line 353
    iget-object p1, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {p1}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    .line 355
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result p2

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p3

    if-eq p2, p3, :cond_0

    const-string p2, "favorites"

    iget-object p3, v0, Lcom/android/launcher3/LauncherProvider$c;->Dx:Ljava/lang/String;

    .line 356
    invoke-virtual {p2, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 357
    iget-object p2, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    iget-object p3, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {p3}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/android/launcher3/LauncherProvider$b;->j(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 359
    :cond_0
    iget-object p2, v0, Lcom/android/launcher3/LauncherProvider$c;->Dx:Ljava/lang/String;

    iget-object p3, v0, Lcom/android/launcher3/LauncherProvider$c;->Dy:Ljava/lang/String;

    iget-object v0, v0, Lcom/android/launcher3/LauncherProvider$c;->Dz:[Ljava/lang/String;

    invoke-virtual {p1, p2, p3, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_1

    .line 361
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->bH()V

    .line 362
    invoke-direct {p0}, Lcom/android/launcher3/LauncherProvider;->lk()V

    :cond_1
    return p1
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 2

    .line 114
    invoke-static {}, Lcom/android/launcher3/ad;->kv()Lcom/android/launcher3/ad;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 115
    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->kX()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 118
    :cond_0
    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->a(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 2

    .line 153
    new-instance v0, Lcom/android/launcher3/LauncherProvider$c;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1, v1}, Lcom/android/launcher3/LauncherProvider$c;-><init>(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)V

    .line 154
    iget-object p1, v0, Lcom/android/launcher3/LauncherProvider$c;->Dy:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 155
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "vnd.android.cursor.dir/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/android/launcher3/LauncherProvider$c;->Dx:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 157
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "vnd.android.cursor.item/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/android/launcher3/LauncherProvider$c;->Dx:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 6

    .line 225
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->lj()V

    .line 226
    new-instance v0, Lcom/android/launcher3/LauncherProvider$c;

    invoke-direct {v0, p1}, Lcom/android/launcher3/LauncherProvider$c;-><init>(Landroid/net/Uri;)V

    .line 229
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    const/4 v3, 0x0

    if-eq v1, v2, :cond_0

    .line 230
    invoke-direct {p0, p2}, Lcom/android/launcher3/LauncherProvider;->b(Landroid/content/ContentValues;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v3

    .line 235
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {v1}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 236
    invoke-static {p2}, Lcom/android/launcher3/LauncherProvider;->c(Landroid/content/ContentValues;)V

    .line 237
    iget-object v2, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    iget-object v0, v0, Lcom/android/launcher3/LauncherProvider$c;->Dx:Ljava/lang/String;

    invoke-static {v2, v1, v0, v3, p2}, Lcom/android/launcher3/LauncherProvider;->a(Lcom/android/launcher3/LauncherProvider$b;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    const-wide/16 v4, 0x0

    cmp-long p2, v0, v4

    if-gez p2, :cond_1

    return-object v3

    .line 240
    :cond_1
    invoke-static {p1, v0, v1}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    .line 241
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->bH()V

    .line 243
    sget-boolean p2, Lcom/android/launcher3/bf;->Jt:Z

    if-eqz p2, :cond_2

    .line 244
    invoke-direct {p0}, Lcom/android/launcher3/LauncherProvider;->lk()V

    goto :goto_0

    .line 247
    :cond_2
    invoke-static {}, Lcom/android/launcher3/ad;->kv()Lcom/android/launcher3/ad;

    move-result-object p2

    if-eqz p2, :cond_3

    const-string v0, "true"

    const-string v1, "isExternalAdd"

    .line 248
    invoke-virtual {p1, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 249
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->la()V

    :cond_3
    const-string p2, "notify"

    .line 252
    invoke-virtual {p1, p2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_4

    const-string v0, "true"

    .line 253
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 254
    :cond_4
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-virtual {p2, p1, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    :cond_5
    :goto_0
    return-object p1
.end method

.method protected declared-synchronized lj()V
    .locals 3

    monitor-enter p0

    .line 165
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    if-nez v0, :cond_1

    .line 169
    new-instance v0, Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/LauncherProvider;->Dl:Landroid/os/Handler;

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/LauncherProvider$b;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    .line 171
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/hj;->aK(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 172
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-static {v0}, Ldef/hj;->a(Lcom/android/launcher3/LauncherProvider$b;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 173
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    iget-object v1, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {v1}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/LauncherProvider$b;->i(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 177
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ldef/hj;->c(Landroid/content/Context;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 184
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 164
    monitor-exit p0

    throw v0
.end method

.method public onCreate()Z
    .locals 3

    .line 123
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "LauncherProvider"

    const-string v1, "in LauncherProvider getContext is null."

    .line 124
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0

    .line 130
    :cond_0
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/launcher3/LauncherProvider;->Dk:Lcom/android/launcher3/LauncherProvider$a;

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/android/launcher3/LauncherProvider;->Dl:Landroid/os/Handler;

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "applicationId"

    invoke-static {v1, v2}, Ldef/bgp;->V(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".settings"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/launcher3/LauncherProvider;->AUTHORITY:Ljava/lang/String;

    .line 137
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Ldef/hc;->d(Ljava/io/File;)V

    .line 138
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/graphics/IconShapeOverride;->apply(Landroid/content/Context;)V

    .line 139
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/SessionCommitReceiver;->ac(Landroid/content/Context;)V

    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9

    .line 189
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->lj()V

    .line 191
    new-instance v0, Lcom/android/launcher3/LauncherProvider$c;

    invoke-direct {v0, p1, p3, p4}, Lcom/android/launcher3/LauncherProvider$c;-><init>(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)V

    .line 192
    new-instance v1, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v1}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    .line 193
    iget-object p3, v0, Lcom/android/launcher3/LauncherProvider$c;->Dx:Ljava/lang/String;

    invoke-virtual {v1, p3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 195
    iget-object p3, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {p3}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 196
    iget-object v4, v0, Lcom/android/launcher3/LauncherProvider$c;->Dy:Ljava/lang/String;

    iget-object v5, v0, Lcom/android/launcher3/LauncherProvider$c;->Dz:[Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p2

    move-object v8, p5

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2

    .line 197
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Landroid/database/Cursor;->setNotificationUri(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    return-object p2
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1

    .line 369
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->lj()V

    .line 370
    new-instance v0, Lcom/android/launcher3/LauncherProvider$c;

    invoke-direct {v0, p1, p3, p4}, Lcom/android/launcher3/LauncherProvider$c;-><init>(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)V

    .line 372
    invoke-static {p2}, Lcom/android/launcher3/LauncherProvider;->c(Landroid/content/ContentValues;)V

    .line 373
    iget-object p1, p0, Lcom/android/launcher3/LauncherProvider;->Dm:Lcom/android/launcher3/LauncherProvider$b;

    invoke-virtual {p1}, Lcom/android/launcher3/LauncherProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    .line 374
    iget-object p3, v0, Lcom/android/launcher3/LauncherProvider$c;->Dx:Ljava/lang/String;

    iget-object p4, v0, Lcom/android/launcher3/LauncherProvider$c;->Dy:Ljava/lang/String;

    iget-object v0, v0, Lcom/android/launcher3/LauncherProvider$c;->Dz:[Ljava/lang/String;

    invoke-virtual {p1, p3, p2, p4, v0}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_0

    .line 375
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherProvider;->bH()V

    .line 377
    :cond_0
    invoke-direct {p0}, Lcom/android/launcher3/LauncherProvider;->lk()V

    return p1
.end method
