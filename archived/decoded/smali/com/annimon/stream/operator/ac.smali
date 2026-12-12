.class public Lcom/annimon/stream/operator/ac;
.super Ldef/kx$b;
.source "IntLimit.java"


# instance fields
.field private final aqt:Ldef/kx$b;

.field private index:J

.field private final maxSize:J


# direct methods
.method public constructor <init>(Ldef/kx$b;J)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$b;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/annimon/stream/operator/ac;->aqt:Ldef/kx$b;

    .line 13
    iput-wide p2, p0, Lcom/annimon/stream/operator/ac;->maxSize:J

    const-wide/16 p1, 0x0

    .line 14
    iput-wide p1, p0, Lcom/annimon/stream/operator/ac;->index:J

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 5

    .line 19
    iget-wide v0, p0, Lcom/annimon/stream/operator/ac;->index:J

    iget-wide v2, p0, Lcom/annimon/stream/operator/ac;->maxSize:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/ac;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public nextInt()I
    .locals 4

    .line 24
    iget-wide v0, p0, Lcom/annimon/stream/operator/ac;->index:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/annimon/stream/operator/ac;->index:J

    .line 25
    iget-object v0, p0, Lcom/annimon/stream/operator/ac;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    return v0
.end method
