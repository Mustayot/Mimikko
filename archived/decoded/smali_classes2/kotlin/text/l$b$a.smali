.class final Lkotlin/text/l$b$a;
.super Ldef/bzt;
.source "Regex.kt"

# interfaces
.implements Ldef/bxp;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkotlin/text/l$b;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bzt;",
        "Ldef/bxp<",
        "Ljava/lang/Integer;",
        "Lkotlin/text/h;",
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
        "\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    aMD = {
        "<anonymous>",
        "Lkotlin/text/MatchGroup;",
        "it",
        "",
        "invoke"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic this$0:Lkotlin/text/l$b;


# direct methods
.method constructor <init>(Lkotlin/text/l$b;)V
    .locals 0

    iput-object p1, p0, Lkotlin/text/l$b$a;->this$0:Lkotlin/text/l$b;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Ldef/bzt;-><init>(I)V

    return-void
.end method


# virtual methods
.method public synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 247
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lkotlin/text/l$b$a;->invoke(I)Lkotlin/text/h;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(I)Lkotlin/text/h;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 251
    iget-object v0, p0, Lkotlin/text/l$b$a;->this$0:Lkotlin/text/l$b;

    invoke-virtual {v0, p1}, Lkotlin/text/l$b;->sb(I)Lkotlin/text/h;

    move-result-object p1

    return-object p1
.end method
