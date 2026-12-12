.class final Lkotlin/collections/bf$a;
.super Ldef/bwp;
.source "SlidingWindow.kt"

# interfaces
.implements Ldef/bya;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkotlin/collections/bf;->a(Ljava/util/Iterator;IIZZ)Ljava/util/Iterator;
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
        "-",
        "Ljava/util/List<",
        "+TT;>;>;",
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
        "\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u0002*\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u0002H\u00020\u00040\u0003H\n\u00a2\u0006\u0004\u0008\u0005\u0010\u0006"
    }
    aMD = {
        "<anonymous>",
        "",
        "T",
        "Lkotlin/coroutines/experimental/SequenceBuilder;",
        "",
        "invoke",
        "(Lkotlin/coroutines/experimental/SequenceBuilder;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic $iterator:Ljava/util/Iterator;

.field final synthetic $partialWindows:Z

.field final synthetic $reuseBuffer:Z

.field final synthetic $size:I

.field final synthetic $step:I

.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field private p$:Ldef/bwj;


# direct methods
.method constructor <init>(IILjava/util/Iterator;ZZLdef/bwc;)V
    .locals 0

    iput p1, p0, Lkotlin/collections/bf$a;->$step:I

    iput p2, p0, Lkotlin/collections/bf$a;->$size:I

    iput-object p3, p0, Lkotlin/collections/bf$a;->$iterator:Ljava/util/Iterator;

    iput-boolean p4, p0, Lkotlin/collections/bf$a;->$reuseBuffer:Z

    iput-boolean p5, p0, Lkotlin/collections/bf$a;->$partialWindows:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Ldef/bwp;-><init>(ILdef/bwc;)V

    return-void
.end method


# virtual methods
.method public final create(Ldef/bwj;Ldef/bwc;)Ldef/bwc;
    .locals 8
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
            "-",
            "Ljava/util/List<",
            "+TT;>;>;",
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

    new-instance v0, Lkotlin/collections/bf$a;

    iget v2, p0, Lkotlin/collections/bf$a;->$step:I

    iget v3, p0, Lkotlin/collections/bf$a;->$size:I

    iget-object v4, p0, Lkotlin/collections/bf$a;->$iterator:Ljava/util/Iterator;

    iget-boolean v5, p0, Lkotlin/collections/bf$a;->$reuseBuffer:Z

    iget-boolean v6, p0, Lkotlin/collections/bf$a;->$partialWindows:Z

    move-object v1, v0

    move-object v7, p2

    invoke-direct/range {v1 .. v7}, Lkotlin/collections/bf$a;-><init>(IILjava/util/Iterator;ZZLdef/bwc;)V

    iput-object p1, v0, Lkotlin/collections/bf$a;->p$:Ldef/bwj;

    return-object v0
.end method

.method public bridge synthetic create(Ljava/lang/Object;Ldef/bwc;)Ldef/bwc;
    .locals 0

    check-cast p1, Ldef/bwj;

    invoke-virtual {p0, p1, p2}, Lkotlin/collections/bf$a;->create(Ldef/bwj;Ldef/bwc;)Ldef/bwc;

    move-result-object p1

    return-object p1
.end method

.method public final doResume(Ljava/lang/Object;Ljava/lang/Throwable;)Ljava/lang/Object;
    .locals 11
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

    .line 37
    iget v0, p0, Ldef/bwp;->label:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    packed-switch v0, :pswitch_data_0

    .line 71
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 37
    :pswitch_0
    iget-object p1, p0, Lkotlin/collections/bf$a;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlin/collections/ba;

    iget p1, p0, Lkotlin/collections/bf$a;->I$0:I

    if-nez p2, :cond_0

    goto/16 :goto_9

    :cond_0
    throw p2

    :pswitch_1
    iget-object v0, p0, Lkotlin/collections/bf$a;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlin/collections/ba;

    iget v3, p0, Lkotlin/collections/bf$a;->I$0:I

    iget-object v4, p0, Lkotlin/collections/bf$a;->L$0:Ljava/lang/Object;

    check-cast v4, Ldef/bwj;

    if-nez p2, :cond_1

    move-object p2, p1

    move-object p1, p0

    goto/16 :goto_8

    :cond_1
    throw p2

    :pswitch_2
    iget-object v0, p0, Lkotlin/collections/bf$a;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/util/Iterator;

    iget-object v3, p0, Lkotlin/collections/bf$a;->L$2:Ljava/lang/Object;

    iget-object v3, p0, Lkotlin/collections/bf$a;->L$1:Ljava/lang/Object;

    check-cast v3, Lkotlin/collections/ba;

    iget v4, p0, Lkotlin/collections/bf$a;->I$0:I

    iget-object v5, p0, Lkotlin/collections/bf$a;->L$0:Ljava/lang/Object;

    check-cast v5, Ldef/bwj;

    if-nez p2, :cond_2

    move-object p2, p1

    move-object p1, p0

    goto/16 :goto_5

    :cond_2
    throw p2

    :pswitch_3
    iget p1, p0, Lkotlin/collections/bf$a;->I$1:I

    iget-object p1, p0, Lkotlin/collections/bf$a;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/util/ArrayList;

    iget p1, p0, Lkotlin/collections/bf$a;->I$0:I

    if-nez p2, :cond_3

    goto/16 :goto_9

    :cond_3
    throw p2

    :pswitch_4
    iget-object v0, p0, Lkotlin/collections/bf$a;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/util/Iterator;

    iget-object v3, p0, Lkotlin/collections/bf$a;->L$2:Ljava/lang/Object;

    iget v3, p0, Lkotlin/collections/bf$a;->I$1:I

    iget-object v3, p0, Lkotlin/collections/bf$a;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/util/ArrayList;

    iget v4, p0, Lkotlin/collections/bf$a;->I$0:I

    iget-object v5, p0, Lkotlin/collections/bf$a;->L$0:Ljava/lang/Object;

    check-cast v5, Ldef/bwj;

    if-nez p2, :cond_4

    move-object v6, p1

    move p2, v4

    move-object p1, p0

    goto :goto_1

    :cond_4
    throw p2

    :pswitch_5
    if-nez p2, :cond_14

    iget-object p2, p0, Lkotlin/collections/bf$a;->p$:Ldef/bwj;

    .line 38
    iget v0, p0, Lkotlin/collections/bf$a;->$step:I

    iget v3, p0, Lkotlin/collections/bf$a;->$size:I

    sub-int/2addr v0, v3

    if-ltz v0, :cond_b

    .line 40
    new-instance v3, Ljava/util/ArrayList;

    iget v4, p0, Lkotlin/collections/bf$a;->$size:I

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v4, 0x0

    .line 42
    iget-object v5, p0, Lkotlin/collections/bf$a;->$iterator:Ljava/util/Iterator;

    move-object v6, p1

    move-object p1, p0

    move-object v10, v5

    move-object v5, p2

    move p2, v0

    move-object v0, v10

    :cond_5
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    if-lez v4, :cond_6

    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    .line 44
    :cond_6
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 45
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v8

    iget v9, p1, Lkotlin/collections/bf$a;->$size:I

    if-ne v8, v9, :cond_5

    .line 46
    iput-object v5, p1, Lkotlin/collections/bf$a;->L$0:Ljava/lang/Object;

    iput p2, p1, Lkotlin/collections/bf$a;->I$0:I

    iput-object v3, p1, Lkotlin/collections/bf$a;->L$1:Ljava/lang/Object;

    iput v4, p1, Lkotlin/collections/bf$a;->I$1:I

    iput-object v7, p1, Lkotlin/collections/bf$a;->L$2:Ljava/lang/Object;

    iput-object v0, p1, Lkotlin/collections/bf$a;->L$3:Ljava/lang/Object;

    iput v1, p1, Ldef/bwp;->label:I

    invoke-virtual {v5, v3, p1}, Ldef/bwj;->a(Ljava/lang/Object;Ldef/bwc;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2}, Ldef/bzp;->mark(I)V

    if-ne v4, v6, :cond_7

    return-object v6

    .line 47
    :cond_7
    :goto_1
    iget-boolean v4, p1, Lkotlin/collections/bf$a;->$reuseBuffer:Z

    if-eqz v4, :cond_8

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    goto :goto_2

    :cond_8
    new-instance v3, Ljava/util/ArrayList;

    iget v4, p1, Lkotlin/collections/bf$a;->$size:I

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    :goto_2
    move v4, p2

    goto :goto_0

    .line 51
    :cond_9
    move-object v0, v3

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v1

    if-eqz v0, :cond_13

    .line 52
    iget-boolean v0, p1, Lkotlin/collections/bf$a;->$partialWindows:Z

    if-nez v0, :cond_a

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget v1, p1, Lkotlin/collections/bf$a;->$size:I

    if-ne v0, v1, :cond_13

    :cond_a
    iput p2, p1, Lkotlin/collections/bf$a;->I$0:I

    iput-object v3, p1, Lkotlin/collections/bf$a;->L$0:Ljava/lang/Object;

    iput v4, p1, Lkotlin/collections/bf$a;->I$1:I

    iput v2, p1, Ldef/bwp;->label:I

    invoke-virtual {v5, v3, p1}, Ldef/bwj;->a(Ljava/lang/Object;Ldef/bwc;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2}, Ldef/bzp;->mark(I)V

    if-ne p1, v6, :cond_13

    return-object v6

    .line 55
    :cond_b
    new-instance v3, Lkotlin/collections/ba;

    iget v4, p0, Lkotlin/collections/bf$a;->$size:I

    invoke-direct {v3, v4}, Lkotlin/collections/ba;-><init>(I)V

    .line 56
    iget-object v4, p0, Lkotlin/collections/bf$a;->$iterator:Ljava/util/Iterator;

    move-object v5, p2

    move-object p2, p1

    move-object p1, p0

    move-object v10, v4

    move v4, v0

    move-object v0, v10

    :cond_c
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 57
    invoke-virtual {v3, v6}, Lkotlin/collections/ba;->add(Ljava/lang/Object;)V

    .line 58
    invoke-virtual {v3}, Lkotlin/collections/ba;->isFull()Z

    move-result v7

    if-eqz v7, :cond_c

    .line 59
    iget-boolean v7, p1, Lkotlin/collections/bf$a;->$reuseBuffer:Z

    if-eqz v7, :cond_d

    move-object v7, v3

    check-cast v7, Ljava/util/List;

    goto :goto_4

    :cond_d
    new-instance v7, Ljava/util/ArrayList;

    move-object v8, v3

    check-cast v8, Ljava/util/Collection;

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    check-cast v7, Ljava/util/List;

    :goto_4
    iput-object v5, p1, Lkotlin/collections/bf$a;->L$0:Ljava/lang/Object;

    iput v4, p1, Lkotlin/collections/bf$a;->I$0:I

    iput-object v3, p1, Lkotlin/collections/bf$a;->L$1:Ljava/lang/Object;

    iput-object v6, p1, Lkotlin/collections/bf$a;->L$2:Ljava/lang/Object;

    iput-object v0, p1, Lkotlin/collections/bf$a;->L$3:Ljava/lang/Object;

    const/4 v6, 0x3

    iput v6, p1, Ldef/bwp;->label:I

    invoke-virtual {v5, v7, p1}, Ldef/bwj;->a(Ljava/lang/Object;Ldef/bwc;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v2}, Ldef/bzp;->mark(I)V

    if-ne v6, p2, :cond_e

    return-object p2

    .line 60
    :cond_e
    :goto_5
    iget v6, p1, Lkotlin/collections/bf$a;->$step:I

    invoke-virtual {v3, v6}, Lkotlin/collections/ba;->rx(I)V

    goto :goto_3

    .line 63
    :cond_f
    iget-boolean v0, p1, Lkotlin/collections/bf$a;->$partialWindows:Z

    if-eqz v0, :cond_13

    move-object v0, v3

    move v3, v4

    move-object v4, v5

    .line 64
    :goto_6
    invoke-virtual {v0}, Lkotlin/collections/ba;->size()I

    move-result v5

    iget v6, p1, Lkotlin/collections/bf$a;->$step:I

    if-le v5, v6, :cond_12

    .line 65
    iget-boolean v5, p1, Lkotlin/collections/bf$a;->$reuseBuffer:Z

    if-eqz v5, :cond_10

    move-object v5, v0

    check-cast v5, Ljava/util/List;

    goto :goto_7

    :cond_10
    new-instance v5, Ljava/util/ArrayList;

    move-object v6, v0

    check-cast v6, Ljava/util/Collection;

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    check-cast v5, Ljava/util/List;

    :goto_7
    iput-object v4, p1, Lkotlin/collections/bf$a;->L$0:Ljava/lang/Object;

    iput v3, p1, Lkotlin/collections/bf$a;->I$0:I

    iput-object v0, p1, Lkotlin/collections/bf$a;->L$1:Ljava/lang/Object;

    const/4 v6, 0x4

    iput v6, p1, Ldef/bwp;->label:I

    invoke-virtual {v4, v5, p1}, Ldef/bwj;->a(Ljava/lang/Object;Ldef/bwc;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2}, Ldef/bzp;->mark(I)V

    if-ne v5, p2, :cond_11

    return-object p2

    .line 66
    :cond_11
    :goto_8
    iget v5, p1, Lkotlin/collections/bf$a;->$step:I

    invoke-virtual {v0, v5}, Lkotlin/collections/ba;->rx(I)V

    goto :goto_6

    .line 68
    :cond_12
    move-object v5, v0

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    xor-int/2addr v1, v5

    if-eqz v1, :cond_13

    iput v3, p1, Lkotlin/collections/bf$a;->I$0:I

    iput-object v0, p1, Lkotlin/collections/bf$a;->L$0:Ljava/lang/Object;

    const/4 v1, 0x5

    iput v1, p1, Ldef/bwp;->label:I

    invoke-virtual {v4, v0, p1}, Ldef/bwj;->a(Ljava/lang/Object;Ldef/bwc;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2}, Ldef/bzp;->mark(I)V

    if-ne p1, p2, :cond_13

    return-object p2

    .line 71
    :cond_13
    :goto_9
    sget-object p1, Lkotlin/aq;->dNh:Lkotlin/aq;

    return-object p1

    .line 37
    :cond_14
    throw p2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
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
            "-",
            "Ljava/util/List<",
            "+TT;>;>;",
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

    invoke-virtual {p0, p1, p2}, Lkotlin/collections/bf$a;->create(Ldef/bwj;Ldef/bwc;)Ldef/bwc;

    move-result-object p1

    check-cast p1, Lkotlin/collections/bf$a;

    sget-object p2, Lkotlin/aq;->dNh:Lkotlin/aq;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lkotlin/collections/bf$a;->doResume(Ljava/lang/Object;Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ldef/bwj;

    check-cast p2, Ldef/bwc;

    invoke-virtual {p0, p1, p2}, Lkotlin/collections/bf$a;->invoke(Ldef/bwj;Ldef/bwc;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
