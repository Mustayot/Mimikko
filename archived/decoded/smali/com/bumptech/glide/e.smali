.class public final Lcom/bumptech/glide/e;
.super Ljava/lang/Object;
.source "GlideBuilder.java"


# instance fields
.field private auA:Ldef/nk;

.field private auB:Ldef/mx$a;

.field private auC:Ldef/ni;

.field private auD:I

.field private auE:Lcom/bumptech/glide/request/g;

.field private auF:Lcom/bumptech/glide/manager/k$a;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private auG:Ldef/nk;

.field private auH:Z

.field private aun:Lcom/bumptech/glide/load/engine/i;

.field private auo:Ldef/ml;

.field private aup:Ldef/ng;

.field private aut:Ldef/mi;

.field private auv:Lcom/bumptech/glide/manager/d;

.field private final auy:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/bumptech/glide/m<",
            "**>;>;"
        }
    .end annotation
.end field

.field private auz:Ldef/nk;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Landroid/support/v4/util/ArrayMap;

    invoke-direct {v0}, Landroid/support/v4/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/bumptech/glide/e;->auy:Ljava/util/Map;

    const/4 v0, 0x4

    .line 43
    iput v0, p0, Lcom/bumptech/glide/e;->auD:I

    .line 44
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    iput-object v0, p0, Lcom/bumptech/glide/e;->auE:Lcom/bumptech/glide/request/g;

    return-void
.end method


# virtual methods
.method a(Lcom/bumptech/glide/load/engine/i;)Lcom/bumptech/glide/e;
    .locals 0

    .line 381
    iput-object p1, p0, Lcom/bumptech/glide/e;->aun:Lcom/bumptech/glide/load/engine/i;

    return-object p0
.end method

.method public a(Lcom/bumptech/glide/manager/d;)Lcom/bumptech/glide/e;
    .locals 0
    .param p1    # Lcom/bumptech/glide/manager/d;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 282
    iput-object p1, p0, Lcom/bumptech/glide/e;->auv:Lcom/bumptech/glide/manager/d;

    return-object p0
.end method

.method public a(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/e;
    .locals 0
    .param p1    # Lcom/bumptech/glide/request/g;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 207
    iput-object p1, p0, Lcom/bumptech/glide/e;->auE:Lcom/bumptech/glide/request/g;

    return-object p0
.end method

.method public a(Ldef/mi;)Lcom/bumptech/glide/e;
    .locals 0
    .param p1    # Ldef/mi;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 72
    iput-object p1, p0, Lcom/bumptech/glide/e;->aut:Ldef/mi;

    return-object p0
.end method

.method public a(Ldef/ml;)Lcom/bumptech/glide/e;
    .locals 0
    .param p1    # Ldef/ml;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 59
    iput-object p1, p0, Lcom/bumptech/glide/e;->auo:Ldef/ml;

    return-object p0
.end method

.method public a(Ldef/mx$a;)Lcom/bumptech/glide/e;
    .locals 0
    .param p1    # Ldef/mx$a;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 103
    iput-object p1, p0, Lcom/bumptech/glide/e;->auB:Ldef/mx$a;

    return-object p0
.end method

.method public a(Ldef/ng;)Lcom/bumptech/glide/e;
    .locals 0
    .param p1    # Ldef/ng;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 87
    iput-object p1, p0, Lcom/bumptech/glide/e;->aup:Ldef/ng;

    return-object p0
.end method

.method public a(Ldef/ni$a;)Lcom/bumptech/glide/e;
    .locals 0
    .param p1    # Ldef/ni$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 249
    invoke-virtual {p1}, Ldef/ni$a;->yx()Ldef/ni;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bumptech/glide/e;->a(Ldef/ni;)Lcom/bumptech/glide/e;

    move-result-object p1

    return-object p1
.end method

.method public a(Ldef/ni;)Lcom/bumptech/glide/e;
    .locals 0
    .param p1    # Ldef/ni;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 266
    iput-object p1, p0, Lcom/bumptech/glide/e;->auC:Ldef/ni;

    return-object p0
.end method

.method public a(Ldef/nk;)Lcom/bumptech/glide/e;
    .locals 0
    .param p1    # Ldef/nk;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 126
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/e;->b(Ldef/nk;)Lcom/bumptech/glide/e;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Class;Lcom/bumptech/glide/m;)Lcom/bumptech/glide/e;
    .locals 1
    .param p1    # Ljava/lang/Class;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/m;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lcom/bumptech/glide/m<",
            "*TT;>;)",
            "Lcom/bumptech/glide/e;"
        }
    .end annotation

    .line 232
    iget-object v0, p0, Lcom/bumptech/glide/e;->auy:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method a(Lcom/bumptech/glide/manager/k$a;)V
    .locals 0
    .param p1    # Lcom/bumptech/glide/manager/k$a;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 376
    iput-object p1, p0, Lcom/bumptech/glide/e;->auF:Lcom/bumptech/glide/manager/k$a;

    return-void
.end method

.method public b(Ldef/nk;)Lcom/bumptech/glide/e;
    .locals 0
    .param p1    # Ldef/nk;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 148
    iput-object p1, p0, Lcom/bumptech/glide/e;->auz:Ldef/nk;

    return-object p0
.end method

.method public bc(Z)Lcom/bumptech/glide/e;
    .locals 0
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 371
    iput-boolean p1, p0, Lcom/bumptech/glide/e;->auH:Z

    return-object p0
.end method

.method be(Landroid/content/Context;)Lcom/bumptech/glide/d;
    .locals 12
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 387
    iget-object v0, p0, Lcom/bumptech/glide/e;->auz:Ldef/nk;

    if-nez v0, :cond_0

    .line 388
    invoke-static {}, Ldef/nk;->yC()Ldef/nk;

    move-result-object v0

    iput-object v0, p0, Lcom/bumptech/glide/e;->auz:Ldef/nk;

    .line 391
    :cond_0
    iget-object v0, p0, Lcom/bumptech/glide/e;->auA:Ldef/nk;

    if-nez v0, :cond_1

    .line 392
    invoke-static {}, Ldef/nk;->yB()Ldef/nk;

    move-result-object v0

    iput-object v0, p0, Lcom/bumptech/glide/e;->auA:Ldef/nk;

    .line 395
    :cond_1
    iget-object v0, p0, Lcom/bumptech/glide/e;->auG:Ldef/nk;

    if-nez v0, :cond_2

    .line 396
    invoke-static {}, Ldef/nk;->yE()Ldef/nk;

    move-result-object v0

    iput-object v0, p0, Lcom/bumptech/glide/e;->auG:Ldef/nk;

    .line 399
    :cond_2
    iget-object v0, p0, Lcom/bumptech/glide/e;->auC:Ldef/ni;

    if-nez v0, :cond_3

    .line 400
    new-instance v0, Ldef/ni$a;

    invoke-direct {v0, p1}, Ldef/ni$a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Ldef/ni$a;->yx()Ldef/ni;

    move-result-object v0

    iput-object v0, p0, Lcom/bumptech/glide/e;->auC:Ldef/ni;

    .line 403
    :cond_3
    iget-object v0, p0, Lcom/bumptech/glide/e;->auv:Lcom/bumptech/glide/manager/d;

    if-nez v0, :cond_4

    .line 404
    new-instance v0, Lcom/bumptech/glide/manager/f;

    invoke-direct {v0}, Lcom/bumptech/glide/manager/f;-><init>()V

    iput-object v0, p0, Lcom/bumptech/glide/e;->auv:Lcom/bumptech/glide/manager/d;

    .line 407
    :cond_4
    iget-object v0, p0, Lcom/bumptech/glide/e;->auo:Ldef/ml;

    if-nez v0, :cond_6

    .line 408
    iget-object v0, p0, Lcom/bumptech/glide/e;->auC:Ldef/ni;

    invoke-virtual {v0}, Ldef/ni;->yv()I

    move-result v0

    if-lez v0, :cond_5

    .line 410
    new-instance v2, Ldef/mr;

    int-to-long v3, v0

    invoke-direct {v2, v3, v4}, Ldef/mr;-><init>(J)V

    iput-object v2, p0, Lcom/bumptech/glide/e;->auo:Ldef/ml;

    goto :goto_0

    .line 412
    :cond_5
    new-instance v0, Ldef/mm;

    invoke-direct {v0}, Ldef/mm;-><init>()V

    iput-object v0, p0, Lcom/bumptech/glide/e;->auo:Ldef/ml;

    .line 416
    :cond_6
    :goto_0
    iget-object v0, p0, Lcom/bumptech/glide/e;->aut:Ldef/mi;

    if-nez v0, :cond_7

    .line 417
    new-instance v0, Ldef/mq;

    iget-object v2, p0, Lcom/bumptech/glide/e;->auC:Ldef/ni;

    invoke-virtual {v2}, Ldef/ni;->yw()I

    move-result v2

    invoke-direct {v0, v2}, Ldef/mq;-><init>(I)V

    iput-object v0, p0, Lcom/bumptech/glide/e;->aut:Ldef/mi;

    .line 420
    :cond_7
    iget-object v0, p0, Lcom/bumptech/glide/e;->aup:Ldef/ng;

    if-nez v0, :cond_8

    .line 421
    new-instance v0, Ldef/nf;

    iget-object v2, p0, Lcom/bumptech/glide/e;->auC:Ldef/ni;

    invoke-virtual {v2}, Ldef/ni;->yu()I

    move-result v2

    int-to-long v2, v2

    invoke-direct {v0, v2, v3}, Ldef/nf;-><init>(J)V

    iput-object v0, p0, Lcom/bumptech/glide/e;->aup:Ldef/ng;

    .line 424
    :cond_8
    iget-object v0, p0, Lcom/bumptech/glide/e;->auB:Ldef/mx$a;

    if-nez v0, :cond_9

    .line 425
    new-instance v0, Ldef/ne;

    invoke-direct {v0, p1}, Ldef/ne;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bumptech/glide/e;->auB:Ldef/mx$a;

    .line 428
    :cond_9
    iget-object v0, p0, Lcom/bumptech/glide/e;->aun:Lcom/bumptech/glide/load/engine/i;

    if-nez v0, :cond_a

    .line 429
    new-instance v0, Lcom/bumptech/glide/load/engine/i;

    iget-object v3, p0, Lcom/bumptech/glide/e;->aup:Ldef/ng;

    iget-object v4, p0, Lcom/bumptech/glide/e;->auB:Ldef/mx$a;

    iget-object v5, p0, Lcom/bumptech/glide/e;->auA:Ldef/nk;

    iget-object v6, p0, Lcom/bumptech/glide/e;->auz:Ldef/nk;

    .line 435
    invoke-static {}, Ldef/nk;->yD()Ldef/nk;

    move-result-object v7

    .line 436
    invoke-static {}, Ldef/nk;->yE()Ldef/nk;

    move-result-object v8

    iget-boolean v9, p0, Lcom/bumptech/glide/e;->auH:Z

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lcom/bumptech/glide/load/engine/i;-><init>(Ldef/ng;Ldef/mx$a;Ldef/nk;Ldef/nk;Ldef/nk;Ldef/nk;Z)V

    iput-object v0, p0, Lcom/bumptech/glide/e;->aun:Lcom/bumptech/glide/load/engine/i;

    .line 440
    :cond_a
    new-instance v6, Lcom/bumptech/glide/manager/k;

    iget-object v0, p0, Lcom/bumptech/glide/e;->auF:Lcom/bumptech/glide/manager/k$a;

    invoke-direct {v6, v0}, Lcom/bumptech/glide/manager/k;-><init>(Lcom/bumptech/glide/manager/k$a;)V

    .line 443
    new-instance v11, Lcom/bumptech/glide/d;

    iget-object v2, p0, Lcom/bumptech/glide/e;->aun:Lcom/bumptech/glide/load/engine/i;

    iget-object v3, p0, Lcom/bumptech/glide/e;->aup:Ldef/ng;

    iget-object v4, p0, Lcom/bumptech/glide/e;->auo:Ldef/ml;

    iget-object v5, p0, Lcom/bumptech/glide/e;->aut:Ldef/mi;

    iget-object v7, p0, Lcom/bumptech/glide/e;->auv:Lcom/bumptech/glide/manager/d;

    iget v8, p0, Lcom/bumptech/glide/e;->auD:I

    iget-object v0, p0, Lcom/bumptech/glide/e;->auE:Lcom/bumptech/glide/request/g;

    .line 452
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AE()Lcom/bumptech/glide/request/g;

    move-result-object v9

    iget-object v10, p0, Lcom/bumptech/glide/e;->auy:Ljava/util/Map;

    move-object v0, v11

    move-object v1, p1

    invoke-direct/range {v0 .. v10}, Lcom/bumptech/glide/d;-><init>(Landroid/content/Context;Lcom/bumptech/glide/load/engine/i;Ldef/ng;Ldef/ml;Ldef/mi;Lcom/bumptech/glide/manager/k;Lcom/bumptech/glide/manager/d;ILcom/bumptech/glide/request/g;Ljava/util/Map;)V

    return-object v11
.end method

.method public c(Ldef/nk;)Lcom/bumptech/glide/e;
    .locals 0
    .param p1    # Ldef/nk;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 171
    iput-object p1, p0, Lcom/bumptech/glide/e;->auA:Ldef/nk;

    return-object p0
.end method

.method public ch(I)Lcom/bumptech/glide/e;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    const/4 v0, 0x2

    if-lt p1, v0, :cond_0

    const/4 v0, 0x6

    if-gt p1, v0, :cond_0

    .line 319
    iput p1, p0, Lcom/bumptech/glide/e;->auD:I

    return-object p0

    .line 316
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Log level must be one of Log.VERBOSE, Log.DEBUG, Log.INFO, Log.WARN, or Log.ERROR"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public d(Ldef/nk;)Lcom/bumptech/glide/e;
    .locals 0
    .param p1    # Ldef/nk;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 191
    iput-object p1, p0, Lcom/bumptech/glide/e;->auG:Ldef/nk;

    return-object p0
.end method
