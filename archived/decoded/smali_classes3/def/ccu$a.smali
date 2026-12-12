.class public final Ldef/ccu$a;
.super Ljava/lang/Object;
.source "Sequences.kt"

# interfaces
.implements Ldef/cay;
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ccu;->iterator()Ljava/util/Iterator;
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
        "\u0000#\n\u0000\n\u0002\u0010(\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u000c\u001a\u00020\rH\u0002J\t\u0010\u000e\u001a\u00020\u000fH\u0096\u0002J\u000e\u0010\u0010\u001a\u00028\u0000H\u0096\u0002\u00a2\u0006\u0002\u0010\u0011R\u0017\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u0005R\u001a\u0010\u0006\u001a\u00020\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0012"
    }
    aMD = {
        "kotlin/sequences/SubSequence$iterator$1",
        "",
        "(Lkotlin/sequences/SubSequence;)V",
        "iterator",
        "getIterator",
        "()Ljava/util/Iterator;",
        "position",
        "",
        "getPosition",
        "()I",
        "setPosition",
        "(I)V",
        "drop",
        "",
        "hasNext",
        "",
        "next",
        "()Ljava/lang/Object;",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic dRe:Ldef/ccu;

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

.field private position:I


# direct methods
.method constructor <init>(Ldef/ccu;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 294
    iput-object p1, p0, Ldef/ccu$a;->dRe:Ldef/ccu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 296
    invoke-static {p1}, Ldef/ccu;->c(Ldef/ccu;)Ldef/ccq;

    move-result-object p1

    invoke-interface {p1}, Ldef/ccq;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Ldef/ccu$a;->iterator:Ljava/util/Iterator;

    return-void
.end method

.method private final drop()V
    .locals 2

    .line 301
    :goto_0
    iget v0, p0, Ldef/ccu$a;->position:I

    iget-object v1, p0, Ldef/ccu$a;->dRe:Ldef/ccu;

    invoke-static {v1}, Ldef/ccu;->a(Ldef/ccu;)I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Ldef/ccu$a;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 302
    iget-object v0, p0, Ldef/ccu$a;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 303
    iget v0, p0, Ldef/ccu$a;->position:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldef/ccu$a;->position:I

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public final getPosition()I
    .locals 1

    .line 297
    iget v0, p0, Ldef/ccu$a;->position:I

    return v0
.end method

.method public hasNext()Z
    .locals 2

    .line 308
    invoke-direct {p0}, Ldef/ccu$a;->drop()V

    .line 309
    iget v0, p0, Ldef/ccu$a;->position:I

    iget-object v1, p0, Ldef/ccu$a;->dRe:Ldef/ccu;

    invoke-static {v1}, Ldef/ccu;->b(Ldef/ccu;)I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Ldef/ccu$a;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 313
    invoke-direct {p0}, Ldef/ccu$a;->drop()V

    .line 314
    iget v0, p0, Ldef/ccu$a;->position:I

    iget-object v1, p0, Ldef/ccu$a;->dRe:Ldef/ccu;

    invoke-static {v1}, Ldef/ccu;->b(Ldef/ccu;)I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 316
    iget v0, p0, Ldef/ccu$a;->position:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldef/ccu$a;->position:I

    .line 317
    iget-object v0, p0, Ldef/ccu$a;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 315
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    check-cast v0, Ljava/lang/Throwable;

    throw v0
.end method

.method public remove()V
    .locals 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setPosition(I)V
    .locals 0

    .line 297
    iput p1, p0, Ldef/ccu$a;->position:I

    return-void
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

    .line 296
    iget-object v0, p0, Ldef/ccu$a;->iterator:Ljava/util/Iterator;

    return-object v0
.end method
