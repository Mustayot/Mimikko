.class public Lcom/annimon/stream/operator/ak;
.super Ldef/kw$b;
.source "IntScan.java"


# instance fields
.field private final aqt:Ldef/kx$b;

.field private final ati:Ldef/iy;


# direct methods
.method public constructor <init>(Ldef/kx$b;Ldef/iy;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ldef/kw$b;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/ak;->aqt:Ldef/kx$b;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/ak;->ati:Ldef/iy;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 3

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/ak;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/ak;->hasNext:Z

    .line 20
    iget-boolean v0, p0, Lcom/annimon/stream/operator/ak;->hasNext:Z

    if-eqz v0, :cond_1

    .line 21
    iget-object v0, p0, Lcom/annimon/stream/operator/ak;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->next()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 22
    iget-boolean v1, p0, Lcom/annimon/stream/operator/ak;->isInit:Z

    if-eqz v1, :cond_0

    .line 23
    iget-object v1, p0, Lcom/annimon/stream/operator/ak;->ati:Ldef/iy;

    iget v2, p0, Lcom/annimon/stream/operator/ak;->asu:I

    invoke-interface {v1, v2, v0}, Ldef/iy;->applyAsInt(II)I

    move-result v0

    iput v0, p0, Lcom/annimon/stream/operator/ak;->asu:I

    goto :goto_0

    .line 25
    :cond_0
    iput v0, p0, Lcom/annimon/stream/operator/ak;->asu:I

    :cond_1
    :goto_0
    return-void
.end method
