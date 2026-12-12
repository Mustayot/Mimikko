.class final Lkotlin/text/m$c;
.super Ldef/bzt;
.source "Regex.kt"

# interfaces
.implements Ldef/bxo;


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
        "Ldef/bzt;",
        "Ldef/bxo<",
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
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u0004\u0018\u00010\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    aMD = {
        "<anonymous>",
        "Lkotlin/text/MatchResult;",
        "invoke"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic $input:Ljava/lang/CharSequence;

.field final synthetic $startIndex:I

.field final synthetic this$0:Lkotlin/text/m;


# direct methods
.method constructor <init>(Lkotlin/text/m;Ljava/lang/CharSequence;I)V
    .locals 0

    iput-object p1, p0, Lkotlin/text/m$c;->this$0:Lkotlin/text/m;

    iput-object p2, p0, Lkotlin/text/m$c;->$input:Ljava/lang/CharSequence;

    iput p3, p0, Lkotlin/text/m$c;->$startIndex:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ldef/bzt;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 96
    invoke-virtual {p0}, Lkotlin/text/m$c;->invoke()Lkotlin/text/k;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Lkotlin/text/k;
    .locals 3
    .annotation build Ldef/ckb;
    .end annotation

    .line 136
    iget-object v0, p0, Lkotlin/text/m$c;->this$0:Lkotlin/text/m;

    iget-object v1, p0, Lkotlin/text/m$c;->$input:Ljava/lang/CharSequence;

    iget v2, p0, Lkotlin/text/m$c;->$startIndex:I

    invoke-virtual {v0, v1, v2}, Lkotlin/text/m;->find(Ljava/lang/CharSequence;I)Lkotlin/text/k;

    move-result-object v0

    return-object v0
.end method
