.class Ldef/og$a;
.super Ljava/lang/Object;
.source "MultiModelLoader.java"

# interfaces
.implements Ldef/lr;
.implements Ldef/lr$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/og;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Data:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/lr<",
        "TData;>;",
        "Ldef/lr$a<",
        "TData;>;"
    }
.end annotation


# instance fields
.field private final aDV:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/lr<",
            "TData;>;>;"
        }
    .end annotation
.end field

.field private aDW:Ldef/lr$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/lr$a<",
            "-TData;>;"
        }
    .end annotation
.end field

.field private final avm:Landroid/support/v4/util/Pools$Pool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/Pools$Pool<",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;>;"
        }
    .end annotation
.end field

.field private ayV:Lcom/bumptech/glide/Priority;

.field private currentIndex:I

.field private exceptions:Ljava/util/List;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Landroid/support/v4/util/Pools$Pool;)V
    .locals 0
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/support/v4/util/Pools$Pool;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/lr<",
            "TData;>;>;",
            "Landroid/support/v4/util/Pools$Pool<",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;>;)V"
        }
    .end annotation

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    iput-object p2, p0, Ldef/og$a;->avm:Landroid/support/v4/util/Pools$Pool;

    .line 88
    invoke-static {p1}, Ldef/rx;->c(Ljava/util/Collection;)Ljava/util/Collection;

    .line 89
    iput-object p1, p0, Ldef/og$a;->aDV:Ljava/util/List;

    const/4 p1, 0x0

    .line 90
    iput p1, p0, Ldef/og$a;->currentIndex:I

    return-void
.end method

.method private yY()V
    .locals 5

    .line 148
    iget v0, p0, Ldef/og$a;->currentIndex:I

    iget-object v1, p0, Ldef/og$a;->aDV:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    .line 149
    iget v0, p0, Ldef/og$a;->currentIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldef/og$a;->currentIndex:I

    .line 150
    iget-object v0, p0, Ldef/og$a;->ayV:Lcom/bumptech/glide/Priority;

    iget-object v1, p0, Ldef/og$a;->aDW:Ldef/lr$a;

    invoke-virtual {p0, v0, v1}, Ldef/og$a;->a(Lcom/bumptech/glide/Priority;Ldef/lr$a;)V

    goto :goto_0

    .line 152
    :cond_0
    iget-object v0, p0, Ldef/og$a;->exceptions:Ljava/util/List;

    invoke-static {v0}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    iget-object v0, p0, Ldef/og$a;->aDW:Ldef/lr$a;

    new-instance v1, Lcom/bumptech/glide/load/engine/o;

    const-string v2, "Fetch failed"

    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, p0, Ldef/og$a;->exceptions:Ljava/util/List;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v1, v2, v3}, Lcom/bumptech/glide/load/engine/o;-><init>(Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {v0, v1}, Ldef/lr$a;->d(Ljava/lang/Exception;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public G(Ljava/lang/Object;)V
    .locals 1
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TData;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 135
    iget-object v0, p0, Ldef/og$a;->aDW:Ldef/lr$a;

    invoke-interface {v0, p1}, Ldef/lr$a;->G(Ljava/lang/Object;)V

    goto :goto_0

    .line 137
    :cond_0
    invoke-direct {p0}, Ldef/og$a;->yY()V

    :goto_0
    return-void
.end method

.method public a(Lcom/bumptech/glide/Priority;Ldef/lr$a;)V
    .locals 1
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
            "-TData;>;)V"
        }
    .end annotation

    .line 96
    iput-object p1, p0, Ldef/og$a;->ayV:Lcom/bumptech/glide/Priority;

    .line 97
    iput-object p2, p0, Ldef/og$a;->aDW:Ldef/lr$a;

    .line 98
    iget-object p2, p0, Ldef/og$a;->avm:Landroid/support/v4/util/Pools$Pool;

    invoke-interface {p2}, Landroid/support/v4/util/Pools$Pool;->acquire()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    iput-object p2, p0, Ldef/og$a;->exceptions:Ljava/util/List;

    .line 99
    iget-object p2, p0, Ldef/og$a;->aDV:Ljava/util/List;

    iget v0, p0, Ldef/og$a;->currentIndex:I

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/lr;

    invoke-interface {p2, p1, p0}, Ldef/lr;->a(Lcom/bumptech/glide/Priority;Ldef/lr$a;)V

    return-void
.end method

.method public cancel()V
    .locals 2

    .line 115
    iget-object v0, p0, Ldef/og$a;->aDV:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/lr;

    .line 116
    invoke-interface {v1}, Ldef/lr;->cancel()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public cleanup()V
    .locals 2

    .line 104
    iget-object v0, p0, Ldef/og$a;->exceptions:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Ldef/og$a;->avm:Landroid/support/v4/util/Pools$Pool;

    iget-object v1, p0, Ldef/og$a;->exceptions:Ljava/util/List;

    invoke-interface {v0, v1}, Landroid/support/v4/util/Pools$Pool;->release(Ljava/lang/Object;)Z

    :cond_0
    const/4 v0, 0x0

    .line 107
    iput-object v0, p0, Ldef/og$a;->exceptions:Ljava/util/List;

    .line 108
    iget-object v0, p0, Ldef/og$a;->aDV:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/lr;

    .line 109
    invoke-interface {v1}, Ldef/lr;->cleanup()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public d(Ljava/lang/Exception;)V
    .locals 1
    .param p1    # Ljava/lang/Exception;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 143
    iget-object v0, p0, Ldef/og$a;->exceptions:Ljava/util/List;

    invoke-static {v0}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    invoke-direct {p0}, Ldef/og$a;->yY()V

    return-void
.end method

.method public wW()Ljava/lang/Class;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "TData;>;"
        }
    .end annotation

    .line 123
    iget-object v0, p0, Ldef/og$a;->aDV:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/lr;

    invoke-interface {v0}, Ldef/lr;->wW()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public wX()Lcom/bumptech/glide/load/DataSource;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 129
    iget-object v0, p0, Ldef/og$a;->aDV:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/lr;

    invoke-interface {v0}, Ldef/lr;->wX()Lcom/bumptech/glide/load/DataSource;

    move-result-object v0

    return-object v0
.end method
