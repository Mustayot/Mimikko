.class public final Ldef/ccj$a;
.super Ljava/lang/Object;
.source "Sequences.kt"

# interfaces
.implements Ldef/cay;
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ccj;->iterator()Ljava/util/Iterator;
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
        "\u0000#\n\u0000\n\u0002\u0010(\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u000e\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0012\u001a\u00020\u0013H\u0002J\t\u0010\u0014\u001a\u00020\u0015H\u0096\u0002J\u000e\u0010\u0016\u001a\u00028\u0000H\u0096\u0002\u00a2\u0006\u0002\u0010\u000eR\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u0017\u0010\t\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u001e\u0010\u000c\u001a\u0004\u0018\u00018\u0000X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010\u0011\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010\u00a8\u0006\u0017"
    }
    aMD = {
        "kotlin/sequences/DropWhileSequence$iterator$1",
        "",
        "(Lkotlin/sequences/DropWhileSequence;)V",
        "dropState",
        "",
        "getDropState",
        "()I",
        "setDropState",
        "(I)V",
        "iterator",
        "getIterator",
        "()Ljava/util/Iterator;",
        "nextItem",
        "getNextItem",
        "()Ljava/lang/Object;",
        "setNextItem",
        "(Ljava/lang/Object;)V",
        "Ljava/lang/Object;",
        "drop",
        "",
        "hasNext",
        "",
        "next",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private dQF:I

.field private dQG:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation
.end field

.field final synthetic dQH:Ldef/ccj;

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
.method constructor <init>(Ldef/ccj;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 450
    iput-object p1, p0, Ldef/ccj$a;->dQH:Ldef/ccj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 451
    invoke-static {p1}, Ldef/ccj;->b(Ldef/ccj;)Ldef/ccq;

    move-result-object p1

    invoke-interface {p1}, Ldef/ccq;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Ldef/ccj$a;->iterator:Ljava/util/Iterator;

    const/4 p1, -0x1

    .line 452
    iput p1, p0, Ldef/ccj$a;->dQF:I

    return-void
.end method

.method private final drop()V
    .locals 2

    .line 456
    :cond_0
    iget-object v0, p0, Ldef/ccj$a;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 457
    iget-object v0, p0, Ldef/ccj$a;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 458
    iget-object v1, p0, Ldef/ccj$a;->dQH:Ldef/ccj;

    invoke-static {v1}, Ldef/ccj;->a(Ldef/ccj;)Ldef/bxp;

    move-result-object v1

    invoke-interface {v1, v0}, Ldef/bxp;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_0

    .line 459
    iput-object v0, p0, Ldef/ccj$a;->dQG:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 460
    iput v0, p0, Ldef/ccj$a;->dQF:I

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 464
    iput v0, p0, Ldef/ccj$a;->dQF:I

    return-void
.end method


# virtual methods
.method public final aQr()I
    .locals 1

    .line 452
    iget v0, p0, Ldef/ccj$a;->dQF:I

    return v0
.end method

.method public final aQs()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    .line 453
    iget-object v0, p0, Ldef/ccj$a;->dQG:Ljava/lang/Object;

    return-object v0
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

    .line 453
    iput-object p1, p0, Ldef/ccj$a;->dQG:Ljava/lang/Object;

    return-void
.end method

.method public hasNext()Z
    .locals 2

    .line 482
    iget v0, p0, Ldef/ccj$a;->dQF:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 483
    invoke-direct {p0}, Ldef/ccj$a;->drop()V

    .line 484
    :cond_0
    iget v0, p0, Ldef/ccj$a;->dQF:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Ldef/ccj$a;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 468
    iget v0, p0, Ldef/ccj$a;->dQF:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 469
    invoke-direct {p0}, Ldef/ccj$a;->drop()V

    .line 471
    :cond_0
    iget v0, p0, Ldef/ccj$a;->dQF:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 473
    iget-object v0, p0, Ldef/ccj$a;->dQG:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 474
    iput-object v1, p0, Ldef/ccj$a;->dQG:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 475
    iput v1, p0, Ldef/ccj$a;->dQF:I

    return-object v0

    .line 478
    :cond_1
    iget-object v0, p0, Ldef/ccj$a;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final rQ(I)V
    .locals 0

    .line 452
    iput p1, p0, Ldef/ccj$a;->dQF:I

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

    .line 451
    iget-object v0, p0, Ldef/ccj$a;->iterator:Ljava/util/Iterator;

    return-object v0
.end method
