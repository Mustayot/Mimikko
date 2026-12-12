.class public abstract Ldef/bot;
.super Landroid/widget/BaseAdapter;
.source "QueryAdapter.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/widget/BaseAdapter;",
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

    .line 72
    invoke-direct {p0, v0}, Ldef/bot;-><init>(Lio/requery/meta/r;)V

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

    .line 65
    invoke-interface {p1, p2}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object p1

    invoke-direct {p0, p1}, Ldef/bot;-><init>(Lio/requery/meta/r;)V

    return-void
.end method

.method protected constructor <init>(Lio/requery/meta/r;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/r<",
            "TE;>;)V"
        }
    .end annotation

    .line 80
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 81
    :cond_0
    invoke-interface {p1}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Ldef/bot;->dCX:Ldef/bts;

    .line 82
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Ldef/bot;->handler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic a(Ldef/bot;)Landroid/os/Handler;
    .locals 0

    .line 49
    iget-object p0, p0, Ldef/bot;->handler:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public abstract a(Ljava/lang/Object;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Landroid/view/View;",
            "Landroid/view/ViewGroup;",
            ")",
            "Landroid/view/View;"
        }
    .end annotation
.end method

.method public a(Lio/requery/sql/az;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/az<",
            "TE;>;)V"
        }
    .end annotation

    .line 117
    invoke-virtual {p0}, Ldef/bot;->close()V

    .line 118
    iput-object p1, p0, Ldef/bot;->dCY:Lio/requery/sql/az;

    .line 119
    invoke-virtual {p0}, Ldef/bot;->notifyDataSetChanged()V

    return-void
.end method

.method public aGa()V
    .locals 2

    .line 129
    iget-object v0, p0, Ldef/bot;->executor:Ljava/util/concurrent/ExecutorService;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 130
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Ldef/bot;->executor:Ljava/util/concurrent/ExecutorService;

    .line 131
    iput-boolean v1, p0, Ldef/bot;->dCZ:Z

    .line 133
    :cond_0
    iget-object v0, p0, Ldef/bot;->dDa:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/bot;->dDa:Ljava/util/concurrent/Future;

    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    if-nez v0, :cond_1

    .line 134
    iget-object v0, p0, Ldef/bot;->dDa:Ljava/util/concurrent/Future;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 136
    :cond_1
    iget-object v0, p0, Ldef/bot;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Ldef/bot$1;

    invoke-direct {v1, p0}, Ldef/bot$1;-><init>(Ldef/bot;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Ldef/bot;->dDa:Ljava/util/concurrent/Future;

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

.method public b(Ljava/util/concurrent/ExecutorService;)V
    .locals 1

    .line 105
    iget-boolean v0, p0, Ldef/bot;->dCZ:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bot;->executor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_0

    .line 106
    iget-object v0, p0, Ldef/bot;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 108
    :cond_0
    iput-object p1, p0, Ldef/bot;->executor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public close()V
    .locals 2

    .line 90
    iget-object v0, p0, Ldef/bot;->dDa:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Ldef/bot;->dDa:Ljava/util/concurrent/Future;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 93
    :cond_0
    iget-object v0, p0, Ldef/bot;->dCY:Lio/requery/sql/az;

    if-eqz v0, :cond_1

    .line 94
    iget-object v0, p0, Ldef/bot;->dCY:Lio/requery/sql/az;

    invoke-virtual {v0}, Lio/requery/sql/az;->close()V

    const/4 v0, 0x0

    .line 95
    iput-object v0, p0, Ldef/bot;->dCY:Lio/requery/sql/az;

    :cond_1
    return-void
.end method

.method public getCount()I
    .locals 2

    .line 198
    iget-object v0, p0, Ldef/bot;->dCY:Lio/requery/sql/az;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 202
    :cond_0
    :try_start_0
    iget-object v0, p0, Ldef/bot;->dCY:Lio/requery/sql/az;

    const-class v1, Landroid/database/Cursor;

    invoke-virtual {v0, v1}, Lio/requery/sql/az;->unwrap(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;

    .line 203
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v0
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 205
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    .line 163
    iget-object v0, p0, Ldef/bot;->dCY:Lio/requery/sql/az;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 166
    :cond_0
    iget-object v0, p0, Ldef/bot;->dCY:Lio/requery/sql/az;

    invoke-virtual {v0, p1}, Lio/requery/sql/az;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 187
    iget-object v0, p0, Ldef/bot;->dCY:Lio/requery/sql/az;

    invoke-virtual {v0, p1}, Lio/requery/sql/az;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 189
    iget-object v0, p0, Ldef/bot;->dCX:Ldef/bts;

    if-eqz v0, :cond_0

    .line 190
    iget-object v0, p0, Ldef/bot;->dCX:Ldef/bts;

    invoke-interface {v0, p1}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/i;

    .line 191
    invoke-virtual {v0}, Lio/requery/proxy/i;->aHz()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 193
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    :goto_1
    int-to-long v0, p1

    goto :goto_2

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result p1

    goto :goto_1

    :goto_2
    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 171
    invoke-virtual {p0, p1}, Ldef/bot;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    .line 172
    invoke-virtual {p0, p1, p2, p3}, Ldef/bot;->a(Ljava/lang/Object;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
