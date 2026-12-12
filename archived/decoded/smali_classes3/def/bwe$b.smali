.class public interface abstract Ldef/bwe$b;
.super Ljava/lang/Object;
.source "CoroutineContext.kt"

# interfaces
.implements Ldef/bwe;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bwe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bwe$b$a;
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
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008f\u0018\u00002\u00020\u0001J5\u0010\u0006\u001a\u0002H\u0007\"\u0004\u0008\u0000\u0010\u00072\u0006\u0010\u0008\u001a\u0002H\u00072\u0018\u0010\t\u001a\u0014\u0012\u0004\u0012\u0002H\u0007\u0012\u0004\u0012\u00020\u0000\u0012\u0004\u0012\u0002H\u00070\nH\u0016\u00a2\u0006\u0002\u0010\u000bJ(\u0010\u000c\u001a\u0004\u0018\u0001H\r\"\u0008\u0008\u0000\u0010\r*\u00020\u00002\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u0002H\r0\u0003H\u0097\u0002\u00a2\u0006\u0002\u0010\u000eJ\u0014\u0010\u000f\u001a\u00020\u00012\n\u0010\u0002\u001a\u0006\u0012\u0002\u0008\u00030\u0003H\u0016R\u0016\u0010\u0002\u001a\u0006\u0012\u0002\u0008\u00030\u0003X\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0004\u0010\u0005\u00a8\u0006\u0010"
    }
    aMD = {
        "Lkotlin/coroutines/experimental/CoroutineContext$Element;",
        "Lkotlin/coroutines/experimental/CoroutineContext;",
        "key",
        "Lkotlin/coroutines/experimental/CoroutineContext$Key;",
        "getKey",
        "()Lkotlin/coroutines/experimental/CoroutineContext$Key;",
        "fold",
        "R",
        "initial",
        "operation",
        "Lkotlin/Function2;",
        "(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;",
        "get",
        "E",
        "(Lkotlin/coroutines/experimental/CoroutineContext$Key;)Lkotlin/coroutines/experimental/CoroutineContext$Element;",
        "minusKey",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# virtual methods
.method public abstract a(Ldef/bwe$c;)Ldef/bwe$b;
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
.end method

.method public abstract a(Ljava/lang/Object;Ldef/bya;)Ljava/lang/Object;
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
.end method

.method public abstract aNL()Ldef/bwe$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bwe$c<",
            "*>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation
.end method

.method public abstract b(Ldef/bwe$c;)Ldef/bwe;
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
.end method
