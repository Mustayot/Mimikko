.class Lcom/bumptech/glide/load/engine/DecodeJob$e;
.super Ljava/lang/Object;
.source "DecodeJob.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bumptech/glide/load/engine/DecodeJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "e"
.end annotation


# instance fields
.field private azA:Z

.field private azB:Z

.field private azz:Z


# direct methods
.method constructor <init>()V
    .locals 0

    .line 611
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private bg(Z)Z
    .locals 1

    .line 635
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/DecodeJob$e;->azB:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/bumptech/glide/load/engine/DecodeJob$e;->azA:Z

    if-eqz p1, :cond_1

    :cond_0
    iget-boolean p1, p0, Lcom/bumptech/glide/load/engine/DecodeJob$e;->azz:Z

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method declared-synchronized bf(Z)Z
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    .line 614
    :try_start_0
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/DecodeJob$e;->azz:Z

    .line 615
    invoke-direct {p0, p1}, Lcom/bumptech/glide/load/engine/DecodeJob$e;->bg(Z)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    .line 613
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized reset()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 629
    :try_start_0
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/DecodeJob$e;->azA:Z

    .line 630
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/DecodeJob$e;->azz:Z

    .line 631
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/DecodeJob$e;->azB:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 632
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 628
    monitor-exit p0

    throw v0
.end method

.method declared-synchronized xG()Z
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    .line 619
    :try_start_0
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/DecodeJob$e;->azA:Z

    const/4 v0, 0x0

    .line 620
    invoke-direct {p0, v0}, Lcom/bumptech/glide/load/engine/DecodeJob$e;->bg(Z)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    .line 618
    monitor-exit p0

    throw v0
.end method

.method declared-synchronized xH()Z
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    .line 624
    :try_start_0
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/DecodeJob$e;->azB:Z

    const/4 v0, 0x0

    .line 625
    invoke-direct {p0, v0}, Lcom/bumptech/glide/load/engine/DecodeJob$e;->bg(Z)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    .line 623
    monitor-exit p0

    throw v0
.end method
