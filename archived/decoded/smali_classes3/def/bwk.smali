.class final Ldef/bwk;
.super Ldef/bwj;
.source "SequenceBuilder.kt"

# interfaces
.implements Ldef/bwc;
.implements Ldef/cay;
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/bwj<",
        "TT;>;",
        "Ldef/bwc<",
        "Lkotlin/aq;",
        ">;",
        "Ldef/cay;",
        "Ljava/util/Iterator<",
        "TT;>;"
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
        "\u0000:\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010(\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000e\u0008\u0002\u0018\u0000*\u0004\u0008\u0000\u0010\u00012\u0008\u0012\u0004\u0012\u0002H\u00010\u00022\u0008\u0012\u0004\u0012\u0002H\u00010\u00032\u0008\u0012\u0004\u0012\u00020\u00050\u0004B\u0005\u00a2\u0006\u0002\u0010\u0006J\u0008\u0010\u0016\u001a\u00020\u0017H\u0002J\t\u0010\u0018\u001a\u00020\u0019H\u0096\u0002J\u000e\u0010\u001a\u001a\u00028\u0000H\u0096\u0002\u00a2\u0006\u0002\u0010\u001bJ\r\u0010\u001c\u001a\u00028\u0000H\u0002\u00a2\u0006\u0002\u0010\u001bJ\u0015\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u0005H\u0016\u00a2\u0006\u0002\u0010\u001fJ\u0010\u0010 \u001a\u00020\u00052\u0006\u0010!\u001a\u00020\u0017H\u0016J\u0019\u0010\"\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00028\u0000H\u0096@\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010#J\u001f\u0010$\u001a\u00020\u00052\u000c\u0010%\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0003H\u0096@\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010&R\u0014\u0010\u0007\u001a\u00020\u00088VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\t\u0010\nR\u0016\u0010\u000b\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u00010\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010\u000c\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010R\u0012\u0010\u0011\u001a\u0004\u0018\u00018\u0000X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0012R\u0012\u0010\u0013\u001a\u00060\u0014j\u0002`\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u0082\u0002\u0004\n\u0002\u0008\t\u00a8\u0006\'"
    }
    aMD = {
        "Lkotlin/coroutines/experimental/SequenceBuilderIterator;",
        "T",
        "Lkotlin/coroutines/experimental/SequenceBuilder;",
        "",
        "Lkotlin/coroutines/experimental/Continuation;",
        "",
        "()V",
        "context",
        "Lkotlin/coroutines/experimental/CoroutineContext;",
        "getContext",
        "()Lkotlin/coroutines/experimental/CoroutineContext;",
        "nextIterator",
        "nextStep",
        "getNextStep",
        "()Lkotlin/coroutines/experimental/Continuation;",
        "setNextStep",
        "(Lkotlin/coroutines/experimental/Continuation;)V",
        "nextValue",
        "Ljava/lang/Object;",
        "state",
        "",
        "Lkotlin/coroutines/experimental/State;",
        "exceptionalState",
        "",
        "hasNext",
        "",
        "next",
        "()Ljava/lang/Object;",
        "nextNotReady",
        "resume",
        "value",
        "(Lkotlin/Unit;)V",
        "resumeWithException",
        "exception",
        "yield",
        "(Ljava/lang/Object;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;",
        "yieldAll",
        "iterator",
        "(Ljava/util/Iterator;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private dNm:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private dOr:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private dOs:Ldef/bwc;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bwc<",
            "-",
            "Lkotlin/aq;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private state:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 104
    invoke-direct {p0}, Ldef/bwj;-><init>()V

    return-void
.end method

.method private final aNS()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 152
    invoke-virtual {p0}, Ldef/bwk;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ldef/bwk;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    check-cast v0, Ljava/lang/Throwable;

    throw v0
.end method

.method private final aNT()Ljava/lang/Throwable;
    .locals 3

    .line 155
    iget v0, p0, Ldef/bwk;->state:I

    packed-switch v0, :pswitch_data_0

    .line 158
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected state of the iterator: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ldef/bwk;->state:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Throwable;

    goto :goto_0

    .line 157
    :pswitch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Iterator has failed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Throwable;

    goto :goto_0

    .line 156
    :pswitch_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    check-cast v0, Ljava/lang/Throwable;

    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ldef/bwc;)Ljava/lang/Object;
    .locals 0
    .param p2    # Ldef/bwc;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ldef/bwc<",
            "-",
            "Lkotlin/aq;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    .line 163
    iput-object p1, p0, Ldef/bwk;->dNm:Ljava/lang/Object;

    const/4 p1, 0x3

    .line 164
    iput p1, p0, Ldef/bwk;->state:I

    .line 165
    invoke-static {p2}, Ldef/bwq;->d(Ldef/bwc;)Ldef/bwc;

    move-result-object p1

    .line 166
    invoke-virtual {p0, p1}, Ldef/bwk;->b(Ldef/bwc;)V

    .line 167
    invoke-static {}, Ldef/bwo;->aNV()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/util/Iterator;Ldef/bwc;)Ljava/lang/Object;
    .locals 1
    .param p1    # Ljava/util/Iterator;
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
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ldef/bwc<",
            "-",
            "Lkotlin/aq;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    .line 172
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p1, Lkotlin/aq;->dNh:Lkotlin/aq;

    return-object p1

    .line 173
    :cond_0
    iput-object p1, p0, Ldef/bwk;->dOr:Ljava/util/Iterator;

    const/4 p1, 0x2

    .line 174
    iput p1, p0, Ldef/bwk;->state:I

    .line 175
    invoke-static {p2}, Ldef/bwq;->d(Ldef/bwc;)Ldef/bwc;

    move-result-object p1

    .line 176
    invoke-virtual {p0, p1}, Ldef/bwk;->b(Ldef/bwc;)V

    .line 177
    invoke-static {}, Ldef/bwo;->aNV()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(Lkotlin/aq;)V
    .locals 1
    .param p1    # Lkotlin/aq;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "value"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x4

    .line 183
    iput p1, p0, Ldef/bwk;->state:I

    return-void
.end method

.method public final aNR()Ldef/bwc;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bwc<",
            "Lkotlin/aq;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    .line 108
    iget-object v0, p0, Ldef/bwk;->dOs:Ldef/bwc;

    return-object v0
.end method

.method public final b(Ldef/bwc;)V
    .locals 0
    .param p1    # Ldef/bwc;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bwc<",
            "-",
            "Lkotlin/aq;",
            ">;)V"
        }
    .end annotation

    .line 108
    iput-object p1, p0, Ldef/bwk;->dOs:Ldef/bwc;

    return-void
.end method

.method public getContext()Ldef/bwe;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 191
    sget-object v0, Ldef/bwg;->dOl:Ldef/bwg;

    check-cast v0, Ldef/bwe;

    return-object v0
.end method

.method public hasNext()Z
    .locals 3

    .line 112
    :goto_0
    iget v0, p0, Ldef/bwk;->state:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    .line 123
    invoke-direct {p0}, Ldef/bwk;->aNT()Ljava/lang/Throwable;

    move-result-object v0

    throw v0

    :pswitch_0
    const/4 v0, 0x0

    return v0

    :pswitch_1
    return v2

    .line 115
    :pswitch_2
    iget-object v0, p0, Ldef/bwk;->dOr:Ljava/util/Iterator;

    if-nez v0, :cond_0

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    .line 116
    iput v0, p0, Ldef/bwk;->state:I

    return v2

    .line 119
    :cond_1
    move-object v0, v1

    check-cast v0, Ljava/util/Iterator;

    iput-object v0, p0, Ldef/bwk;->dOr:Ljava/util/Iterator;

    :pswitch_3
    const/4 v0, 0x5

    .line 126
    iput v0, p0, Ldef/bwk;->state:I

    .line 127
    iget-object v0, p0, Ldef/bwk;->dOs:Ldef/bwc;

    if-nez v0, :cond_2

    invoke-static {}, Ldef/bzs;->aPe()V

    .line 128
    :cond_2
    check-cast v1, Ldef/bwc;

    iput-object v1, p0, Ldef/bwk;->dOs:Ldef/bwc;

    .line 129
    sget-object v1, Lkotlin/aq;->dNh:Lkotlin/aq;

    invoke-interface {v0, v1}, Ldef/bwc;->resume(Ljava/lang/Object;)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 134
    iget v0, p0, Ldef/bwk;->state:I

    packed-switch v0, :pswitch_data_0

    .line 147
    invoke-direct {p0}, Ldef/bwk;->aNT()Ljava/lang/Throwable;

    move-result-object v0

    throw v0

    :pswitch_0
    const/4 v0, 0x0

    .line 141
    iput v0, p0, Ldef/bwk;->state:I

    .line 143
    iget-object v0, p0, Ldef/bwk;->dNm:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 144
    iput-object v1, p0, Ldef/bwk;->dNm:Ljava/lang/Object;

    return-object v0

    :pswitch_1
    const/4 v0, 0x1

    .line 137
    iput v0, p0, Ldef/bwk;->state:I

    .line 138
    iget-object v0, p0, Ldef/bwk;->dOr:Ljava/util/Iterator;

    if-nez v0, :cond_0

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 135
    :pswitch_2
    invoke-direct {p0}, Ldef/bwk;->aNS()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public remove()V
    .locals 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public synthetic resume(Ljava/lang/Object;)V
    .locals 0

    .line 104
    check-cast p1, Lkotlin/aq;

    invoke-virtual {p0, p1}, Ldef/bwk;->a(Lkotlin/aq;)V

    return-void
.end method

.method public resumeWithException(Ljava/lang/Throwable;)V
    .locals 1
    .param p1    # Ljava/lang/Throwable;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "exception"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 187
    throw p1
.end method
