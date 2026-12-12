.class public Lcom/annimon/stream/operator/i;
.super Ldef/kx$a;
.source "DoubleMap.java"


# instance fields
.field private final aqn:Ldef/kx$a;

.field private final asI:Ldef/ir;


# direct methods
.method public constructor <init>(Ldef/kx$a;Ldef/ir;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$a;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/annimon/stream/operator/i;->aqn:Ldef/kx$a;

    .line 13
    iput-object p2, p0, Lcom/annimon/stream/operator/i;->asI:Ldef/ir;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/annimon/stream/operator/i;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextDouble()D
    .locals 3

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/i;->asI:Ldef/ir;

    iget-object v1, p0, Lcom/annimon/stream/operator/i;->aqn:Ldef/kx$a;

    invoke-virtual {v1}, Ldef/kx$a;->nextDouble()D

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Ldef/ir;->applyAsDouble(D)D

    move-result-wide v0

    return-wide v0
.end method
