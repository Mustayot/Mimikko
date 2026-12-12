.class public final Ldef/bwb;
.super Ljava/lang/Object;
.source "CoroutineContextImpl.kt"

# interfaces
.implements Ldef/bwe;


# annotations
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
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0000\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0003\u001a\u00020\u0004H\u0002J\u0010\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u0000H\u0002J\u0013\u0010\u000e\u001a\u00020\u000b2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0096\u0002J5\u0010\u0011\u001a\u0002H\u0012\"\u0004\u0008\u0000\u0010\u00122\u0006\u0010\u0013\u001a\u0002H\u00122\u0018\u0010\u0014\u001a\u0014\u0012\u0004\u0012\u0002H\u0012\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u0002H\u00120\u0015H\u0016\u00a2\u0006\u0002\u0010\u0016J(\u0010\u0017\u001a\u0004\u0018\u0001H\u0018\"\u0008\u0008\u0000\u0010\u0018*\u00020\u00042\u000c\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u0002H\u00180\u001aH\u0096\u0002\u00a2\u0006\u0002\u0010\u001bJ\u0008\u0010\u001c\u001a\u00020\u001dH\u0016J\u0014\u0010\u001e\u001a\u00020\u00012\n\u0010\u0019\u001a\u0006\u0012\u0002\u0008\u00030\u001aH\u0016J\u0008\u0010\u001f\u001a\u00020\u001dH\u0002J\u0008\u0010 \u001a\u00020!H\u0016R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\t\u00a8\u0006\""
    }
    aMD = {
        "Lkotlin/coroutines/experimental/CombinedContext;",
        "Lkotlin/coroutines/experimental/CoroutineContext;",
        "left",
        "element",
        "Lkotlin/coroutines/experimental/CoroutineContext$Element;",
        "(Lkotlin/coroutines/experimental/CoroutineContext;Lkotlin/coroutines/experimental/CoroutineContext$Element;)V",
        "getElement",
        "()Lkotlin/coroutines/experimental/CoroutineContext$Element;",
        "getLeft",
        "()Lkotlin/coroutines/experimental/CoroutineContext;",
        "contains",
        "",
        "containsAll",
        "context",
        "equals",
        "other",
        "",
        "fold",
        "R",
        "initial",
        "operation",
        "Lkotlin/Function2;",
        "(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;",
        "get",
        "E",
        "key",
        "Lkotlin/coroutines/experimental/CoroutineContext$Key;",
        "(Lkotlin/coroutines/experimental/CoroutineContext$Key;)Lkotlin/coroutines/experimental/CoroutineContext$Element;",
        "hashCode",
        "",
        "minusKey",
        "size",
        "toString",
        "",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private final dOh:Ldef/bwe;
    .annotation build Ldef/cka;
    .end annotation
.end field

.field private final dOi:Ldef/bwe$b;
    .annotation build Ldef/cka;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/bwe;Ldef/bwe$b;)V
    .locals 1
    .param p1    # Ldef/bwe;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Ldef/bwe$b;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "left"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "element"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/bwb;->dOh:Ldef/bwe;

    iput-object p2, p0, Ldef/bwb;->dOi:Ldef/bwe$b;

    return-void
.end method

.method private final a(Ldef/bwb;)Z
    .locals 1

    .line 80
    :goto_0
    iget-object v0, p1, Ldef/bwb;->dOi:Ldef/bwe$b;

    invoke-direct {p0, v0}, Ldef/bwb;->a(Ldef/bwe$b;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 81
    :cond_0
    iget-object p1, p1, Ldef/bwb;->dOh:Ldef/bwe;

    .line 82
    instance-of v0, p1, Ldef/bwb;

    if-eqz v0, :cond_1

    .line 83
    check-cast p1, Ldef/bwb;

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    .line 85
    check-cast p1, Ldef/bwe$b;

    invoke-direct {p0, p1}, Ldef/bwb;->a(Ldef/bwe$b;)Z

    move-result p1

    return p1

    :cond_2
    new-instance p1, Lkotlin/an;

    const-string v0, "null cannot be cast to non-null type kotlin.coroutines.experimental.CoroutineContext.Element"

    invoke-direct {p1, v0}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final a(Ldef/bwe$b;)Z
    .locals 1

    .line 75
    invoke-interface {p1}, Ldef/bwe$b;->aNL()Ldef/bwe$c;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/bwb;->a(Ldef/bwe$c;)Ldef/bwe$b;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/bzs;->n(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private final size()I
    .locals 1

    .line 72
    iget-object v0, p0, Ldef/bwb;->dOh:Ldef/bwe;

    instance-of v0, v0, Ldef/bwb;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bwb;->dOh:Ldef/bwe;

    check-cast v0, Ldef/bwb;

    invoke-direct {v0}, Ldef/bwb;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    return v0
.end method


# virtual methods
.method public a(Ldef/bwe$c;)Ldef/bwe$b;
    .locals 2
    .param p1    # Ldef/bwe$c;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Ldef/bwe$b;",
            ">(",
            "Ldef/bwe$c<",
            "TE;>;)TE;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    const-string v0, "key"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    move-object v0, p0

    check-cast v0, Ldef/bwb;

    .line 48
    :goto_0
    iget-object v1, v0, Ldef/bwb;->dOi:Ldef/bwe$b;

    invoke-interface {v1, p1}, Ldef/bwe$b;->a(Ldef/bwe$c;)Ldef/bwe$b;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    .line 49
    :cond_0
    iget-object v0, v0, Ldef/bwb;->dOh:Ldef/bwe;

    .line 50
    instance-of v1, v0, Ldef/bwb;

    if-eqz v1, :cond_1

    .line 51
    check-cast v0, Ldef/bwb;

    goto :goto_0

    .line 53
    :cond_1
    invoke-interface {v0, p1}, Ldef/bwe;->a(Ldef/bwe$c;)Ldef/bwe$b;

    move-result-object p1

    return-object p1
.end method

.method public a(Ldef/bwe;)Ldef/bwe;
    .locals 1
    .param p1    # Ldef/bwe;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    invoke-static {p0, p1}, Ldef/bwe$a;->a(Ldef/bwe;Ldef/bwe;)Ldef/bwe;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Object;Ldef/bya;)Ljava/lang/Object;
    .locals 1
    .param p2    # Ldef/bya;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(TR;",
            "Ldef/bya<",
            "-TR;-",
            "Ldef/bwe$b;",
            "+TR;>;)TR;"
        }
    .end annotation

    const-string v0, "operation"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Ldef/bwb;->dOh:Ldef/bwe;

    invoke-interface {v0, p1, p2}, Ldef/bwe;->a(Ljava/lang/Object;Ldef/bya;)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Ldef/bwb;->dOi:Ldef/bwe$b;

    invoke-interface {p2, p1, v0}, Ldef/bya;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final aNM()Ldef/bwe;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 44
    iget-object v0, p0, Ldef/bwb;->dOh:Ldef/bwe;

    return-object v0
.end method

.method public final aNN()Ldef/bwe$b;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 44
    iget-object v0, p0, Ldef/bwb;->dOi:Ldef/bwe$b;

    return-object v0
.end method

.method public b(Ldef/bwe$c;)Ldef/bwe;
    .locals 2
    .param p1    # Ldef/bwe$c;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bwe$c<",
            "*>;)",
            "Ldef/bwe;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "key"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    iget-object v0, p0, Ldef/bwb;->dOi:Ldef/bwe$b;

    invoke-interface {v0, p1}, Ldef/bwe$b;->a(Ldef/bwe$c;)Ldef/bwe$b;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Ldef/bwb;->dOh:Ldef/bwe;

    return-object p1

    .line 63
    :cond_0
    iget-object v0, p0, Ldef/bwb;->dOh:Ldef/bwe;

    invoke-interface {v0, p1}, Ldef/bwe;->b(Ldef/bwe$c;)Ldef/bwe;

    move-result-object p1

    .line 65
    iget-object v0, p0, Ldef/bwb;->dOh:Ldef/bwe;

    if-ne p1, v0, :cond_1

    move-object p1, p0

    check-cast p1, Ldef/bwe;

    goto :goto_0

    .line 66
    :cond_1
    sget-object v0, Ldef/bwg;->dOl:Ldef/bwg;

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Ldef/bwb;->dOi:Ldef/bwe$b;

    check-cast p1, Ldef/bwe;

    goto :goto_0

    .line 67
    :cond_2
    new-instance v0, Ldef/bwb;

    iget-object v1, p0, Ldef/bwb;->dOi:Ldef/bwe$b;

    invoke-direct {v0, p1, v1}, Ldef/bwb;-><init>(Ldef/bwe;Ldef/bwe$b;)V

    move-object p1, v0

    check-cast p1, Ldef/bwe;

    :goto_0
    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2
    .param p1    # Ljava/lang/Object;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 91
    move-object v0, p0

    check-cast v0, Ldef/bwb;

    if-eq v0, p1, :cond_1

    instance-of v0, p1, Ldef/bwb;

    if-eqz v0, :cond_0

    check-cast p1, Ldef/bwb;

    invoke-direct {p1}, Ldef/bwb;->size()I

    move-result v0

    invoke-direct {p0}, Ldef/bwb;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-direct {p1, p0}, Ldef/bwb;->a(Ldef/bwb;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public hashCode()I
    .locals 2

    .line 93
    iget-object v0, p0, Ldef/bwb;->dOh:Ldef/bwe;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iget-object v1, p0, Ldef/bwb;->dOi:Ldef/bwe$b;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3
    .annotation build Ldef/cka;
    .end annotation

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ""

    sget-object v2, Ldef/bwb$a;->INSTANCE:Ldef/bwb$a;

    check-cast v2, Ldef/bya;

    invoke-virtual {p0, v1, v2}, Ldef/bwb;->a(Ljava/lang/Object;Ldef/bya;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
