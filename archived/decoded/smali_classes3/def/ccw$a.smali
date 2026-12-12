.class public final Ldef/ccw$a;
.super Ljava/lang/Object;
.source "Sequences.kt"

# interfaces
.implements Ldef/cay;
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ccw;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/cay;",
        "Ljava/util/Iterator<",
        "TT;>;"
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
        "\u0000#\n\u0000\n\u0002\u0010(\n\u0002\u0008\u000b\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0012\u001a\u00020\u0013H\u0002J\t\u0010\u0014\u001a\u00020\u0015H\u0096\u0002J\u000e\u0010\u0016\u001a\u00028\u0000H\u0096\u0002\u00a2\u0006\u0002\u0010\u0008R\u0017\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u0005R\u001e\u0010\u0006\u001a\u0004\u0018\u00018\u0000X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010\u000b\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u001a\u0010\u000c\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u0017"
    }
    aMD = {
        "kotlin/sequences/TakeWhileSequence$iterator$1",
        "",
        "(Lkotlin/sequences/TakeWhileSequence;)V",
        "iterator",
        "getIterator",
        "()Ljava/util/Iterator;",
        "nextItem",
        "getNextItem",
        "()Ljava/lang/Object;",
        "setNextItem",
        "(Ljava/lang/Object;)V",
        "Ljava/lang/Object;",
        "nextState",
        "",
        "getNextState",
        "()I",
        "setNextState",
        "(I)V",
        "calcNext",
        "",
        "hasNext",
        "",
        "next",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private dQG:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private dQK:I

.field final synthetic dRg:Ldef/ccw;

.field private final iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation
.end field


# direct methods
.method constructor <init>(Ldef/ccw;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 363
    iput-object p1, p0, Ldef/ccw$a;->dRg:Ldef/ccw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 364
    invoke-static {p1}, Ldef/ccw;->b(Ldef/ccw;)Ldef/ccq;

    move-result-object p1

    invoke-interface {p1}, Ldef/ccq;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Ldef/ccw$a;->iterator:Ljava/util/Iterator;

    const/4 p1, -0x1

    .line 365
    iput p1, p0, Ldef/ccw$a;->dQK:I

    return-void
.end method

.method private final aQu()V
    .locals 2

    .line 369
    iget-object v0, p0, Ldef/ccw$a;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 370
    iget-object v0, p0, Ldef/ccw$a;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 371
    iget-object v1, p0, Ldef/ccw$a;->dRg:Ldef/ccw;

    invoke-static {v1}, Ldef/ccw;->a(Ldef/ccw;)Ldef/bxp;

    move-result-object v1

    invoke-interface {v1, v0}, Ldef/bxp;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 372
    iput v1, p0, Ldef/ccw$a;->dQK:I

    .line 373
    iput-object v0, p0, Ldef/ccw$a;->dQG:Ljava/lang/Object;

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 377
    iput v0, p0, Ldef/ccw$a;->dQK:I

    return-void
.end method


# virtual methods
.method public final aQs()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    .line 366
    iget-object v0, p0, Ldef/ccw$a;->dQG:Ljava/lang/Object;

    return-object v0
.end method

.method public final aQt()I
    .locals 1

    .line 365
    iget v0, p0, Ldef/ccw$a;->dQK:I

    return v0
.end method

.method public final dG(Ljava/lang/Object;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 366
    iput-object p1, p0, Ldef/ccw$a;->dQG:Ljava/lang/Object;

    return-void
.end method

.method public hasNext()Z
    .locals 2

    .line 395
    iget v0, p0, Ldef/ccw$a;->dQK:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 396
    invoke-direct {p0}, Ldef/ccw$a;->aQu()V

    .line 397
    :cond_0
    iget v0, p0, Ldef/ccw$a;->dQK:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public next()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 381
    iget v0, p0, Ldef/ccw$a;->dQK:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 382
    invoke-direct {p0}, Ldef/ccw$a;->aQu()V

    .line 383
    :cond_0
    iget v0, p0, Ldef/ccw$a;->dQK:I

    if-eqz v0, :cond_1

    .line 386
    iget-object v0, p0, Ldef/ccw$a;->dQG:Ljava/lang/Object;

    const/4 v2, 0x0

    .line 389
    iput-object v2, p0, Ldef/ccw$a;->dQG:Ljava/lang/Object;

    .line 390
    iput v1, p0, Ldef/ccw$a;->dQK:I

    return-object v0

    .line 384
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    check-cast v0, Ljava/lang/Throwable;

    throw v0
.end method

.method public final rT(I)V
    .locals 0

    .line 365
    iput p1, p0, Ldef/ccw$a;->dQK:I

    return-void
.end method

.method public remove()V
    .locals 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final uY()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 364
    iget-object v0, p0, Ldef/ccw$a;->iterator:Ljava/util/Iterator;

    return-object v0
.end method
