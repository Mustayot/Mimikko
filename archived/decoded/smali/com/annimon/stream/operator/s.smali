.class public Lcom/annimon/stream/operator/s;
.super Ldef/kw$a;
.source "DoubleTakeUntil.java"


# instance fields
.field private final aqn:Ldef/kx$a;

.field private final asR:Ldef/in;


# direct methods
.method public constructor <init>(Ldef/kx$a;Ldef/in;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ldef/kw$a;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/s;->aqn:Ldef/kx$a;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/s;->asR:Ldef/in;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 3

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/s;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/annimon/stream/operator/s;->isInit:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/s;->asR:Ldef/in;

    iget-wide v1, p0, Lcom/annimon/stream/operator/s;->ast:D

    invoke-interface {v0, v1, v2}, Ldef/in;->test(D)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/annimon/stream/operator/s;->hasNext:Z

    .line 20
    iget-boolean v0, p0, Lcom/annimon/stream/operator/s;->hasNext:Z

    if-eqz v0, :cond_2

    .line 21
    iget-object v0, p0, Lcom/annimon/stream/operator/s;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->next()Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/annimon/stream/operator/s;->ast:D

    :cond_2
    return-void
.end method
