.class public Lcom/annimon/stream/operator/e;
.super Ldef/kx$a;
.source "DoubleFlatMap.java"


# instance fields
.field private final aqn:Ldef/kx$a;

.field private final asC:Ldef/im;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/im<",
            "+",
            "Ldef/hp;",
            ">;"
        }
    .end annotation
.end field

.field private asD:Ldef/kx$a;

.field private asE:Ldef/hp;


# direct methods
.method public constructor <init>(Ldef/kx$a;Ldef/im;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kx$a;",
            "Ldef/im<",
            "+",
            "Ldef/hp;",
            ">;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ldef/kx$a;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/annimon/stream/operator/e;->aqn:Ldef/kx$a;

    .line 17
    iput-object p2, p0, Lcom/annimon/stream/operator/e;->asC:Ldef/im;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 4

    .line 22
    iget-object v0, p0, Lcom/annimon/stream/operator/e;->asD:Ldef/kx$a;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/e;->asD:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 25
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/annimon/stream/operator/e;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 26
    iget-object v0, p0, Lcom/annimon/stream/operator/e;->asE:Ldef/hp;

    if-eqz v0, :cond_1

    .line 27
    iget-object v0, p0, Lcom/annimon/stream/operator/e;->asE:Ldef/hp;

    invoke-virtual {v0}, Ldef/hp;->close()V

    .line 28
    iput-object v2, p0, Lcom/annimon/stream/operator/e;->asE:Ldef/hp;

    .line 30
    :cond_1
    iget-object v0, p0, Lcom/annimon/stream/operator/e;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v2

    .line 31
    iget-object v0, p0, Lcom/annimon/stream/operator/e;->asC:Ldef/im;

    invoke-interface {v0, v2, v3}, Ldef/im;->apply(D)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/hp;

    if-nez v0, :cond_2

    goto :goto_0

    .line 35
    :cond_2
    iput-object v0, p0, Lcom/annimon/stream/operator/e;->asE:Ldef/hp;

    .line 36
    invoke-virtual {v0}, Ldef/hp;->uc()Ldef/kx$a;

    move-result-object v2

    invoke-virtual {v2}, Ldef/kx$a;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 37
    invoke-virtual {v0}, Ldef/hp;->uc()Ldef/kx$a;

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/e;->asD:Ldef/kx$a;

    return v1

    .line 41
    :cond_3
    iget-object v0, p0, Lcom/annimon/stream/operator/e;->asE:Ldef/hp;

    if-eqz v0, :cond_4

    .line 42
    iget-object v0, p0, Lcom/annimon/stream/operator/e;->asE:Ldef/hp;

    invoke-virtual {v0}, Ldef/hp;->close()V

    .line 43
    iput-object v2, p0, Lcom/annimon/stream/operator/e;->asE:Ldef/hp;

    :cond_4
    const/4 v0, 0x0

    return v0
.end method

.method public nextDouble()D
    .locals 2

    .line 50
    iget-object v0, p0, Lcom/annimon/stream/operator/e;->asD:Ldef/kx$a;

    if-eqz v0, :cond_0

    .line 53
    iget-object v0, p0, Lcom/annimon/stream/operator/e;->asD:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    return-wide v0

    .line 51
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
