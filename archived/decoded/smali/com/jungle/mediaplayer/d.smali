.class public Lcom/jungle/mediaplayer/d;
.super Ljava/lang/Object;
.source "VideoCacheHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "VideoCacheHelper"

.field private static final bqn:J = 0x10000000L

.field private static final bqo:Ljava/lang/String; = "videos"

.field private static bqp:Lcom/jungle/mediaplayer/d;


# instance fields
.field private bqq:Ldef/xj;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 28
    new-instance v0, Ldef/xj$a;

    invoke-direct {v0, p1}, Ldef/xj$a;-><init>(Landroid/content/Context;)V

    const-string v1, "videos"

    .line 29
    invoke-static {p1, v1}, Lcom/jungle/mediaplayer/d;->t(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/xj$a;->t(Ljava/io/File;)Ldef/xj$a;

    move-result-object p1

    const-wide/32 v0, 0x10000000

    .line 30
    invoke-virtual {p1, v0, v1}, Ldef/xj$a;->aQ(J)Ldef/xj$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/xj$a;->Gk()Ldef/xj;

    move-result-object p1

    iput-object p1, p0, Lcom/jungle/mediaplayer/d;->bqq:Ldef/xj;

    return-void
.end method

.method public static br(Landroid/content/Context;)Lcom/jungle/mediaplayer/d;
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 34
    sget-object v0, Lcom/jungle/mediaplayer/d;->bqp:Lcom/jungle/mediaplayer/d;

    if-nez v0, :cond_1

    .line 35
    const-class v0, Lcom/jungle/mediaplayer/d;

    monitor-enter v0

    .line 36
    :try_start_0
    sget-object v1, Lcom/jungle/mediaplayer/d;->bqp:Lcom/jungle/mediaplayer/d;

    if-nez v1, :cond_0

    .line 37
    new-instance v1, Lcom/jungle/mediaplayer/d;

    invoke-direct {v1, p0}, Lcom/jungle/mediaplayer/d;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jungle/mediaplayer/d;->bqp:Lcom/jungle/mediaplayer/d;

    .line 39
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 41
    :cond_1
    :goto_0
    sget-object p0, Lcom/jungle/mediaplayer/d;->bqp:Lcom/jungle/mediaplayer/d;

    return-object p0
.end method

.method private static t(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "mounted"

    .line 56
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 57
    invoke-virtual {p0}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    .line 58
    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    .line 61
    :cond_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 62
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_2

    .line 63
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_2
    return-object v0
.end method


# virtual methods
.method public dj(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 47
    :try_start_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/d;->bqq:Ldef/xj;

    invoke-virtual {v0, p1}, Ldef/xj;->bL(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object p1, v0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "VideoCacheHelper"

    const-string v2, "getCacheUrl "

    .line 49
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-object p1
.end method
