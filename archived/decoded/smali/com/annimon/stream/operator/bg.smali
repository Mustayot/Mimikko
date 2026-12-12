.class public Lcom/annimon/stream/operator/bg;
.super Ldef/kw$c;
.source "LongScanIdentity.java"


# instance fields
.field private final aqx:Ldef/kx$c;

.field private final atA:Ldef/jg;

.field private final atB:J


# direct methods
.method public constructor <init>(Ldef/kx$c;JLdef/jg;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ldef/kw$c;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/annimon/stream/operator/bg;->aqx:Ldef/kx$c;

    .line 15
    iput-wide p2, p0, Lcom/annimon/stream/operator/bg;->atB:J

    .line 16
    iput-object p4, p0, Lcom/annimon/stream/operator/bg;->atA:Ldef/jg;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 5

    .line 21
    iget-boolean v0, p0, Lcom/annimon/stream/operator/bg;->isInit:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lcom/annimon/stream/operator/bg;->hasNext:Z

    .line 24
    iget-wide v0, p0, Lcom/annimon/stream/operator/bg;->atB:J

    iput-wide v0, p0, Lcom/annimon/stream/operator/bg;->asv:J

    return-void

    .line 27
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/bg;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/bg;->hasNext:Z

    .line 28
    iget-boolean v0, p0, Lcom/annimon/stream/operator/bg;->hasNext:Z

    if-eqz v0, :cond_1

    .line 29
    iget-object v0, p0, Lcom/annimon/stream/operator/bg;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->next()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 30
    iget-object v2, p0, Lcom/annimon/stream/operator/bg;->atA:Ldef/jg;

    iget-wide v3, p0, Lcom/annimon/stream/operator/bg;->asv:J

    invoke-interface {v2, v3, v4, v0, v1}, Ldef/jg;->applyAsLong(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/annimon/stream/operator/bg;->asv:J

    :cond_1
    return-void
.end method
