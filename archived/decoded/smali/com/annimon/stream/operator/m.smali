.class public Lcom/annimon/stream/operator/m;
.super Ldef/kx$a;
.source "DoublePeek.java"


# instance fields
.field private final aqn:Ldef/kx$a;

.field private final asL:Ldef/il;


# direct methods
.method public constructor <init>(Ldef/kx$a;Ldef/il;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$a;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/annimon/stream/operator/m;->aqn:Ldef/kx$a;

    .line 13
    iput-object p2, p0, Lcom/annimon/stream/operator/m;->asL:Ldef/il;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/annimon/stream/operator/m;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextDouble()D
    .locals 3

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/m;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    .line 24
    iget-object v2, p0, Lcom/annimon/stream/operator/m;->asL:Ldef/il;

    invoke-interface {v2, v0, v1}, Ldef/il;->accept(D)V

    return-wide v0
.end method
