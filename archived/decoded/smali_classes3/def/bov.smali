.class public abstract Ldef/bov;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "QueryRecyclerAdapter.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        "VH:",
        "Landroid/support/v7/widget/RecyclerView$ViewHolder;",
        ">",
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "TVH;>;",
        "Ljava/io/Closeable;"
    }
.end annotation


# instance fields
.field private final dCX:Ldef/bts;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bts<",
            "TE;",
            "Lio/requery/proxy/i<",
            "TE;>;>;"
        }
    .end annotation
.end field

.field private dCY:Lio/requery/sql/az;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/sql/az<",
            "TE;>;"
        }
    .end annotation
.end field

.field private dCZ:Z

.field private dDa:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "Lio/requery/query/aj<",
            "TE;>;>;"
        }
    .end annotation
.end field

.field private executor:Ljava/util/concurrent/ExecutorService;

.field private final handler:Landroid/os/Handler;


# direct methods
.method protected constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 73
    invoke-direct {p0, v0}, Ldef/bov;-><init>(Lio/requery/meta/r;)V

    return-void
.end method

.method protected constructor <init>(Lio/requery/meta/f;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/f;",
            "Ljava/lang/Class<",
            "TE;>;)V"
        }
    .end annotation

    .line 66
    invoke-interface {p1, p2}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object p1

    invoke-direct {p0, p1}, Ldef/bov;-><init>(Lio/requery/meta/r;)V

    return-void
.end method

.method protected constructor <init>(Lio/requery/meta/r;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/r<",
            "TE;>;)V"
        }
    .end annotation

    .line 81
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    const/4 v0, 0x1

    .line 82
    invoke-virtual {p0, v0}, Ldef/bov;->setHasStableIds(Z)V

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 83
    :cond_0
    invoke-interface {p1}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Ldef/bov;->dCX:Ldef/bts;

    .line 84
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Ldef/bov;->handler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic a(Ldef/bov;)Landroid/os/Handler;
    .locals 0

    .line 49
    iget-object p0, p0, Ldef/bov;->handler:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public a(Lio/requery/sql/az;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/az<",
            "TE;>;)V"
        }
    .end annotation

    .line 127
    iget-object v0, p0, Ldef/bov;->dCY:Lio/requery/sql/az;

    if-eqz v0, :cond_0

    .line 128
    iget-object v0, p0, Ldef/bov;->dCY:Lio/requery/sql/az;

    invoke-virtual {v0}, Lio/requery/sql/az;->close()V

    .line 130
    :cond_0
    iput-object p1, p0, Ldef/bov;->dCY:Lio/requery/sql/az;

    .line 131
    invoke-virtual {p0}, Ldef/bov;->notifyDataSetChanged()V

    return-void
.end method

.method public abstract a(Ljava/lang/Object;Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;TVH;I)V"
        }
    .end annotation
.end method

.method public aGa()V
    .locals 2

    .line 141
    iget-object v0, p0, Ldef/bov;->executor:Ljava/util/concurrent/ExecutorService;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 142
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Ldef/bov;->executor:Ljava/util/concurrent/ExecutorService;

    .line 143
    iput-boolean v1, p0, Ldef/bov;->dCZ:Z

    .line 145
    :cond_0
    iget-object v0, p0, Ldef/bov;->dDa:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/bov;->dDa:Ljava/util/concurrent/Future;

    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    if-nez v0, :cond_1

    .line 146
    iget-object v0, p0, Ldef/bov;->dDa:Ljava/util/concurrent/Future;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 148
    :cond_1
    iget-object v0, p0, Ldef/bov;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Ldef/bov$1;

    invoke-direct {v1, p0}, Ldef/bov$1;-><init>(Ldef/bov;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Ldef/bov;->dDa:Ljava/util/concurrent/Future;

    return-void
.end method

.method public abstract aGb()Lio/requery/query/aj;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/aj<",
            "TE;>;"
        }
    .end annotation
.end method

.method protected aGe()Lio/requery/sql/az;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/sql/az<",
            "TE;>;"
        }
    .end annotation

    .line 106
    iget-object v0, p0, Ldef/bov;->dCY:Lio/requery/sql/az;

    return-object v0
.end method

.method public b(Ljava/util/concurrent/ExecutorService;)V
    .locals 1

    .line 115
    iget-boolean v0, p0, Ldef/bov;->dCZ:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bov;->executor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_0

    .line 116
    iget-object v0, p0, Ldef/bov;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 118
    :cond_0
    iput-object p1, p0, Ldef/bov;->executor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method protected bC(Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)I"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public close()V
    .locals 2

    .line 92
    iget-object v0, p0, Ldef/bov;->dDa:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_0

    .line 93
    iget-object v0, p0, Ldef/bov;->dDa:Ljava/util/concurrent/Future;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 95
    :cond_0
    iget-object v0, p0, Ldef/bov;->dCY:Lio/requery/sql/az;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 96
    iget-object v0, p0, Ldef/bov;->dCY:Lio/requery/sql/az;

    invoke-virtual {v0}, Lio/requery/sql/az;->close()V

    .line 97
    iput-object v1, p0, Ldef/bov;->dCY:Lio/requery/sql/az;

    .line 99
    :cond_1
    invoke-virtual {p0, v1}, Ldef/bov;->b(Ljava/util/concurrent/ExecutorService;)V

    return-void
.end method

.method public getItemCount()I
    .locals 2

    .line 207
    iget-object v0, p0, Ldef/bov;->dCY:Lio/requery/sql/az;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 211
    :cond_0
    :try_start_0
    iget-object v0, p0, Ldef/bov;->dCY:Lio/requery/sql/az;

    const-class v1, Landroid/database/Cursor;

    invoke-virtual {v0, v1}, Lio/requery/sql/az;->unwrap(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;

    .line 212
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v0
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 214
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getItemId(I)J
    .locals 2

    .line 193
    iget-object v0, p0, Ldef/bov;->dCY:Lio/requery/sql/az;

    invoke-virtual {v0, p1}, Lio/requery/sql/az;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    const/4 v0, 0x0

    .line 198
    iget-object v1, p0, Ldef/bov;->dCX:Ldef/bts;

    if-eqz v1, :cond_0

    .line 199
    iget-object v0, p0, Ldef/bov;->dCX:Ldef/bts;

    invoke-interface {v0, p1}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/i;

    .line 200
    invoke-virtual {v0}, Lio/requery/proxy/i;->aHz()Ljava/lang/Object;

    move-result-object v0

    :cond_0
    if-nez v0, :cond_1

    .line 202
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    :goto_0
    int-to-long v0, p1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result p1

    goto :goto_0

    :goto_1
    return-wide v0

    .line 195
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 220
    iget-object v0, p0, Ldef/bov;->dCY:Lio/requery/sql/az;

    invoke-virtual {v0, p1}, Lio/requery/sql/az;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 221
    invoke-virtual {p0, p1}, Ldef/bov;->bC(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;I)V"
        }
    .end annotation

    .line 177
    iget-object v0, p0, Ldef/bov;->dCY:Lio/requery/sql/az;

    invoke-virtual {v0, p2}, Lio/requery/sql/az;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 178
    invoke-virtual {p0, v0, p1, p2}, Ldef/bov;->a(Ljava/lang/Object;Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V

    return-void
.end method

.method public onDetachedFromRecyclerView(Landroid/support/v7/widget/RecyclerView;)V
    .locals 0

    .line 236
    invoke-super {p0, p1}, Landroid/support/v7/widget/RecyclerView$Adapter;->onDetachedFromRecyclerView(Landroid/support/v7/widget/RecyclerView;)V

    .line 237
    invoke-virtual {p0}, Ldef/bov;->close()V

    const/4 p1, 0x0

    .line 238
    invoke-virtual {p0, p1}, Ldef/bov;->b(Ljava/util/concurrent/ExecutorService;)V

    return-void
.end method
