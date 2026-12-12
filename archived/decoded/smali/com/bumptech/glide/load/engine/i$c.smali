.class Lcom/bumptech/glide/load/engine/i$c;
.super Ljava/lang/Object;
.source "Engine.java"

# interfaces
.implements Lcom/bumptech/glide/load/engine/DecodeJob$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bumptech/glide/load/engine/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# instance fields
.field private final aAc:Ldef/mx$a;

.field private volatile aAd:Ldef/mx;


# direct methods
.method constructor <init>(Ldef/mx$a;)V
    .locals 0

    .line 366
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 367
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/i$c;->aAc:Ldef/mx$a;

    return-void
.end method


# virtual methods
.method declared-synchronized xN()V
    .locals 1
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation

    monitor-enter p0

    .line 372
    :try_start_0
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/i$c;->aAd:Ldef/mx;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 373
    monitor-exit p0

    return-void

    .line 375
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/i$c;->aAd:Ldef/mx;

    invoke-interface {v0}, Ldef/mx;->clear()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 376
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 371
    monitor-exit p0

    throw v0
.end method

.method public xj()Ldef/mx;
    .locals 1

    .line 380
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/i$c;->aAd:Ldef/mx;

    if-nez v0, :cond_2

    .line 381
    monitor-enter p0

    .line 382
    :try_start_0
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/i$c;->aAd:Ldef/mx;

    if-nez v0, :cond_0

    .line 383
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/i$c;->aAc:Ldef/mx$a;

    invoke-interface {v0}, Ldef/mx$a;->yn()Ldef/mx;

    move-result-object v0

    iput-object v0, p0, Lcom/bumptech/glide/load/engine/i$c;->aAd:Ldef/mx;

    .line 385
    :cond_0
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/i$c;->aAd:Ldef/mx;

    if-nez v0, :cond_1

    .line 386
    new-instance v0, Ldef/my;

    invoke-direct {v0}, Ldef/my;-><init>()V

    iput-object v0, p0, Lcom/bumptech/glide/load/engine/i$c;->aAd:Ldef/mx;

    .line 388
    :cond_1
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 390
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/i$c;->aAd:Ldef/mx;

    return-object v0
.end method
