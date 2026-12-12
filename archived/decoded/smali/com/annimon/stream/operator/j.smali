.class public Lcom/annimon/stream/operator/j;
.super Ldef/kx$b;
.source "DoubleMapToInt.java"


# instance fields
.field private final aqn:Ldef/kx$a;

.field private final asJ:Ldef/ip;


# direct methods
.method public constructor <init>(Ldef/kx$a;Ldef/ip;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$b;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/annimon/stream/operator/j;->aqn:Ldef/kx$a;

    .line 13
    iput-object p2, p0, Lcom/annimon/stream/operator/j;->asJ:Ldef/ip;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/annimon/stream/operator/j;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextInt()I
    .locals 3

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/j;->asJ:Ldef/ip;

    iget-object v1, p0, Lcom/annimon/stream/operator/j;->aqn:Ldef/kx$a;

    invoke-virtual {v1}, Ldef/kx$a;->nextDouble()D

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Ldef/ip;->applyAsInt(D)I

    move-result v0

    return v0
.end method
