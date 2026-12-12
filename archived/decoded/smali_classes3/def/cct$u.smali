.class final Ldef/cct$u;
.super Ldef/bwp;
.source "_Sequences.kt"

# interfaces
.implements Ldef/bya;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cct;->f(Ldef/ccq;Ldef/bya;)Ldef/ccq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bwp;",
        "Ldef/bya<",
        "Ldef/bwj<",
        "-TR;>;",
        "Ldef/bwc<",
        "-",
        "Lkotlin/aq;",
        ">;",
        "Ljava/lang/Object;",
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
        "\u0000\u0012\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u0002\"\u0004\u0008\u0001\u0010\u0003*\u0008\u0012\u0004\u0012\u0002H\u00030\u0004H\n\u00a2\u0006\u0004\u0008\u0005\u0010\u0006"
    }
    aMD = {
        "<anonymous>",
        "",
        "T",
        "R",
        "Lkotlin/coroutines/experimental/SequenceBuilder;",
        "invoke",
        "(Lkotlin/coroutines/experimental/SequenceBuilder;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic $transform:Ldef/bya;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field private p$:Ldef/bwj;

.field final synthetic receiver$0:Ldef/ccq;


# direct methods
.method constructor <init>(Ldef/ccq;Ldef/bya;Ldef/bwc;)V
    .locals 0

    iput-object p1, p0, Ldef/cct$u;->receiver$0:Ldef/ccq;

    iput-object p2, p0, Ldef/cct$u;->$transform:Ldef/bya;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Ldef/bwp;-><init>(ILdef/bwc;)V

    return-void
.end method


# virtual methods
.method public final create(Ldef/bwj;Ldef/bwc;)Ldef/bwc;
    .locals 3
    .param p1    # Ldef/bwj;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Ldef/bwc;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bwj<",
            "-TR;>;",
            "Ldef/bwc<",
            "-",
            "Lkotlin/aq;",
            ">;)",
            "Ldef/bwc<",
            "Lkotlin/aq;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "$receiver"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "continuation"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ldef/cct$u;

    iget-object v1, p0, Ldef/cct$u;->receiver$0:Ldef/ccq;

    iget-object v2, p0, Ldef/cct$u;->$transform:Ldef/bya;

    invoke-direct {v0, v1, v2, p2}, Ldef/cct$u;-><init>(Ldef/ccq;Ldef/bya;Ldef/bwc;)V

    iput-object p1, v0, Ldef/cct$u;->p$:Ldef/bwj;

    return-object v0
.end method

.method public bridge synthetic create(Ljava/lang/Object;Ldef/bwc;)Ldef/bwc;
    .locals 0

    check-cast p1, Ldef/bwj;

    invoke-virtual {p0, p1, p2}, Ldef/cct$u;->create(Ldef/bwj;Ldef/bwc;)Ldef/bwc;

    move-result-object p1

    return-object p1
.end method

.method public final doResume(Ljava/lang/Object;Ljava/lang/Throwable;)Ljava/lang/Object;
    .locals 5
    .param p1    # Ljava/lang/Object;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Throwable;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation build Ldef/ckb;
    .end annotation

    invoke-static {}, Ldef/bwo;->aNV()Ljava/lang/Object;

    move-result-object p1

    .line 1644
    iget v0, p0, Ldef/bwp;->label:I

    packed-switch v0, :pswitch_data_0

    .line 1653
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1644
    :pswitch_0
    iget-object v0, p0, Ldef/cct$u;->L$3:Ljava/lang/Object;

    iget-object v1, p0, Ldef/cct$u;->L$2:Ljava/lang/Object;

    iget-object v1, p0, Ldef/cct$u;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/util/Iterator;

    iget-object v2, p0, Ldef/cct$u;->L$0:Ljava/lang/Object;

    check-cast v2, Ldef/bwj;

    if-nez p2, :cond_0

    move-object p2, v0

    goto :goto_0

    :cond_0
    throw p2

    :pswitch_1
    if-nez p2, :cond_4

    iget-object p2, p0, Ldef/cct$u;->p$:Ldef/bwj;

    .line 1645
    iget-object v0, p0, Ldef/cct$u;->receiver$0:Ldef/ccq;

    invoke-interface {v0}, Ldef/ccq;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 1646
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object p1, Lkotlin/aq;->dNh:Lkotlin/aq;

    return-object p1

    .line 1647
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, p2

    move-object p2, v1

    move-object v1, v0

    :goto_0
    move-object v0, p1

    move-object p1, p0

    .line 1648
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1649
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1650
    iget-object v4, p1, Ldef/cct$u;->$transform:Ldef/bya;

    invoke-interface {v4, p2, v3}, Ldef/bya;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v2, p1, Ldef/cct$u;->L$0:Ljava/lang/Object;

    iput-object v1, p1, Ldef/cct$u;->L$1:Ljava/lang/Object;

    iput-object p2, p1, Ldef/cct$u;->L$2:Ljava/lang/Object;

    iput-object v3, p1, Ldef/cct$u;->L$3:Ljava/lang/Object;

    const/4 p2, 0x1

    iput p2, p1, Ldef/bwp;->label:I

    invoke-virtual {v2, v4, p1}, Ldef/bwj;->a(Ljava/lang/Object;Ldef/bwc;)Ljava/lang/Object;

    move-result-object p2

    const/4 v4, 0x2

    invoke-static {v4}, Ldef/bzp;->mark(I)V

    if-ne p2, v0, :cond_2

    return-object v0

    :cond_2
    move-object p2, v3

    goto :goto_1

    .line 1653
    :cond_3
    sget-object p1, Lkotlin/aq;->dNh:Lkotlin/aq;

    return-object p1

    .line 1644
    :cond_4
    throw p2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ldef/bwj;Ldef/bwc;)Ljava/lang/Object;
    .locals 1
    .param p1    # Ldef/bwj;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Ldef/bwc;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bwj<",
            "-TR;>;",
            "Ldef/bwc<",
            "-",
            "Lkotlin/aq;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    const-string v0, "$receiver"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "continuation"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ldef/cct$u;->create(Ldef/bwj;Ldef/bwc;)Ldef/bwc;

    move-result-object p1

    check-cast p1, Ldef/cct$u;

    sget-object p2, Lkotlin/aq;->dNh:Lkotlin/aq;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Ldef/cct$u;->doResume(Ljava/lang/Object;Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ldef/bwj;

    check-cast p2, Ldef/bwc;

    invoke-virtual {p0, p1, p2}, Ldef/cct$u;->invoke(Ldef/bwj;Ldef/bwc;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
