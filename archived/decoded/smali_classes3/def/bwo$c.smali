.class public final Ldef/bwo$c;
.super Ljava/lang/Object;
.source "Intrinsics.kt"

# interfaces
.implements Ldef/bwc;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bwo;->d(Ldef/bya;Ljava/lang/Object;Ldef/bwc;)Ldef/bwc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bwc<",
        "Lkotlin/aq;",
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
        "\u0000;\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0008\u0007\n\u0002\u0008\u0007\n\u0002\u0008\u0007\n\u0002\u0008\u0007\n\u0002\u0008\u0007\n\u0002\u0008\u0007\n\u0002\u0010\u0003\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0003J\u0015\u0010\u0008\u001a\u00020\u00022\u0006\u0010\t\u001a\u00020\u0002H\u0016\u00a2\u0006\u0002\u0010\nJ\u0010\u0010\u000b\u001a\u00020\u00022\u0006\u0010\u000c\u001a\u00020\rH\u0016R\u0014\u0010\u0004\u001a\u00020\u00058VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u000e\u00b8\u0006\u0000"
    }
    aMD = {
        "kotlin/coroutines/experimental/intrinsics/IntrinsicsKt$buildContinuationByInvokeCall$continuation$1",
        "Lkotlin/coroutines/experimental/Continuation;",
        "",
        "(Lkotlin/coroutines/experimental/Continuation;Lkotlin/jvm/functions/Function0;)V",
        "context",
        "Lkotlin/coroutines/experimental/CoroutineContext;",
        "getContext",
        "()Lkotlin/coroutines/experimental/CoroutineContext;",
        "resume",
        "value",
        "(Lkotlin/Unit;)V",
        "resumeWithException",
        "exception",
        "",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic dOB:Ldef/bwc;

.field final synthetic dOD:Ldef/bwc;

.field final synthetic dOE:Ldef/bya;

.field final synthetic dOF:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ldef/bwc;Ldef/bya;Ljava/lang/Object;Ldef/bwc;)V
    .locals 0

    iput-object p1, p0, Ldef/bwo$c;->dOB:Ldef/bwc;

    iput-object p2, p0, Ldef/bwo$c;->dOE:Ldef/bya;

    iput-object p3, p0, Ldef/bwo$c;->dOF:Ljava/lang/Object;

    iput-object p4, p0, Ldef/bwo$c;->dOD:Ldef/bwc;

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lkotlin/aq;)V
    .locals 3
    .param p1    # Lkotlin/aq;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "value"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 143
    iget-object p1, p0, Ldef/bwo$c;->dOB:Ldef/bwc;

    .line 155
    :try_start_0
    iget-object v0, p0, Ldef/bwo$c;->dOE:Ldef/bya;

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ldef/cax;->e(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bya;

    iget-object v1, p0, Ldef/bwo$c;->dOF:Ljava/lang/Object;

    iget-object v2, p0, Ldef/bwo$c;->dOD:Ldef/bwc;

    invoke-interface {v0, v1, v2}, Ldef/bya;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Ldef/bwo;->aNV()Ljava/lang/Object;

    move-result-object v1

    if-eq v0, v1, :cond_2

    if-eqz p1, :cond_0

    invoke-interface {p1, v0}, Ldef/bwc;->resume(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance v0, Lkotlin/an;

    const-string v1, "null cannot be cast to non-null type kotlin.coroutines.experimental.Continuation<kotlin.Any?>"

    invoke-direct {v0, v1}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Lkotlin/an;

    const-string v1, "null cannot be cast to non-null type (R, kotlin.coroutines.experimental.Continuation<T>) -> kotlin.Any?"

    invoke-direct {v0, v1}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    invoke-interface {p1, v0}, Ldef/bwc;->resumeWithException(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public getContext()Ldef/bwe;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 140
    iget-object v0, p0, Ldef/bwo$c;->dOB:Ldef/bwc;

    invoke-interface {v0}, Ldef/bwc;->getContext()Ldef/bwe;

    move-result-object v0

    return-object v0
.end method

.method public synthetic resume(Ljava/lang/Object;)V
    .locals 0

    .line 138
    check-cast p1, Lkotlin/aq;

    invoke-virtual {p0, p1}, Ldef/bwo$c;->a(Lkotlin/aq;)V

    return-void
.end method

.method public resumeWithException(Ljava/lang/Throwable;)V
    .locals 1
    .param p1    # Ljava/lang/Throwable;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "exception"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 147
    iget-object v0, p0, Ldef/bwo$c;->dOB:Ldef/bwc;

    invoke-interface {v0, p1}, Ldef/bwc;->resumeWithException(Ljava/lang/Throwable;)V

    return-void
.end method
