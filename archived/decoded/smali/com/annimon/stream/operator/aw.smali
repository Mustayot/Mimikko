.class public Lcom/annimon/stream/operator/aw;
.super Ldef/kx$c;
.source "LongIterate.java"


# instance fields
.field private final att:Ldef/jn;

.field private atu:J


# direct methods
.method public constructor <init>(JLdef/jn;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$c;-><init>()V

    .line 12
    iput-object p3, p0, Lcom/annimon/stream/operator/aw;->att:Ldef/jn;

    .line 13
    iput-wide p1, p0, Lcom/annimon/stream/operator/aw;->atu:J

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public nextLong()J
    .locals 5

    .line 23
    iget-wide v0, p0, Lcom/annimon/stream/operator/aw;->atu:J

    .line 24
    iget-object v2, p0, Lcom/annimon/stream/operator/aw;->att:Ldef/jn;

    iget-wide v3, p0, Lcom/annimon/stream/operator/aw;->atu:J

    invoke-interface {v2, v3, v4}, Ldef/jn;->applyAsLong(J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/annimon/stream/operator/aw;->atu:J

    return-wide v0
.end method
