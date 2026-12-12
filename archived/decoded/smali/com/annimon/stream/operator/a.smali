.class public Lcom/annimon/stream/operator/a;
.super Ldef/kx$a;
.source "DoubleArray.java"


# instance fields
.field private final asw:[D

.field private index:I


# direct methods
.method public constructor <init>([D)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ldef/kx$a;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/annimon/stream/operator/a;->asw:[D

    const/4 p1, 0x0

    .line 12
    iput p1, p0, Lcom/annimon/stream/operator/a;->index:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 22
    iget v0, p0, Lcom/annimon/stream/operator/a;->index:I

    iget-object v1, p0, Lcom/annimon/stream/operator/a;->asw:[D

    array-length v1, v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public nextDouble()D
    .locals 3

    .line 17
    iget-object v0, p0, Lcom/annimon/stream/operator/a;->asw:[D

    iget v1, p0, Lcom/annimon/stream/operator/a;->index:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/annimon/stream/operator/a;->index:I

    aget-wide v1, v0, v1

    return-wide v1
.end method
