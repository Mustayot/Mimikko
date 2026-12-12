.class public final Ldef/bwe$b$a;
.super Ljava/lang/Object;
.source "CoroutineContext.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bwe$b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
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
    k = 0x3
.end annotation


# direct methods
.method public static a(Ldef/bwe$b;Ldef/bwe$c;)Ldef/bwe$b;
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
            "Ldef/bwe$b;",
            "Ldef/bwe$c<",
            "TE;>;)TE;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    const-string v0, "key"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    invoke-interface {p0}, Ldef/bwe$b;->aNL()Ldef/bwe$c;

    move-result-object v0

    if-ne v0, p1, :cond_1

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lkotlin/an;

    const-string p1, "null cannot be cast to non-null type E"

    invoke-direct {p0, p1}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static a(Ldef/bwe$b;Ldef/bwe;)Ldef/bwe;
    .locals 1
    .param p1    # Ldef/bwe;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ldef/bwe;

    invoke-static {p0, p1}, Ldef/bwe$a;->a(Ldef/bwe;Ldef/bwe;)Ldef/bwe;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/bwe$b;Ljava/lang/Object;Ldef/bya;)Ljava/lang/Object;
    .locals 1
    .param p2    # Ldef/bya;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/bwe$b;",
            "TR;",
            "Ldef/bya<",
            "-TR;-",
            "Ldef/bwe$b;",
            "+TR;>;)TR;"
        }
    .end annotation

    const-string v0, "operation"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    invoke-interface {p2, p1, p0}, Ldef/bya;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ldef/bwe$b;Ldef/bwe$c;)Ldef/bwe;
    .locals 1
    .param p1    # Ldef/bwe$c;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bwe$b;",
            "Ldef/bwe$c<",
            "*>;)",
            "Ldef/bwe;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "key"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    invoke-interface {p0}, Ldef/bwe$b;->aNL()Ldef/bwe$c;

    move-result-object v0

    if-ne v0, p1, :cond_0

    sget-object p0, Ldef/bwg;->dOl:Ldef/bwg;

    :cond_0
    check-cast p0, Ldef/bwe;

    return-object p0
.end method
