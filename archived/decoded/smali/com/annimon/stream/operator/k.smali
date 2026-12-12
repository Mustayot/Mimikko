.class public Lcom/annimon/stream/operator/k;
.super Ldef/kx$c;
.source "DoubleMapToLong.java"


# instance fields
.field private final aqn:Ldef/kx$a;

.field private final asK:Ldef/iq;


# direct methods
.method public constructor <init>(Ldef/kx$a;Ldef/iq;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$c;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/annimon/stream/operator/k;->aqn:Ldef/kx$a;

    .line 13
    iput-object p2, p0, Lcom/annimon/stream/operator/k;->asK:Ldef/iq;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/annimon/stream/operator/k;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextLong()J
    .locals 3

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/k;->asK:Ldef/iq;

    iget-object v1, p0, Lcom/annimon/stream/operator/k;->aqn:Ldef/kx$a;

    invoke-virtual {v1}, Ldef/kx$a;->nextDouble()D

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Ldef/iq;->applyAsLong(D)J

    move-result-wide v0

    return-wide v0
.end method
