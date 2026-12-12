.class public final Ldef/bwn;
.super Ljava/lang/Object;
.source "IntrinsicsJvm.kt"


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
        "\u0000 \n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u001aA\u0010\u0000\u001a\u0004\u0018\u00010\u0001\"\u0004\u0008\u0000\u0010\u0002*\u0018\u0008\u0001\u0012\n\u0012\u0008\u0012\u0004\u0012\u0002H\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00010\u00032\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0004H\u0087\u0008\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010\u0006\u001aZ\u0010\u0000\u001a\u0004\u0018\u00010\u0001\"\u0004\u0008\u0000\u0010\u0007\"\u0004\u0008\u0001\u0010\u0002*#\u0008\u0001\u0012\u0004\u0012\u0002H\u0007\u0012\n\u0012\u0008\u0012\u0004\u0012\u0002H\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00010\u0008\u00a2\u0006\u0002\u0008\t2\u0006\u0010\n\u001a\u0002H\u00072\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0004H\u0087\u0008\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010\u000b\u0082\u0002\u0004\n\u0002\u0008\t\u00a8\u0006\u000c"
    }
    aMD = {
        "startCoroutineUninterceptedOrReturn",
        "",
        "T",
        "Lkotlin/Function1;",
        "Lkotlin/coroutines/experimental/Continuation;",
        "completion",
        "(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;",
        "R",
        "Lkotlin/Function2;",
        "Lkotlin/ExtensionFunctionType;",
        "receiver",
        "(Lkotlin/jvm/functions/Function2;Ljava/lang/Object;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;",
        "kotlin-stdlib"
    }
    k = 0x2
.end annotation


# direct methods
.method private static final c(Ldef/bya;Ljava/lang/Object;Ldef/bwc;)Ljava/lang/Object;
    .locals 1
    .param p0    # Ldef/bya;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            "T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/bya<",
            "-TR;-",
            "Ldef/bwc<",
            "-TT;>;+",
            "Ljava/lang/Object;",
            ">;TR;",
            "Ldef/bwc<",
            "-TT;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    if-eqz p0, :cond_0

    const/4 v0, 0x2

    .line 48
    invoke-static {p0, v0}, Ldef/cax;->e(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldef/bya;

    invoke-interface {p0, p1, p2}, Ldef/bya;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Lkotlin/an;

    const-string p1, "null cannot be cast to non-null type (R, kotlin.coroutines.experimental.Continuation<T>) -> kotlin.Any?"

    invoke-direct {p0, p1}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static final d(Ldef/bxp;Ldef/bwc;)Ljava/lang/Object;
    .locals 1
    .param p0    # Ldef/bxp;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/bxp<",
            "-",
            "Ldef/bwc<",
            "-TT;>;+",
            "Ljava/lang/Object;",
            ">;",
            "Ldef/bwc<",
            "-TT;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    .line 33
    invoke-static {p0, v0}, Ldef/cax;->e(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldef/bxp;

    invoke-interface {p0, p1}, Ldef/bxp;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Lkotlin/an;

    const-string p1, "null cannot be cast to non-null type (kotlin.coroutines.experimental.Continuation<T>) -> kotlin.Any?"

    invoke-direct {p0, p1}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw p0
.end method
