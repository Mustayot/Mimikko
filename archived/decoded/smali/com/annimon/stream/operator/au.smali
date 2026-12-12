.class public Lcom/annimon/stream/operator/au;
.super Ldef/kx$c;
.source "LongFlatMap.java"


# instance fields
.field private final aqx:Ldef/kx$c;

.field private final atp:Ldef/ji;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ji<",
            "+",
            "Ldef/ht;",
            ">;"
        }
    .end annotation
.end field

.field private atq:Ldef/kx$c;

.field private atr:Ldef/ht;


# direct methods
.method public constructor <init>(Ldef/kx$c;Ldef/ji;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kx$c;",
            "Ldef/ji<",
            "+",
            "Ldef/ht;",
            ">;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ldef/kx$c;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/annimon/stream/operator/au;->aqx:Ldef/kx$c;

    .line 17
    iput-object p2, p0, Lcom/annimon/stream/operator/au;->atp:Ldef/ji;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 4

    .line 22
    iget-object v0, p0, Lcom/annimon/stream/operator/au;->atq:Ldef/kx$c;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/au;->atq:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 25
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/annimon/stream/operator/au;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 26
    iget-object v0, p0, Lcom/annimon/stream/operator/au;->atr:Ldef/ht;

    if-eqz v0, :cond_1

    .line 27
    iget-object v0, p0, Lcom/annimon/stream/operator/au;->atr:Ldef/ht;

    invoke-virtual {v0}, Ldef/ht;->close()V

    .line 28
    iput-object v2, p0, Lcom/annimon/stream/operator/au;->atr:Ldef/ht;

    .line 30
    :cond_1
    iget-object v0, p0, Lcom/annimon/stream/operator/au;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v2

    .line 31
    iget-object v0, p0, Lcom/annimon/stream/operator/au;->atp:Ldef/ji;

    invoke-interface {v0, v2, v3}, Ldef/ji;->apply(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/ht;

    if-nez v0, :cond_2

    goto :goto_0

    .line 35
    :cond_2
    iput-object v0, p0, Lcom/annimon/stream/operator/au;->atr:Ldef/ht;

    .line 36
    invoke-virtual {v0}, Ldef/ht;->uB()Ldef/kx$c;

    move-result-object v2

    invoke-virtual {v2}, Ldef/kx$c;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 37
    invoke-virtual {v0}, Ldef/ht;->uB()Ldef/kx$c;

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/au;->atq:Ldef/kx$c;

    return v1

    .line 41
    :cond_3
    iget-object v0, p0, Lcom/annimon/stream/operator/au;->atr:Ldef/ht;

    if-eqz v0, :cond_4

    .line 42
    iget-object v0, p0, Lcom/annimon/stream/operator/au;->atr:Ldef/ht;

    invoke-virtual {v0}, Ldef/ht;->close()V

    .line 43
    iput-object v2, p0, Lcom/annimon/stream/operator/au;->atr:Ldef/ht;

    :cond_4
    const/4 v0, 0x0

    return v0
.end method

.method public nextLong()J
    .locals 2

    .line 50
    iget-object v0, p0, Lcom/annimon/stream/operator/au;->atq:Ldef/kx$c;

    if-eqz v0, :cond_0

    .line 53
    iget-object v0, p0, Lcom/annimon/stream/operator/au;->atq:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v0

    return-wide v0

    .line 51
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
