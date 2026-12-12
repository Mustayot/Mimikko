.class public Lcom/annimon/stream/operator/p;
.super Ldef/kw$a;
.source "DoubleScanIdentity.java"


# instance fields
.field private final aqn:Ldef/kx$a;

.field private final asN:Ldef/ik;

.field private final asO:D


# direct methods
.method public constructor <init>(Ldef/kx$a;DLdef/ik;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ldef/kw$a;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/annimon/stream/operator/p;->aqn:Ldef/kx$a;

    .line 16
    iput-wide p2, p0, Lcom/annimon/stream/operator/p;->asO:D

    .line 17
    iput-object p4, p0, Lcom/annimon/stream/operator/p;->asN:Ldef/ik;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 5

    .line 22
    iget-boolean v0, p0, Lcom/annimon/stream/operator/p;->isInit:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 24
    iput-boolean v0, p0, Lcom/annimon/stream/operator/p;->hasNext:Z

    .line 25
    iget-wide v0, p0, Lcom/annimon/stream/operator/p;->asO:D

    iput-wide v0, p0, Lcom/annimon/stream/operator/p;->ast:D

    return-void

    .line 28
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/p;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/p;->hasNext:Z

    .line 29
    iget-boolean v0, p0, Lcom/annimon/stream/operator/p;->hasNext:Z

    if-eqz v0, :cond_1

    .line 30
    iget-object v0, p0, Lcom/annimon/stream/operator/p;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->next()Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    .line 31
    iget-object v2, p0, Lcom/annimon/stream/operator/p;->asN:Ldef/ik;

    iget-wide v3, p0, Lcom/annimon/stream/operator/p;->ast:D

    invoke-interface {v2, v3, v4, v0, v1}, Ldef/ik;->applyAsDouble(DD)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/annimon/stream/operator/p;->ast:D

    :cond_1
    return-void
.end method
