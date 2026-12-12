.class public final Ldef/bwe$a;
.super Ljava/lang/Object;
.source "CoroutineContext.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bwe;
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
.method public static a(Ldef/bwe;Ldef/bwe;)Ldef/bwe;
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
    sget-object v0, Ldef/bwg;->dOl:Ldef/bwg;

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 45
    :cond_0
    sget-object v0, Ldef/bwe$a$a;->INSTANCE:Ldef/bwe$a$a;

    check-cast v0, Ldef/bya;

    invoke-interface {p1, p0, v0}, Ldef/bwe;->a(Ljava/lang/Object;Ldef/bya;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldef/bwe;

    :goto_0
    return-object p0
.end method
