.class public final Ldef/bwi;
.super Ljava/lang/Object;
.source "SafeContinuationJvm.kt"

# interfaces
.implements Ldef/bwc;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bwi$b;,
        Ldef/bwi$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/bwc<",
        "TT;>;"
    }
.end annotation

.annotation build Lkotlin/aa;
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
        "\u0000.\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0003\n\u0002\u0008\u0003\u0008\u0001\u0018\u0000 \u0015*\u0006\u0008\u0000\u0010\u0001 \u00002\u0008\u0012\u0004\u0012\u0002H\u00010\u0002:\u0002\u0015\u0016B\u0015\u0008\u0011\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0002\u00a2\u0006\u0002\u0010\u0004B\u001f\u0008\u0000\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0002\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0007J\n\u0010\r\u001a\u0004\u0018\u00010\u0006H\u0001J\u0015\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00028\u0000H\u0016\u00a2\u0006\u0002\u0010\u0011J\u0010\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0013\u001a\u00020\u0014H\u0016R\u0014\u0010\u0008\u001a\u00020\t8VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\n\u0010\u000bR\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0002X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000c\u001a\u0004\u0018\u00010\u00068\u0002@\u0002X\u0083\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    aMD = {
        "Lkotlin/coroutines/experimental/SafeContinuation;",
        "T",
        "Lkotlin/coroutines/experimental/Continuation;",
        "delegate",
        "(Lkotlin/coroutines/experimental/Continuation;)V",
        "initialResult",
        "",
        "(Lkotlin/coroutines/experimental/Continuation;Ljava/lang/Object;)V",
        "context",
        "Lkotlin/coroutines/experimental/CoroutineContext;",
        "getContext",
        "()Lkotlin/coroutines/experimental/CoroutineContext;",
        "result",
        "getResult",
        "resume",
        "",
        "value",
        "(Ljava/lang/Object;)V",
        "resumeWithException",
        "exception",
        "",
        "Companion",
        "Fail",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# static fields
.field private static final dOn:Ljava/lang/Object;

.field private static final dOo:Ljava/lang/Object;

.field private static final dOp:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater<",
            "Ldef/bwi<",
            "*>;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static final dOq:Ldef/bwi$a;


# instance fields
.field private final dOm:Ldef/bwc;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bwc<",
            "TT;>;"
        }
    .end annotation
.end field

.field private volatile result:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ldef/bwi$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/bwi$a;-><init>(Ldef/bzf;)V

    sput-object v0, Ldef/bwi;->dOq:Ldef/bwi$a;

    .line 39
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ldef/bwi;->dOn:Ljava/lang/Object;

    .line 40
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ldef/bwi;->dOo:Ljava/lang/Object;

    .line 45
    const-class v0, Ldef/bwi;

    const-class v1, Ljava/lang/Object;

    const-string v2, "result"

    .line 44
    invoke-static {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Ldef/bwi;->dOp:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method

.method public constructor <init>(Ldef/bwc;)V
    .locals 1
    .param p1    # Ldef/bwc;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bwc<",
            "-TT;>;)V"
        }
    .end annotation

    .annotation build Lkotlin/aa;
    .end annotation

    const-string v0, "delegate"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    sget-object v0, Ldef/bwi;->dOn:Ljava/lang/Object;

    invoke-direct {p0, p1, v0}, Ldef/bwi;-><init>(Ldef/bwc;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Ldef/bwc;Ljava/lang/Object;)V
    .locals 1
    .param p1    # Ldef/bwc;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bwc<",
            "-TT;>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    const-string v0, "delegate"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/bwi;->dOm:Ldef/bwc;

    .line 36
    iput-object p2, p0, Ldef/bwi;->result:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getContext()Ldef/bwe;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 33
    iget-object v0, p0, Ldef/bwi;->dOm:Ldef/bwc;

    invoke-interface {v0}, Ldef/bwc;->getContext()Ldef/bwe;

    move-result-object v0

    return-object v0
.end method

.method public final getResult()Ljava/lang/Object;
    .locals 3
    .annotation build Ldef/ckb;
    .end annotation

    .annotation build Lkotlin/aa;
    .end annotation

    .line 80
    iget-object v0, p0, Ldef/bwi;->result:Ljava/lang/Object;

    .line 81
    sget-object v1, Ldef/bwi;->dOn:Ljava/lang/Object;

    if-ne v0, v1, :cond_1

    .line 82
    sget-object v0, Ldef/bwi;->dOp:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    sget-object v1, Ldef/bwi;->dOn:Ljava/lang/Object;

    invoke-static {}, Ldef/bwo;->aNV()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ldef/bwo;->aNV()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 83
    :cond_0
    iget-object v0, p0, Ldef/bwi;->result:Ljava/lang/Object;

    .line 86
    :cond_1
    sget-object v1, Ldef/bwi;->dOo:Ljava/lang/Object;

    if-ne v0, v1, :cond_2

    invoke-static {}, Ldef/bwo;->aNV()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 87
    :cond_2
    instance-of v1, v0, Ldef/bwi$b;

    if-nez v1, :cond_3

    return-object v0

    :cond_3
    check-cast v0, Ldef/bwi$b;

    invoke-virtual {v0}, Ldef/bwi$b;->getException()Ljava/lang/Throwable;

    move-result-object v0

    throw v0
.end method

.method public resume(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 52
    :cond_0
    iget-object v0, p0, Ldef/bwi;->result:Ljava/lang/Object;

    .line 54
    sget-object v1, Ldef/bwi;->dOn:Ljava/lang/Object;

    if-ne v0, v1, :cond_1

    sget-object v0, Ldef/bwi;->dOp:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    sget-object v1, Ldef/bwi;->dOn:Ljava/lang/Object;

    invoke-virtual {v0, p0, v1, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 55
    :cond_1
    invoke-static {}, Ldef/bwo;->aNV()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_2

    sget-object v0, Ldef/bwi;->dOp:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-static {}, Ldef/bwo;->aNV()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Ldef/bwi;->dOo:Ljava/lang/Object;

    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Ldef/bwi;->dOm:Ldef/bwc;

    invoke-interface {v0, p1}, Ldef/bwc;->resume(Ljava/lang/Object;)V

    return-void

    .line 59
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Already resumed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public resumeWithException(Ljava/lang/Throwable;)V
    .locals 3
    .param p1    # Ljava/lang/Throwable;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "exception"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    :cond_0
    iget-object v0, p0, Ldef/bwi;->result:Ljava/lang/Object;

    .line 68
    sget-object v1, Ldef/bwi;->dOn:Ljava/lang/Object;

    if-ne v0, v1, :cond_1

    sget-object v0, Ldef/bwi;->dOp:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    sget-object v1, Ldef/bwi;->dOn:Ljava/lang/Object;

    new-instance v2, Ldef/bwi$b;

    invoke-direct {v2, p1}, Ldef/bwi$b;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 69
    :cond_1
    invoke-static {}, Ldef/bwo;->aNV()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_2

    sget-object v0, Ldef/bwi;->dOp:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-static {}, Ldef/bwo;->aNV()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Ldef/bwi;->dOo:Ljava/lang/Object;

    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 70
    iget-object v0, p0, Ldef/bwi;->dOm:Ldef/bwc;

    invoke-interface {v0, p1}, Ldef/bwc;->resumeWithException(Ljava/lang/Throwable;)V

    return-void

    .line 73
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Already resumed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method
