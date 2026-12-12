.class Lcom/android/launcher3/util/y$a;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "SQLiteCacheHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/util/y;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic ang:Lcom/android/launcher3/util/y;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/util/y;Landroid/content/Context;Ljava/lang/String;I)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/android/launcher3/util/y$a;->ang:Lcom/android/launcher3/util/y;

    .line 147
    new-instance p1, Lcom/android/launcher3/util/s;

    invoke-direct {p1, p2}, Lcom/android/launcher3/util/s;-><init>(Landroid/content/Context;)V

    const/4 p2, 0x0

    invoke-direct {p0, p1, p3, p2, p4}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/util/y$a;Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 144
    invoke-direct {p0, p1}, Lcom/android/launcher3/util/y$a;->q(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method private q(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 2

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DROP TABLE IF EXISTS "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/launcher3/util/y$a;->ang:Lcom/android/launcher3/util/y;

    invoke-static {v1}, Lcom/android/launcher3/util/y;->a(Lcom/android/launcher3/util/y;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 171
    invoke-virtual {p0, p1}, Lcom/android/launcher3/util/y$a;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/android/launcher3/util/y$a;->ang:Lcom/android/launcher3/util/y;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/util/y;->f(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method public onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    if-eq p2, p3, :cond_0

    .line 165
    invoke-direct {p0, p1}, Lcom/android/launcher3/util/y$a;->q(Landroid/database/sqlite/SQLiteDatabase;)V

    :cond_0
    return-void
.end method

.method public onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 3

    .line 176
    invoke-super {p0, p1}, Landroid/database/sqlite/SQLiteOpenHelper;->onOpen(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 180
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-le v0, v1, :cond_0

    .line 182
    :try_start_0
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->disableWriteAheadLogging()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "SQLiteCacheHelper"

    .line 184
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MySQLiteOpenHelper disableWriteAheadLogging e = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    if-eq p2, p3, :cond_0

    .line 158
    invoke-direct {p0, p1}, Lcom/android/launcher3/util/y$a;->q(Landroid/database/sqlite/SQLiteDatabase;)V

    :cond_0
    return-void
.end method
