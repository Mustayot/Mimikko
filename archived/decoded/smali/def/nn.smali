.class public final Ldef/nn;
.super Ljava/lang/Object;
.source "BitmapPreFiller.java"


# instance fields
.field private final aCZ:Lcom/bumptech/glide/load/DecodeFormat;

.field private aDa:Ldef/nm;

.field private final auo:Ldef/ml;

.field private final aup:Ldef/ng;

.field private final handler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Ldef/ng;Ldef/ml;Lcom/bumptech/glide/load/DecodeFormat;)V
    .locals 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Ldef/nn;->handler:Landroid/os/Handler;

    .line 29
    iput-object p1, p0, Ldef/nn;->aup:Ldef/ng;

    .line 30
    iput-object p2, p0, Ldef/nn;->auo:Ldef/ml;

    .line 31
    iput-object p3, p0, Ldef/nn;->aCZ:Lcom/bumptech/glide/load/DecodeFormat;

    return-void
.end method

.method private static a(Ldef/np;)I
    .locals 2

    .line 81
    invoke-virtual {p0}, Ldef/np;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Ldef/np;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Ldef/np;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p0

    invoke-static {v0, v1, p0}, Ldef/rz;->i(IILandroid/graphics/Bitmap$Config;)I

    move-result p0

    return p0
.end method


# virtual methods
.method varargs a([Ldef/np;)Ldef/no;
    .locals 7
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation

    .line 59
    iget-object v0, p0, Ldef/nn;->aup:Ldef/ng;

    .line 60
    invoke-interface {v0}, Ldef/ng;->getMaxSize()J

    move-result-wide v0

    iget-object v2, p0, Ldef/nn;->aup:Ldef/ng;

    invoke-interface {v2}, Ldef/ng;->yt()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iget-object v2, p0, Ldef/nn;->auo:Ldef/ml;

    invoke-interface {v2}, Ldef/ml;->getMaxSize()J

    move-result-wide v2

    add-long/2addr v0, v2

    .line 63
    array-length v2, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v6, p1, v4

    .line 64
    invoke-virtual {v6}, Ldef/np;->getWeight()I

    move-result v6

    add-int/2addr v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    long-to-float v0, v0

    int-to-float v1, v5

    div-float/2addr v0, v1

    .line 69
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 70
    array-length v2, p1

    :goto_1
    if-ge v3, v2, :cond_1

    aget-object v4, p1, v3

    .line 71
    invoke-virtual {v4}, Ldef/np;->getWeight()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 72
    invoke-static {v4}, Ldef/nn;->a(Ldef/np;)I

    move-result v6

    .line 73
    div-int/2addr v5, v6

    .line 74
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 77
    :cond_1
    new-instance p1, Ldef/no;

    invoke-direct {p1, v1}, Ldef/no;-><init>(Ljava/util/Map;)V

    return-object p1
.end method

.method public varargs b([Ldef/np$a;)V
    .locals 5

    .line 36
    iget-object v0, p0, Ldef/nn;->aDa:Ldef/nm;

    if-eqz v0, :cond_0

    .line 37
    iget-object v0, p0, Ldef/nn;->aDa:Ldef/nm;

    invoke-virtual {v0}, Ldef/nm;->cancel()V

    .line 40
    :cond_0
    array-length v0, p1

    new-array v0, v0, [Ldef/np;

    const/4 v1, 0x0

    .line 41
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_4

    .line 42
    aget-object v2, p1, v1

    .line 43
    invoke-virtual {v2}, Ldef/np$a;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    if-nez v3, :cond_3

    .line 46
    iget-object v3, p0, Ldef/nn;->aCZ:Lcom/bumptech/glide/load/DecodeFormat;

    sget-object v4, Lcom/bumptech/glide/load/DecodeFormat;->PREFER_ARGB_8888:Lcom/bumptech/glide/load/DecodeFormat;

    if-eq v3, v4, :cond_2

    iget-object v3, p0, Ldef/nn;->aCZ:Lcom/bumptech/glide/load/DecodeFormat;

    sget-object v4, Lcom/bumptech/glide/load/DecodeFormat;->PREFER_ARGB_8888_DISALLOW_HARDWARE:Lcom/bumptech/glide/load/DecodeFormat;

    if-ne v3, v4, :cond_1

    goto :goto_1

    .line 47
    :cond_1
    sget-object v3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    goto :goto_2

    :cond_2
    :goto_1
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 44
    :goto_2
    invoke-virtual {v2, v3}, Ldef/np$a;->e(Landroid/graphics/Bitmap$Config;)Ldef/np$a;

    .line 49
    :cond_3
    invoke-virtual {v2}, Ldef/np$a;->yL()Ldef/np;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 52
    :cond_4
    invoke-virtual {p0, v0}, Ldef/nn;->a([Ldef/np;)Ldef/no;

    move-result-object p1

    .line 53
    new-instance v0, Ldef/nm;

    iget-object v1, p0, Ldef/nn;->auo:Ldef/ml;

    iget-object v2, p0, Ldef/nn;->aup:Ldef/ng;

    invoke-direct {v0, v1, v2, p1}, Ldef/nm;-><init>(Ldef/ml;Ldef/ng;Ldef/no;)V

    iput-object v0, p0, Ldef/nn;->aDa:Ldef/nm;

    .line 54
    iget-object p1, p0, Ldef/nn;->handler:Landroid/os/Handler;

    iget-object v0, p0, Ldef/nn;->aDa:Ldef/nm;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
