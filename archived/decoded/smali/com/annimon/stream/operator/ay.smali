.class public Lcom/annimon/stream/operator/ay;
.super Ldef/kx$c;
.source "LongMap.java"


# instance fields
.field private final aqx:Ldef/kx$c;

.field private final atv:Ldef/jn;


# direct methods
.method public constructor <init>(Ldef/kx$c;Ldef/jn;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$c;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/annimon/stream/operator/ay;->aqx:Ldef/kx$c;

    .line 13
    iput-object p2, p0, Lcom/annimon/stream/operator/ay;->atv:Ldef/jn;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/annimon/stream/operator/ay;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextLong()J
    .locals 3

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/ay;->atv:Ldef/jn;

    iget-object v1, p0, Lcom/annimon/stream/operator/ay;->aqx:Ldef/kx$c;

    invoke-virtual {v1}, Ldef/kx$c;->nextLong()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Ldef/jn;->applyAsLong(J)J

    move-result-wide v0

    return-wide v0
.end method
