.class public final Ldef/bwd$a;
.super Ljava/lang/Object;
.source "ContinuationInterceptor.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bwd;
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
.method public static a(Ldef/bwd;Ldef/bwe$c;)Ldef/bwe$b;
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
            "Ldef/bwd;",
            "Ldef/bwe$c<",
            "TE;>;)TE;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    const-string v0, "key"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ldef/bwe$b;

    invoke-static {p0, p1}, Ldef/bwe$b$a;->a(Ldef/bwe$b;Ldef/bwe$c;)Ldef/bwe$b;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/bwd;Ldef/bwe;)Ldef/bwe;
    .locals 1
    .param p1    # Ldef/bwe;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ldef/bwe$b;

    invoke-static {p0, p1}, Ldef/bwe$b$a;->a(Ldef/bwe$b;Ldef/bwe;)Ldef/bwe;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/bwd;Ljava/lang/Object;Ldef/bya;)Ljava/lang/Object;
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
            "Ldef/bwd;",
            "TR;",
            "Ldef/bya<",
            "-TR;-",
            "Ldef/bwe$b;",
            "+TR;>;)TR;"
        }
    .end annotation

    const-string v0, "operation"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ldef/bwe$b;

    invoke-static {p0, p1, p2}, Ldef/bwe$b$a;->a(Ldef/bwe$b;Ljava/lang/Object;Ldef/bya;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ldef/bwd;Ldef/bwe$c;)Ldef/bwe;
    .locals 1
    .param p1    # Ldef/bwe$c;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bwd;",
            "Ldef/bwe$c<",
            "*>;)",
            "Ldef/bwe;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "key"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ldef/bwe$b;

    invoke-static {p0, p1}, Ldef/bwe$b$a;->b(Ldef/bwe$b;Ldef/bwe$c;)Ldef/bwe;

    move-result-object p0

    return-object p0
.end method
