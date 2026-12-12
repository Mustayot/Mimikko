.class public abstract Ldef/bwp;
.super Ldef/bzt;
.source "CoroutineImpl.kt"

# interfaces
.implements Ldef/bwc;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bzt;",
        "Ldef/bwc<",
        "Ljava/lang/Object;",
        ">;"
    }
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
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0003\n\u0002\u0008\u0003\u0008&\u0018\u00002\u00020\u00012\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0002B\u001f\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0010\u0010\u0006\u001a\u000c\u0012\u0006\u0012\u0004\u0018\u00010\u0003\u0018\u00010\u0002\u00a2\u0006\u0002\u0010\u0007J$\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u00022\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00032\n\u0010\u0006\u001a\u0006\u0012\u0002\u0008\u00030\u0002H\u0016J\u001a\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u00022\n\u0010\u0006\u001a\u0006\u0012\u0002\u0008\u00030\u0002H\u0016J\u001e\u0010\u0015\u001a\u0004\u0018\u00010\u00032\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u00032\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0018H$J\u0012\u0010\u0019\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0003H\u0016J\u0010\u0010\u001a\u001a\u00020\u00132\u0006\u0010\u0017\u001a\u00020\u0018H\u0016R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u0010\n\u001a\u000c\u0012\u0006\u0012\u0004\u0018\u00010\u0003\u0018\u00010\u0002X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0006\u001a\u000c\u0012\u0006\u0012\u0004\u0018\u00010\u0003\u0018\u00010\u00028\u0004@\u0004X\u0085\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u00020\t8VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u000c\u0010\rR\u0019\u0010\u000e\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u00028F\u00a2\u0006\u0006\u001a\u0004\u0008\u000f\u0010\u0010R\u0012\u0010\u0011\u001a\u00020\u00058\u0004@\u0004X\u0085\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    aMD = {
        "Lkotlin/coroutines/experimental/jvm/internal/CoroutineImpl;",
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/coroutines/experimental/Continuation;",
        "",
        "arity",
        "",
        "completion",
        "(ILkotlin/coroutines/experimental/Continuation;)V",
        "_context",
        "Lkotlin/coroutines/experimental/CoroutineContext;",
        "_facade",
        "context",
        "getContext",
        "()Lkotlin/coroutines/experimental/CoroutineContext;",
        "facade",
        "getFacade",
        "()Lkotlin/coroutines/experimental/Continuation;",
        "label",
        "create",
        "",
        "value",
        "doResume",
        "data",
        "exception",
        "",
        "resume",
        "resumeWithException",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private final _context:Ldef/bwe;

.field private _facade:Ldef/bwc;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bwc<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected completion:Ldef/bwc;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bwc<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/bwx;
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation
.end field

.field protected label:I
    .annotation build Ldef/bwx;
    .end annotation
.end field


# direct methods
.method public constructor <init>(ILdef/bwc;)V
    .locals 0
    .param p2    # Ldef/bwc;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ldef/bwc<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1}, Ldef/bzt;-><init>(I)V

    iput-object p2, p0, Ldef/bwp;->completion:Ldef/bwc;

    .line 38
    iget-object p1, p0, Ldef/bwp;->completion:Ldef/bwc;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    iput p1, p0, Ldef/bwp;->label:I

    .line 40
    iget-object p1, p0, Ldef/bwp;->completion:Ldef/bwc;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ldef/bwc;->getContext()Ldef/bwe;

    move-result-object p1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Ldef/bwp;->_context:Ldef/bwe;

    return-void
.end method


# virtual methods
.method public create(Ldef/bwc;)Ldef/bwc;
    .locals 1
    .param p1    # Ldef/bwc;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bwc<",
            "*>;)",
            "Ldef/bwc<",
            "Lkotlin/aq;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "completion"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "create(Continuation) has not been overridden"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public create(Ljava/lang/Object;Ldef/bwc;)Ldef/bwc;
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .param p2    # Ldef/bwc;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ldef/bwc<",
            "*>;)",
            "Ldef/bwc<",
            "Lkotlin/aq;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string p1, "completion"

    invoke-static {p2, p1}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "create(Any?;Continuation) has not been overridden"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method protected abstract doResume(Ljava/lang/Object;Ljava/lang/Throwable;)Ljava/lang/Object;
    .param p1    # Ljava/lang/Object;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Throwable;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation build Ldef/ckb;
    .end annotation
.end method

.method public getContext()Ldef/bwe;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 43
    iget-object v0, p0, Ldef/bwp;->_context:Ldef/bwe;

    if-nez v0, :cond_0

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_0
    return-object v0
.end method

.method public final getFacade()Ldef/bwc;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bwc<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 48
    iget-object v0, p0, Ldef/bwp;->_facade:Ldef/bwc;

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/bwp;->_context:Ldef/bwe;

    if-nez v0, :cond_0

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_0
    move-object v1, p0

    check-cast v1, Ldef/bwc;

    invoke-static {v0, v1}, Ldef/bwq;->a(Ldef/bwe;Ldef/bwc;)Ldef/bwc;

    move-result-object v0

    iput-object v0, p0, Ldef/bwp;->_facade:Ldef/bwc;

    .line 49
    :cond_1
    iget-object v0, p0, Ldef/bwp;->_facade:Ldef/bwc;

    if-nez v0, :cond_2

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_2
    return-object v0
.end method

.method public resume(Ljava/lang/Object;)V
    .locals 2
    .param p1    # Ljava/lang/Object;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 53
    iget-object v0, p0, Ldef/bwp;->completion:Ldef/bwc;

    if-nez v0, :cond_0

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_0
    const/4 v1, 0x0

    .line 54
    :try_start_0
    invoke-virtual {p0, p1, v1}, Ldef/bwp;->doResume(Ljava/lang/Object;Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    .line 53
    invoke-static {}, Ldef/bwo;->aNV()Ljava/lang/Object;

    move-result-object v1

    if-eq p1, v1, :cond_2

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Ldef/bwc;->resume(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    new-instance p1, Lkotlin/an;

    const-string v1, "null cannot be cast to non-null type kotlin.coroutines.experimental.Continuation<kotlin.Any?>"

    invoke-direct {p1, v1}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    invoke-interface {v0, p1}, Ldef/bwc;->resumeWithException(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public resumeWithException(Ljava/lang/Throwable;)V
    .locals 2
    .param p1    # Ljava/lang/Throwable;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "exception"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Ldef/bwp;->completion:Ldef/bwc;

    if-nez v0, :cond_0

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_0
    const/4 v1, 0x0

    .line 60
    :try_start_0
    invoke-virtual {p0, v1, p1}, Ldef/bwp;->doResume(Ljava/lang/Object;Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    .line 59
    invoke-static {}, Ldef/bwo;->aNV()Ljava/lang/Object;

    move-result-object v1

    if-eq p1, v1, :cond_2

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Ldef/bwc;->resume(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    new-instance p1, Lkotlin/an;

    const-string v1, "null cannot be cast to non-null type kotlin.coroutines.experimental.Continuation<kotlin.Any?>"

    invoke-direct {p1, v1}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    invoke-interface {v0, p1}, Ldef/bwc;->resumeWithException(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method
