.class public Lcom/annimon/stream/operator/bc;
.super Ldef/kx$c;
.source "LongPeek.java"


# instance fields
.field private final aqx:Ldef/kx$c;

.field private final aty:Ldef/jh;


# direct methods
.method public constructor <init>(Ldef/kx$c;Ldef/jh;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$c;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/annimon/stream/operator/bc;->aqx:Ldef/kx$c;

    .line 13
    iput-object p2, p0, Lcom/annimon/stream/operator/bc;->aty:Ldef/jh;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/annimon/stream/operator/bc;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextLong()J
    .locals 3

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/bc;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v0

    .line 24
    iget-object v2, p0, Lcom/annimon/stream/operator/bc;->aty:Ldef/jh;

    invoke-interface {v2, v0, v1}, Ldef/jh;->accept(J)V

    return-wide v0
.end method
