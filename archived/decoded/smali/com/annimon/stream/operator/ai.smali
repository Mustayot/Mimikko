.class public Lcom/annimon/stream/operator/ai;
.super Ldef/kx$b;
.source "IntRangeClosed.java"


# instance fields
.field private asU:I

.field private final ath:I

.field private hasNext:Z


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$b;-><init>()V

    .line 12
    iput p2, p0, Lcom/annimon/stream/operator/ai;->ath:I

    .line 13
    iput p1, p0, Lcom/annimon/stream/operator/ai;->asU:I

    .line 14
    iget p1, p0, Lcom/annimon/stream/operator/ai;->asU:I

    if-gt p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/annimon/stream/operator/ai;->hasNext:Z

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 19
    iget-boolean v0, p0, Lcom/annimon/stream/operator/ai;->hasNext:Z

    return v0
.end method

.method public nextInt()I
    .locals 2

    .line 24
    iget v0, p0, Lcom/annimon/stream/operator/ai;->asU:I

    iget v1, p0, Lcom/annimon/stream/operator/ai;->ath:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Lcom/annimon/stream/operator/ai;->hasNext:Z

    .line 26
    iget v0, p0, Lcom/annimon/stream/operator/ai;->ath:I

    return v0

    .line 28
    :cond_0
    iget v0, p0, Lcom/annimon/stream/operator/ai;->asU:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/annimon/stream/operator/ai;->asU:I

    return v0
.end method
