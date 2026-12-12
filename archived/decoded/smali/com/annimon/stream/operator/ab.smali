.class public Lcom/annimon/stream/operator/ab;
.super Ldef/kx$b;
.source "IntIterate.java"


# instance fields
.field private asU:I

.field private final atc:Ldef/jf;


# direct methods
.method public constructor <init>(ILdef/jf;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$b;-><init>()V

    .line 12
    iput-object p2, p0, Lcom/annimon/stream/operator/ab;->atc:Ldef/jf;

    .line 13
    iput p1, p0, Lcom/annimon/stream/operator/ab;->asU:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public nextInt()I
    .locals 3

    .line 23
    iget v0, p0, Lcom/annimon/stream/operator/ab;->asU:I

    .line 24
    iget-object v1, p0, Lcom/annimon/stream/operator/ab;->atc:Ldef/jf;

    iget v2, p0, Lcom/annimon/stream/operator/ab;->asU:I

    invoke-interface {v1, v2}, Ldef/jf;->applyAsInt(I)I

    move-result v1

    iput v1, p0, Lcom/annimon/stream/operator/ab;->asU:I

    return v0
.end method
