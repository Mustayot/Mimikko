.class final Ldef/ccs$f;
.super Ldef/bzt;
.source "Sequences.kt"

# interfaces
.implements Ldef/bxp;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ccs;->e(Ldef/bxo;)Ldef/ccq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bzt;",
        "Ldef/bxp<",
        "TT;TT;>;"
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
        "\u0000\u000c\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\u0010\u0000\u001a\u0004\u0018\u0001H\u0001\"\u0008\u0008\u0000\u0010\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u0002H\u0001H\n\u00a2\u0006\u0004\u0008\u0004\u0010\u0005"
    }
    aMD = {
        "<anonymous>",
        "T",
        "",
        "it",
        "invoke",
        "(Ljava/lang/Object;)Ljava/lang/Object;"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic $nextFunction:Ldef/bxo;


# direct methods
.method constructor <init>(Ldef/bxo;)V
    .locals 0

    iput-object p1, p0, Ldef/ccs$f;->$nextFunction:Ldef/bxo;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Ldef/bzt;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1    # Ljava/lang/Object;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TT;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    const-string v0, "it"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 579
    iget-object p1, p0, Ldef/ccs$f;->$nextFunction:Ldef/bxo;

    invoke-interface {p1}, Ldef/bxo;->invoke()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
