.class Ldef/bkl$a;
.super Ldef/bpi;
.source "WeatherPluginDBHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bkl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V
    .locals 0
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 102
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 3

    .line 107
    invoke-super {p0, p1}, Ldef/bpi;->onOpen(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 109
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-le v0, v1, :cond_0

    .line 111
    :try_start_0
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->disableWriteAheadLogging()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "WeatherPluginDBHelper"

    .line 113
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
