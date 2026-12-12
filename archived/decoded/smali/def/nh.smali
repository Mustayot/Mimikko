.class public Ldef/nh;
.super Ljava/lang/Object;
.source "MemoryCacheAdapter.java"

# interfaces
.implements Ldef/ng;


# instance fields
.field private aBY:Ldef/ng$a;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/ng$a;)V
    .locals 0
    .param p1    # Ldef/ng$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 47
    iput-object p1, p0, Ldef/nh;->aBY:Ldef/ng$a;

    return-void
.end method

.method public ac(F)V
    .locals 0

    return-void
.end method

.method public b(Lcom/bumptech/glide/load/d;Lcom/bumptech/glide/load/engine/t;)Lcom/bumptech/glide/load/engine/t;
    .locals 0
    .param p1    # Lcom/bumptech/glide/load/d;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/engine/t;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/d;",
            "Lcom/bumptech/glide/load/engine/t<",
            "*>;)",
            "Lcom/bumptech/glide/load/engine/t<",
            "*>;"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 40
    iget-object p1, p0, Ldef/nh;->aBY:Ldef/ng$a;

    invoke-interface {p1, p2}, Ldef/ng$a;->e(Lcom/bumptech/glide/load/engine/t;)V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public cg(I)V
    .locals 0

    return-void
.end method

.method public g(Lcom/bumptech/glide/load/d;)Lcom/bumptech/glide/load/engine/t;
    .locals 0
    .param p1    # Lcom/bumptech/glide/load/d;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/d;",
            ")",
            "Lcom/bumptech/glide/load/engine/t<",
            "*>;"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public getMaxSize()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public vL()V
    .locals 0

    return-void
.end method

.method public yt()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method
