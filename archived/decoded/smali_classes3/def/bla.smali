.class public Ldef/bla;
.super Lcom/mimikko/servant/service/filesystem/task/a;
.source "UnzipFileTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bla$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "UnzipFileTask"


# instance fields
.field private djs:Ldef/bla$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 36
    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/service/filesystem/task/a;-><init>(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    .line 37
    new-instance p1, Ldef/bla$a;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Ldef/bla$a;-><init>(Ldef/bla;Ldef/bla$1;)V

    iput-object p1, p0, Ldef/bla;->djs:Ldef/bla$a;

    return-void
.end method

.method static synthetic a(Ldef/bla;)Landroid/content/Context;
    .locals 0

    .line 30
    iget-object p0, p0, Ldef/bla;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic b(Ldef/bla;)Landroid/content/Context;
    .locals 0

    .line 30
    iget-object p0, p0, Ldef/bla;->mContext:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public a(Ljava/util/zip/ZipInputStream;)J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 98
    :goto_0
    :try_start_0
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 99
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_0

    .line 100
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v2

    const/4 v4, 0x0

    add-long/2addr v0, v2

    .line 102
    :cond_0
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->closeEntry()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 106
    :cond_1
    :try_start_1
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 108
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_1
    return-wide v0

    :catchall_0
    move-exception v0

    .line 106
    :try_start_2
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 108
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 110
    :goto_2
    throw v0
.end method

.method public ayx()V
    .locals 0

    .line 46
    invoke-super {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->ayx()V

    .line 47
    invoke-virtual {p0}, Ldef/bla;->onStart()V

    return-void
.end method

.method public jJ(Ljava/lang/String;)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 74
    :try_start_0
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 75
    :try_start_1
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p1

    const-wide/16 v2, 0x0

    .line 76
    :goto_0
    invoke-interface {p1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    invoke-interface {p1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x0

    add-long/2addr v2, v4

    goto :goto_0

    .line 81
    :cond_0
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    return-wide v2

    :catchall_0
    move-exception p1

    goto :goto_1

    :catchall_1
    move-exception p1

    move-object v1, v0

    :goto_1
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    .line 83
    :cond_1
    throw p1
.end method

.method public onCancel()V
    .locals 1

    .line 59
    iget-object v0, p0, Ldef/bla;->djs:Ldef/bla$a;

    invoke-virtual {v0}, Ldef/bla$a;->cancel()V

    .line 60
    invoke-super {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->onCancel()V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 52
    invoke-virtual {p0}, Ldef/bla;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    .line 53
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Ldef/bla;->djs:Ldef/bla$a;

    .line 54
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    return-void
.end method

.method public pause()V
    .locals 0

    return-void
.end method
