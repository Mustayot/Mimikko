.class public Lcom/annimon/stream/operator/bi;
.super Ldef/kw$c;
.source "LongSorted.java"


# instance fields
.field private final aqx:Ldef/kx$c;

.field private atC:[J

.field private index:I


# direct methods
.method public constructor <init>(Ldef/kx$c;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ldef/kw$c;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/annimon/stream/operator/bi;->aqx:Ldef/kx$c;

    const/4 p1, 0x0

    .line 16
    iput p1, p0, Lcom/annimon/stream/operator/bi;->index:I

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 3

    .line 21
    iget-boolean v0, p0, Lcom/annimon/stream/operator/bi;->isInit:Z

    if-nez v0, :cond_0

    .line 22
    iget-object v0, p0, Lcom/annimon/stream/operator/bi;->aqx:Ldef/kx$c;

    invoke-static {v0}, Ldef/kp;->b(Ldef/kx$c;)[J

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/bi;->atC:[J

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/bi;->atC:[J

    invoke-static {v0}, Ljava/util/Arrays;->sort([J)V

    .line 25
    :cond_0
    iget v0, p0, Lcom/annimon/stream/operator/bi;->index:I

    iget-object v1, p0, Lcom/annimon/stream/operator/bi;->atC:[J

    array-length v1, v1

    if-ge v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/annimon/stream/operator/bi;->hasNext:Z

    .line 26
    iget-boolean v0, p0, Lcom/annimon/stream/operator/bi;->hasNext:Z

    if-eqz v0, :cond_2

    .line 27
    iget-object v0, p0, Lcom/annimon/stream/operator/bi;->atC:[J

    iget v1, p0, Lcom/annimon/stream/operator/bi;->index:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/annimon/stream/operator/bi;->index:I

    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/annimon/stream/operator/bi;->asv:J

    :cond_2
    return-void
.end method
