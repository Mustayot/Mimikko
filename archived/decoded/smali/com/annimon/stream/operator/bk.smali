.class public Lcom/annimon/stream/operator/bk;
.super Ldef/kw$c;
.source "LongTakeWhile.java"


# instance fields
.field private final aqx:Ldef/kx$c;

.field private final ato:Ldef/jj;


# direct methods
.method public constructor <init>(Ldef/kx$c;Ldef/jj;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ldef/kw$c;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/bk;->aqx:Ldef/kx$c;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/bk;->ato:Ldef/jj;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 3

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/bk;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/bk;->ato:Ldef/jj;

    iget-object v1, p0, Lcom/annimon/stream/operator/bk;->aqx:Ldef/kx$c;

    .line 20
    invoke-virtual {v1}, Ldef/kx$c;->next()Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/annimon/stream/operator/bk;->asv:J

    invoke-interface {v0, v1, v2}, Ldef/jj;->test(J)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/annimon/stream/operator/bk;->hasNext:Z

    return-void
.end method
