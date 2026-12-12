.class public Lcom/annimon/stream/operator/q;
.super Ldef/kx$a;
.source "DoubleSkip.java"


# instance fields
.field private final aqn:Ldef/kx$a;

.field private asP:J

.field private final n:J


# direct methods
.method public constructor <init>(Ldef/kx$a;J)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$a;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/annimon/stream/operator/q;->aqn:Ldef/kx$a;

    .line 13
    iput-wide p2, p0, Lcom/annimon/stream/operator/q;->n:J

    const-wide/16 p1, 0x0

    .line 14
    iput-wide p1, p0, Lcom/annimon/stream/operator/q;->asP:J

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 5

    .line 19
    :goto_0
    iget-object v0, p0, Lcom/annimon/stream/operator/q;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 20
    iget-wide v0, p0, Lcom/annimon/stream/operator/q;->asP:J

    iget-wide v2, p0, Lcom/annimon/stream/operator/q;->n:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    goto :goto_1

    .line 23
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/q;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    .line 24
    iget-wide v0, p0, Lcom/annimon/stream/operator/q;->asP:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/annimon/stream/operator/q;->asP:J

    goto :goto_0

    .line 26
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/annimon/stream/operator/q;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextDouble()D
    .locals 2

    .line 31
    iget-object v0, p0, Lcom/annimon/stream/operator/q;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    return-wide v0
.end method
