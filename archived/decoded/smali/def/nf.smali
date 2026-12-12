.class public Ldef/nf;
.super Ldef/ru;
.source "LruResourceCache.java"

# interfaces
.implements Ldef/ng;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/ru<",
        "Lcom/bumptech/glide/load/d;",
        "Lcom/bumptech/glide/load/engine/t<",
        "*>;>;",
        "Ldef/ng;"
    }
.end annotation


# instance fields
.field private aBY:Ldef/ng$a;


# direct methods
.method public constructor <init>(J)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Ldef/ru;-><init>(J)V

    return-void
.end method


# virtual methods
.method protected synthetic L(Ljava/lang/Object;)I
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 13
    check-cast p1, Lcom/bumptech/glide/load/engine/t;

    invoke-virtual {p0, p1}, Ldef/nf;->i(Lcom/bumptech/glide/load/engine/t;)I

    move-result p1

    return p1
.end method

.method protected a(Lcom/bumptech/glide/load/d;Lcom/bumptech/glide/load/engine/t;)V
    .locals 0
    .param p1    # Lcom/bumptech/glide/load/d;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/engine/t;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/d;",
            "Lcom/bumptech/glide/load/engine/t<",
            "*>;)V"
        }
    .end annotation

    .line 32
    iget-object p1, p0, Ldef/nf;->aBY:Ldef/ng$a;

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 33
    iget-object p1, p0, Ldef/nf;->aBY:Ldef/ng$a;

    invoke-interface {p1, p2}, Ldef/ng$a;->e(Lcom/bumptech/glide/load/engine/t;)V

    :cond_0
    return-void
.end method

.method public a(Ldef/ng$a;)V
    .locals 0
    .param p1    # Ldef/ng$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 27
    iput-object p1, p0, Ldef/nf;->aBY:Ldef/ng$a;

    return-void
.end method

.method public synthetic b(Lcom/bumptech/glide/load/d;Lcom/bumptech/glide/load/engine/t;)Lcom/bumptech/glide/load/engine/t;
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

    .line 13
    invoke-super {p0, p1, p2}, Ldef/ru;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bumptech/glide/load/engine/t;

    return-object p1
.end method

.method public cg(I)V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation

    const/16 v0, 0x28

    if-lt p1, v0, :cond_0

    .line 52
    invoke-virtual {p0}, Ldef/nf;->vL()V

    goto :goto_0

    :cond_0
    const/16 v0, 0x14

    if-ge p1, v0, :cond_1

    const/16 v0, 0xf

    if-ne p1, v0, :cond_2

    .line 58
    :cond_1
    invoke-virtual {p0}, Ldef/nf;->getMaxSize()J

    move-result-wide v0

    const-wide/16 v2, 0x2

    div-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Ldef/nf;->X(J)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected synthetic e(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 13
    check-cast p1, Lcom/bumptech/glide/load/d;

    check-cast p2, Lcom/bumptech/glide/load/engine/t;

    invoke-virtual {p0, p1, p2}, Ldef/nf;->a(Lcom/bumptech/glide/load/d;Lcom/bumptech/glide/load/engine/t;)V

    return-void
.end method

.method public synthetic g(Lcom/bumptech/glide/load/d;)Lcom/bumptech/glide/load/engine/t;
    .locals 0
    .param p1    # Lcom/bumptech/glide/load/d;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 13
    invoke-super {p0, p1}, Ldef/ru;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bumptech/glide/load/engine/t;

    return-object p1
.end method

.method protected i(Lcom/bumptech/glide/load/engine/t;)I
    .locals 0
    .param p1    # Lcom/bumptech/glide/load/engine/t;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/engine/t<",
            "*>;)I"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 40
    invoke-super {p0, p1}, Ldef/ru;->L(Ljava/lang/Object;)I

    move-result p1

    return p1

    .line 42
    :cond_0
    invoke-interface {p1}, Lcom/bumptech/glide/load/engine/t;->getSize()I

    move-result p1

    return p1
.end method
