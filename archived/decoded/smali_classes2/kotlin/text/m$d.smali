.class final Lkotlin/text/m$d;
.super Ldef/bzn;
.source "Regex.kt"

# interfaces
.implements Ldef/bxp;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkotlin/text/m;->findAll(Ljava/lang/CharSequence;I)Ldef/ccq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bzn;",
        "Ldef/bxp<",
        "Lkotlin/text/k;",
        "Lkotlin/text/k;",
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
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0002\u001a\u00020\u0001\u00a2\u0006\u0002\u0008\u0003"
    }
    aMD = {
        "<anonymous>",
        "Lkotlin/text/MatchResult;",
        "p1",
        "invoke"
    }
    k = 0x3
.end annotation


# static fields
.field public static final INSTANCE:Lkotlin/text/m$d;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lkotlin/text/m$d;

    invoke-direct {v0}, Lkotlin/text/m$d;-><init>()V

    sput-object v0, Lkotlin/text/m$d;->INSTANCE:Lkotlin/text/m$d;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ldef/bzn;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final getName()Ljava/lang/String;
    .locals 1

    const-string v0, "next"

    return-object v0
.end method

.method public final getOwner()Lkotlin/reflect/e;
    .locals 1

    const-class v0, Lkotlin/text/k;

    invoke-static {v0}, Ldef/car;->aG(Ljava/lang/Class;)Lkotlin/reflect/c;

    move-result-object v0

    return-object v0
.end method

.method public final getSignature()Ljava/lang/String;
    .locals 1

    const-string v0, "next()Lkotlin/text/MatchResult;"

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 96
    check-cast p1, Lkotlin/text/k;

    invoke-virtual {p0, p1}, Lkotlin/text/m$d;->invoke(Lkotlin/text/k;)Lkotlin/text/k;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlin/text/k;)Lkotlin/text/k;
    .locals 1
    .param p1    # Lkotlin/text/k;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/ckb;
    .end annotation

    const-string v0, "p1"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 136
    invoke-interface {p1}, Lkotlin/text/k;->aQR()Lkotlin/text/k;

    move-result-object p1

    return-object p1
.end method
