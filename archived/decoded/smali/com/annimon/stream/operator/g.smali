.class public Lcom/annimon/stream/operator/g;
.super Ldef/kx$a;
.source "DoubleIterate.java"


# instance fields
.field private final asG:Ldef/ir;

.field private asH:D


# direct methods
.method public constructor <init>(DLdef/ir;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$a;-><init>()V

    .line 12
    iput-object p3, p0, Lcom/annimon/stream/operator/g;->asG:Ldef/ir;

    .line 13
    iput-wide p1, p0, Lcom/annimon/stream/operator/g;->asH:D

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public nextDouble()D
    .locals 5

    .line 23
    iget-wide v0, p0, Lcom/annimon/stream/operator/g;->asH:D

    .line 24
    iget-object v2, p0, Lcom/annimon/stream/operator/g;->asG:Ldef/ir;

    iget-wide v3, p0, Lcom/annimon/stream/operator/g;->asH:D

    invoke-interface {v2, v3, v4}, Ldef/ir;->applyAsDouble(D)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/annimon/stream/operator/g;->asH:D

    return-wide v0
.end method
