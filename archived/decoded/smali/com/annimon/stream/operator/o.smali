.class public Lcom/annimon/stream/operator/o;
.super Ldef/kw$a;
.source "DoubleScan.java"


# instance fields
.field private final aqn:Ldef/kx$a;

.field private final asN:Ldef/ik;


# direct methods
.method public constructor <init>(Ldef/kx$a;Ldef/ik;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ldef/kw$a;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/o;->aqn:Ldef/kx$a;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/o;->asN:Ldef/ik;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 5

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/o;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/o;->hasNext:Z

    .line 20
    iget-boolean v0, p0, Lcom/annimon/stream/operator/o;->hasNext:Z

    if-eqz v0, :cond_1

    .line 21
    iget-object v0, p0, Lcom/annimon/stream/operator/o;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    .line 22
    iget-boolean v2, p0, Lcom/annimon/stream/operator/o;->isInit:Z

    if-eqz v2, :cond_0

    .line 23
    iget-object v2, p0, Lcom/annimon/stream/operator/o;->asN:Ldef/ik;

    iget-wide v3, p0, Lcom/annimon/stream/operator/o;->ast:D

    invoke-interface {v2, v3, v4, v0, v1}, Ldef/ik;->applyAsDouble(DD)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/annimon/stream/operator/o;->ast:D

    goto :goto_0

    .line 25
    :cond_0
    iput-wide v0, p0, Lcom/annimon/stream/operator/o;->ast:D

    :cond_1
    :goto_0
    return-void
.end method
