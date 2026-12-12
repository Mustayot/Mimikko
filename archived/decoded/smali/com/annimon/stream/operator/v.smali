.class public Lcom/annimon/stream/operator/v;
.super Ldef/kx$b;
.source "IntCodePoints.java"


# instance fields
.field private final asS:Ljava/lang/CharSequence;

.field private final asT:Z

.field private asU:I

.field private length:I


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ldef/kx$b;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/annimon/stream/operator/v;->asS:Ljava/lang/CharSequence;

    .line 15
    instance-of p1, p1, Ljava/lang/String;

    iput-boolean p1, p0, Lcom/annimon/stream/operator/v;->asT:Z

    const/4 p1, 0x0

    .line 16
    iput p1, p0, Lcom/annimon/stream/operator/v;->asU:I

    const/4 p1, -0x1

    .line 17
    iput p1, p0, Lcom/annimon/stream/operator/v;->length:I

    return-void
.end method

.method private vy()I
    .locals 2

    .line 44
    iget-boolean v0, p0, Lcom/annimon/stream/operator/v;->asT:Z

    if-eqz v0, :cond_1

    .line 45
    iget v0, p0, Lcom/annimon/stream/operator/v;->length:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 46
    iget-object v0, p0, Lcom/annimon/stream/operator/v;->asS:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    iput v0, p0, Lcom/annimon/stream/operator/v;->length:I

    .line 48
    :cond_0
    iget v0, p0, Lcom/annimon/stream/operator/v;->length:I

    return v0

    .line 50
    :cond_1
    iget-object v0, p0, Lcom/annimon/stream/operator/v;->asS:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    return v0
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 22
    iget v0, p0, Lcom/annimon/stream/operator/v;->asU:I

    invoke-direct {p0}, Lcom/annimon/stream/operator/v;->vy()I

    move-result v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public nextInt()I
    .locals 4

    .line 27
    invoke-direct {p0}, Lcom/annimon/stream/operator/v;->vy()I

    move-result v0

    .line 28
    iget v1, p0, Lcom/annimon/stream/operator/v;->asU:I

    if-ge v1, v0, :cond_1

    .line 32
    iget-object v1, p0, Lcom/annimon/stream/operator/v;->asS:Ljava/lang/CharSequence;

    iget v2, p0, Lcom/annimon/stream/operator/v;->asU:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/annimon/stream/operator/v;->asU:I

    invoke-interface {v1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    .line 33
    invoke-static {v1}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_0

    iget v2, p0, Lcom/annimon/stream/operator/v;->asU:I

    if-ge v2, v0, :cond_0

    .line 34
    iget-object v0, p0, Lcom/annimon/stream/operator/v;->asS:Ljava/lang/CharSequence;

    iget v2, p0, Lcom/annimon/stream/operator/v;->asU:I

    invoke-interface {v0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    .line 35
    invoke-static {v0}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 36
    iget v2, p0, Lcom/annimon/stream/operator/v;->asU:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/annimon/stream/operator/v;->asU:I

    .line 37
    invoke-static {v1, v0}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v0

    return v0

    :cond_0
    return v1

    .line 29
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
