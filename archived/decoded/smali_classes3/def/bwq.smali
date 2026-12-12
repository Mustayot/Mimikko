.class public final Ldef/bwq;
.super Ljava/lang/Object;
.source "CoroutineIntrinsics.kt"


# annotations
.annotation build Ldef/bwz;
    name = "CoroutineIntrinsics"
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u001a*\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0001H\u0000\u001a \u0010\u0006\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0001\u00a8\u0006\u0007"
    }
    aMD = {
        "interceptContinuationIfNeeded",
        "Lkotlin/coroutines/experimental/Continuation;",
        "T",
        "context",
        "Lkotlin/coroutines/experimental/CoroutineContext;",
        "continuation",
        "normalizeContinuation",
        "kotlin-stdlib"
    }
    k = 0x2
.end annotation


# direct methods
.method public static final a(Ldef/bwe;Ldef/bwc;)Ldef/bwc;
    .locals 1
    .param p0    # Ldef/bwe;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p1    # Ldef/bwc;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/bwe;",
            "Ldef/bwc<",
            "-TT;>;)",
            "Ldef/bwc<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "context"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "continuation"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    sget-object v0, Ldef/bwd;->dOj:Ldef/bwd$b;

    check-cast v0, Ldef/bwe$c;

    invoke-interface {p0, v0}, Ldef/bwe;->a(Ldef/bwe$c;)Ldef/bwe$b;

    move-result-object p0

    check-cast p0, Ldef/bwd;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Ldef/bwd;->a(Ldef/bwc;)Ldef/bwc;

    move-result-object p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, p1

    :goto_0
    return-object p0
.end method

.method public static final d(Ldef/bwc;)Ldef/bwc;
    .locals 1
    .param p0    # Ldef/bwc;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/bwc<",
            "-TT;>;)",
            "Ldef/bwc<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "continuation"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    instance-of v0, p0, Ldef/bwp;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    move-object v0, p0

    :goto_0
    check-cast v0, Ldef/bwp;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ldef/bwp;->getFacade()Ldef/bwc;

    move-result-object v0

    if-eqz v0, :cond_1

    move-object p0, v0

    :cond_1
    return-object p0
.end method
