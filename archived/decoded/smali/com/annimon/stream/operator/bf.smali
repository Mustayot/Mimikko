.class public Lcom/annimon/stream/operator/bf;
.super Ldef/kw$c;
.source "LongScan.java"


# instance fields
.field private final aqx:Ldef/kx$c;

.field private final atA:Ldef/jg;


# direct methods
.method public constructor <init>(Ldef/kx$c;Ldef/jg;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ldef/kw$c;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/bf;->aqx:Ldef/kx$c;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/bf;->atA:Ldef/jg;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 5

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/bf;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/bf;->hasNext:Z

    .line 20
    iget-boolean v0, p0, Lcom/annimon/stream/operator/bf;->hasNext:Z

    if-eqz v0, :cond_1

    .line 21
    iget-object v0, p0, Lcom/annimon/stream/operator/bf;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v0

    .line 22
    iget-boolean v2, p0, Lcom/annimon/stream/operator/bf;->isInit:Z

    if-eqz v2, :cond_0

    .line 23
    iget-object v2, p0, Lcom/annimon/stream/operator/bf;->atA:Ldef/jg;

    iget-wide v3, p0, Lcom/annimon/stream/operator/bf;->asv:J

    invoke-interface {v2, v3, v4, v0, v1}, Ldef/jg;->applyAsLong(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/annimon/stream/operator/bf;->asv:J

    goto :goto_0

    .line 25
    :cond_0
    iput-wide v0, p0, Lcom/annimon/stream/operator/bf;->asv:J

    :cond_1
    :goto_0
    return-void
.end method
