.class public Ldef/me;
.super Ljava/lang/Object;
.source "ThumbFetcher.java"

# interfaces
.implements Ldef/lr;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/me$a;,
        Ldef/me$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/lr<",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MediaStoreThumbFetcher"


# instance fields
.field private final ayl:Landroid/net/Uri;

.field private final aym:Ldef/mg;

.field private inputStream:Ljava/io/InputStream;


# direct methods
.method constructor <init>(Landroid/net/Uri;Ldef/mg;)V
    .locals 0
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Ldef/me;->ayl:Landroid/net/Uri;

    .line 51
    iput-object p2, p0, Ldef/me;->aym:Ldef/mg;

    return-void
.end method

.method public static a(Landroid/content/Context;Landroid/net/Uri;)Ldef/me;
    .locals 2

    .line 33
    new-instance v0, Ldef/me$a;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/me$a;-><init>(Landroid/content/ContentResolver;)V

    invoke-static {p0, p1, v0}, Ldef/me;->a(Landroid/content/Context;Landroid/net/Uri;Ldef/mf;)Ldef/me;

    move-result-object p0

    return-object p0
.end method

.method private static a(Landroid/content/Context;Landroid/net/Uri;Ldef/mf;)Ldef/me;
    .locals 3

    .line 41
    invoke-static {p0}, Lcom/bumptech/glide/d;->aZ(Landroid/content/Context;)Lcom/bumptech/glide/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bumptech/glide/d;->vI()Ldef/mi;

    move-result-object v0

    .line 42
    new-instance v1, Ldef/mg;

    .line 43
    invoke-static {p0}, Lcom/bumptech/glide/d;->aZ(Landroid/content/Context;)Lcom/bumptech/glide/d;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bumptech/glide/d;->vO()Lcom/bumptech/glide/j;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bumptech/glide/j;->vS()Ljava/util/List;

    move-result-object v2

    .line 44
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-direct {v1, v2, p2, v0, p0}, Ldef/mg;-><init>(Ljava/util/List;Ldef/mf;Ldef/mi;Landroid/content/ContentResolver;)V

    .line 45
    new-instance p0, Ldef/me;

    invoke-direct {p0, p1, v1}, Ldef/me;-><init>(Landroid/net/Uri;Ldef/mg;)V

    return-object p0
.end method

.method public static b(Landroid/content/Context;Landroid/net/Uri;)Ldef/me;
    .locals 2

    .line 37
    new-instance v0, Ldef/me$b;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/me$b;-><init>(Landroid/content/ContentResolver;)V

    invoke-static {p0, p1, v0}, Ldef/me;->a(Landroid/content/Context;Landroid/net/Uri;Ldef/mf;)Ldef/me;

    move-result-object p0

    return-object p0
.end method

.method private xb()Ljava/io/InputStream;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 71
    iget-object v0, p0, Ldef/me;->aym:Ldef/mg;

    iget-object v1, p0, Ldef/me;->ayl:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ldef/mg;->n(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 75
    iget-object v2, p0, Ldef/me;->aym:Ldef/mg;

    iget-object v3, p0, Ldef/me;->ayl:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Ldef/mg;->m(Landroid/net/Uri;)I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    :goto_0
    if-eq v2, v1, :cond_1

    .line 79
    new-instance v1, Ldef/lu;

    invoke-direct {v1, v0, v2}, Ldef/lu;-><init>(Ljava/io/InputStream;I)V

    move-object v0, v1

    :cond_1
    return-object v0
.end method


# virtual methods
.method public a(Lcom/bumptech/glide/Priority;Ldef/lr$a;)V
    .locals 2
    .param p1    # Lcom/bumptech/glide/Priority;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/lr$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/Priority;",
            "Ldef/lr$a<",
            "-",
            "Ljava/io/InputStream;",
            ">;)V"
        }
    .end annotation

    .line 58
    :try_start_0
    invoke-direct {p0}, Ldef/me;->xb()Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, p0, Ldef/me;->inputStream:Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 67
    iget-object p1, p0, Ldef/me;->inputStream:Ljava/io/InputStream;

    invoke-interface {p2, p1}, Ldef/lr$a;->G(Ljava/lang/Object;)V

    return-void

    :catch_0
    move-exception p1

    const-string v0, "MediaStoreThumbFetcher"

    const/4 v1, 0x3

    .line 60
    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "MediaStoreThumbFetcher"

    const-string v1, "Failed to find thumbnail file"

    .line 61
    invoke-static {v0, v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 63
    :cond_0
    invoke-interface {p2, p1}, Ldef/lr$a;->d(Ljava/lang/Exception;)V

    return-void
.end method

.method public cancel()V
    .locals 0

    return-void
.end method

.method public cleanup()V
    .locals 1

    .line 86
    iget-object v0, p0, Ldef/me;->inputStream:Ljava/io/InputStream;

    if-eqz v0, :cond_0

    .line 88
    :try_start_0
    iget-object v0, p0, Ldef/me;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public wW()Ljava/lang/Class;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 103
    const-class v0, Ljava/io/InputStream;

    return-object v0
.end method

.method public wX()Lcom/bumptech/glide/load/DataSource;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 109
    sget-object v0, Lcom/bumptech/glide/load/DataSource;->LOCAL:Lcom/bumptech/glide/load/DataSource;

    return-object v0
.end method
