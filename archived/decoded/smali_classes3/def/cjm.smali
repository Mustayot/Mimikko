.class public abstract Ldef/cjm;
.super Landroid/test/AndroidTestCase;
.source "DbTest.java"


# static fields
.field public static final DB_NAME:Ljava/lang/String; = "greendao-unittest-db.temp"


# instance fields
.field private application:Landroid/app/Application;

.field protected ech:Ldef/cid;

.field protected final eeB:Z

.field protected final random:Ljava/util/Random;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    .line 52
    invoke-direct {p0, v0}, Ldef/cjm;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0

    .line 55
    invoke-direct {p0}, Landroid/test/AndroidTestCase;-><init>()V

    .line 56
    iput-boolean p1, p0, Ldef/cjm;->eeB:Z

    .line 57
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Ldef/cjm;->random:Ljava/util/Random;

    return-void
.end method


# virtual methods
.method protected baa()Ldef/cid;
    .locals 4

    .line 96
    iget-boolean v0, p0, Ldef/cjm;->eeB:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 97
    invoke-static {v1}, Landroid/database/sqlite/SQLiteDatabase;->create(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    goto :goto_0

    .line 100
    :cond_0
    invoke-virtual {p0}, Ldef/cjm;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "greendao-unittest-db.temp"

    invoke-virtual {v0, v2}, Landroid/content/Context;->deleteDatabase(Ljava/lang/String;)Z

    .line 101
    invoke-virtual {p0}, Ldef/cjm;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "greendao-unittest-db.temp"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/Context;->openOrCreateDatabase(Ljava/lang/String;ILandroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 103
    :goto_0
    new-instance v1, Ldef/cii;

    invoke-direct {v1, v0}, Ldef/cii;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    return-object v1
.end method

.method public bf(Ljava/lang/Class;)Landroid/app/Application;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/app/Application;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    const-string v0, "Application already created"

    .line 68
    iget-object v1, p0, Ldef/cjm;->application:Landroid/app/Application;

    invoke-static {v0, v1}, Ldef/cjm;->assertNull(Ljava/lang/String;Ljava/lang/Object;)V

    .line 71
    :try_start_0
    invoke-virtual {p0}, Ldef/cjm;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/app/Instrumentation;->newApplication(Ljava/lang/Class;Landroid/content/Context;)Landroid/app/Application;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 75
    invoke-virtual {v0}, Landroid/app/Application;->onCreate()V

    .line 76
    iput-object v0, p0, Ldef/cjm;->application:Landroid/app/Application;

    return-object v0

    :catch_0
    move-exception v0

    .line 73
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not create application "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getApplication()Landroid/app/Application;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/app/Application;",
            ">()TT;"
        }
    .end annotation

    const-string v0, "Application not yet created"

    .line 89
    iget-object v1, p0, Ldef/cjm;->application:Landroid/app/Application;

    invoke-static {v0, v1}, Ldef/cjm;->assertNotNull(Ljava/lang/String;Ljava/lang/Object;)V

    .line 90
    iget-object v0, p0, Ldef/cjm;->application:Landroid/app/Application;

    return-object v0
.end method

.method protected pF(Ljava/lang/String;)V
    .locals 1

    .line 120
    iget-object v0, p0, Ldef/cjm;->ech:Ldef/cid;

    instance-of v0, v0, Ldef/cii;

    if-eqz v0, :cond_0

    .line 121
    iget-object v0, p0, Ldef/cjm;->ech:Ldef/cid;

    check-cast v0, Ldef/cii;

    invoke-virtual {v0}, Ldef/cii;->aYo()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/chv;->d(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)V

    goto :goto_0

    .line 123
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Table dump unsupported for "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ldef/cjm;->ech:Ldef/cid;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/chu;->pv(Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method protected setUp()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 62
    invoke-super {p0}, Landroid/test/AndroidTestCase;->setUp()V

    .line 63
    invoke-virtual {p0}, Ldef/cjm;->baa()Ldef/cid;

    move-result-object v0

    iput-object v0, p0, Ldef/cjm;->ech:Ldef/cid;

    return-void
.end method

.method protected tearDown()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 109
    iget-object v0, p0, Ldef/cjm;->application:Landroid/app/Application;

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {p0}, Ldef/cjm;->terminateApplication()V

    .line 112
    :cond_0
    iget-object v0, p0, Ldef/cjm;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->close()V

    .line 113
    iget-boolean v0, p0, Ldef/cjm;->eeB:Z

    if-nez v0, :cond_1

    .line 114
    invoke-virtual {p0}, Ldef/cjm;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "greendao-unittest-db.temp"

    invoke-virtual {v0, v1}, Landroid/content/Context;->deleteDatabase(Ljava/lang/String;)Z

    .line 116
    :cond_1
    invoke-super {p0}, Landroid/test/AndroidTestCase;->tearDown()V

    return-void
.end method

.method public terminateApplication()V
    .locals 2

    const-string v0, "Application not yet created"

    .line 82
    iget-object v1, p0, Ldef/cjm;->application:Landroid/app/Application;

    invoke-static {v0, v1}, Ldef/cjm;->assertNotNull(Ljava/lang/String;Ljava/lang/Object;)V

    .line 83
    iget-object v0, p0, Ldef/cjm;->application:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->onTerminate()V

    const/4 v0, 0x0

    .line 84
    iput-object v0, p0, Ldef/cjm;->application:Landroid/app/Application;

    return-void
.end method
