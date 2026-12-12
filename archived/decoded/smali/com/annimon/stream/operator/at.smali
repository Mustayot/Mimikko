.class public Lcom/annimon/stream/operator/at;
.super Ldef/kx$c;
.source "LongFilter.java"


# instance fields
.field private final aqx:Ldef/kx$c;

.field private asB:Z

.field private asv:J

.field private final ato:Ldef/jj;

.field private hasNext:Z


# direct methods
.method public constructor <init>(Ldef/kx$c;Ldef/jj;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ldef/kx$c;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/annimon/stream/operator/at;->aqx:Ldef/kx$c;

    .line 16
    iput-object p2, p0, Lcom/annimon/stream/operator/at;->ato:Ldef/jj;

    return-void
.end method

.method private vw()V
    .locals 3

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/at;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 42
    iget-object v0, p0, Lcom/annimon/stream/operator/at;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/annimon/stream/operator/at;->asv:J

    .line 43
    iget-object v0, p0, Lcom/annimon/stream/operator/at;->ato:Ldef/jj;

    iget-wide v1, p0, Lcom/annimon/stream/operator/at;->asv:J

    invoke-interface {v0, v1, v2}, Ldef/jj;->test(J)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 44
    iput-boolean v0, p0, Lcom/annimon/stream/operator/at;->hasNext:Z

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lcom/annimon/stream/operator/at;->hasNext:Z

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 21
    iget-boolean v0, p0, Lcom/annimon/stream/operator/at;->asB:Z

    if-nez v0, :cond_0

    .line 22
    invoke-direct {p0}, Lcom/annimon/stream/operator/at;->vw()V

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lcom/annimon/stream/operator/at;->asB:Z

    .line 25
    :cond_0
    iget-boolean v0, p0, Lcom/annimon/stream/operator/at;->hasNext:Z

    return v0
.end method

.method public nextLong()J
    .locals 2

    .line 30
    iget-boolean v0, p0, Lcom/annimon/stream/operator/at;->asB:Z

    if-nez v0, :cond_0

    .line 31
    invoke-virtual {p0}, Lcom/annimon/stream/operator/at;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/at;->hasNext:Z

    .line 33
    :cond_0
    iget-boolean v0, p0, Lcom/annimon/stream/operator/at;->hasNext:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lcom/annimon/stream/operator/at;->asB:Z

    .line 37
    iget-wide v0, p0, Lcom/annimon/stream/operator/at;->asv:J

    return-wide v0

    .line 34
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
