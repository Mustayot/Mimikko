.class final Ldef/bwe$a$a;
.super Ldef/bzt;
.source "CoroutineContext.kt"

# interfaces
.implements Ldef/bya;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bwe$a;->a(Ldef/bwe;Ldef/bwe;)Ldef/bwe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bzt;",
        "Ldef/bya<",
        "Ldef/bwe;",
        "Ldef/bwe$b;",
        "Ldef/bwe;",
        ">;"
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
        "\u0000\u0010\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0004H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    aMD = {
        "<anonymous>",
        "Lkotlin/coroutines/experimental/CoroutineContext;",
        "acc",
        "element",
        "Lkotlin/coroutines/experimental/CoroutineContext$Element;",
        "invoke"
    }
    k = 0x3
.end annotation


# static fields
.field public static final INSTANCE:Ldef/bwe$a$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ldef/bwe$a$a;

    invoke-direct {v0}, Ldef/bwe$a$a;-><init>()V

    sput-object v0, Ldef/bwe$a$a;->INSTANCE:Ldef/bwe$a$a;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Ldef/bzt;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ldef/bwe;Ldef/bwe$b;)Ldef/bwe;
    .locals 3
    .param p1    # Ldef/bwe;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Ldef/bwe$b;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "acc"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "element"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    invoke-interface {p2}, Ldef/bwe$b;->aNL()Ldef/bwe$c;

    move-result-object v0

    invoke-interface {p1, v0}, Ldef/bwe;->b(Ldef/bwe$c;)Ldef/bwe;

    move-result-object p1

    .line 47
    sget-object v0, Ldef/bwg;->dOl:Ldef/bwg;

    if-ne p1, v0, :cond_0

    check-cast p2, Ldef/bwe;

    goto :goto_1

    .line 49
    :cond_0
    sget-object v0, Ldef/bwd;->dOj:Ldef/bwd$b;

    check-cast v0, Ldef/bwe$c;

    invoke-interface {p1, v0}, Ldef/bwe;->a(Ldef/bwe$c;)Ldef/bwe$b;

    move-result-object v0

    check-cast v0, Ldef/bwd;

    if-nez v0, :cond_1

    .line 50
    new-instance v0, Ldef/bwb;

    invoke-direct {v0, p1, p2}, Ldef/bwb;-><init>(Ldef/bwe;Ldef/bwe$b;)V

    move-object p1, v0

    goto :goto_0

    .line 51
    :cond_1
    sget-object v1, Ldef/bwd;->dOj:Ldef/bwd$b;

    check-cast v1, Ldef/bwe$c;

    invoke-interface {p1, v1}, Ldef/bwe;->b(Ldef/bwe$c;)Ldef/bwe;

    move-result-object p1

    .line 52
    sget-object v1, Ldef/bwg;->dOl:Ldef/bwg;

    if-ne p1, v1, :cond_2

    new-instance p1, Ldef/bwb;

    check-cast p2, Ldef/bwe;

    check-cast v0, Ldef/bwe$b;

    invoke-direct {p1, p2, v0}, Ldef/bwb;-><init>(Ldef/bwe;Ldef/bwe$b;)V

    goto :goto_0

    .line 53
    :cond_2
    new-instance v1, Ldef/bwb;

    new-instance v2, Ldef/bwb;

    invoke-direct {v2, p1, p2}, Ldef/bwb;-><init>(Ldef/bwe;Ldef/bwe$b;)V

    check-cast v2, Ldef/bwe;

    check-cast v0, Ldef/bwe$b;

    invoke-direct {v1, v2, v0}, Ldef/bwb;-><init>(Ldef/bwe;Ldef/bwe$b;)V

    move-object p1, v1

    .line 50
    :goto_0
    move-object p2, p1

    check-cast p2, Ldef/bwe;

    :goto_1
    return-object p2
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    check-cast p1, Ldef/bwe;

    check-cast p2, Ldef/bwe$b;

    invoke-virtual {p0, p1, p2}, Ldef/bwe$a$a;->invoke(Ldef/bwe;Ldef/bwe$b;)Ldef/bwe;

    move-result-object p1

    return-object p1
.end method
