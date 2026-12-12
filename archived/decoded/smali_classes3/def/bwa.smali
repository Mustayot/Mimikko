.class public abstract Ldef/bwa;
.super Ljava/lang/Object;
.source "CoroutineContextImpl.kt"

# interfaces
.implements Ldef/bwe$b;


# annotations
.annotation build Lkotlin/ad;
    aMJ = "1.1"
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
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\'\u0018\u00002\u00020\u0001B\u0011\u0012\n\u0010\u0002\u001a\u0006\u0012\u0002\u0008\u00030\u0003\u00a2\u0006\u0002\u0010\u0004R\u0018\u0010\u0002\u001a\u0006\u0012\u0002\u0008\u00030\u0003X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0007"
    }
    aMD = {
        "Lkotlin/coroutines/experimental/AbstractCoroutineContextElement;",
        "Lkotlin/coroutines/experimental/CoroutineContext$Element;",
        "key",
        "Lkotlin/coroutines/experimental/CoroutineContext$Key;",
        "(Lkotlin/coroutines/experimental/CoroutineContext$Key;)V",
        "getKey",
        "()Lkotlin/coroutines/experimental/CoroutineContext$Key;",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private final dOg:Ldef/bwe$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bwe$c<",
            "*>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/bwe$c;)V
    .locals 1
    .param p1    # Ldef/bwe$c;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bwe$c<",
            "*>;)V"
        }
    .end annotation

    const-string v0, "key"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/bwa;->dOg:Ldef/bwe$c;

    return-void
.end method


# virtual methods
.method public a(Ldef/bwe$c;)Ldef/bwe$b;
    .locals 1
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

    .line 25
    invoke-static {p0, p1}, Ldef/bwe$b$a;->a(Ldef/bwe$b;Ldef/bwe$c;)Ldef/bwe$b;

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

    .line 25
    invoke-static {p0, p1}, Ldef/bwe$b$a;->a(Ldef/bwe$b;Ldef/bwe;)Ldef/bwe;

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

    .line 25
    invoke-static {p0, p1, p2}, Ldef/bwe$b$a;->a(Ldef/bwe$b;Ljava/lang/Object;Ldef/bya;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public aNL()Ldef/bwe$c;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bwe$c<",
            "*>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 25
    iget-object v0, p0, Ldef/bwa;->dOg:Ldef/bwe$c;

    return-object v0
.end method

.method public b(Ldef/bwe$c;)Ldef/bwe;
    .locals 1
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

    .line 25
    invoke-static {p0, p1}, Ldef/bwe$b$a;->b(Ldef/bwe$b;Ldef/bwe$c;)Ldef/bwe;

    move-result-object p1

    return-object p1
.end method
