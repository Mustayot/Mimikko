.class public Lcom/annimon/stream/operator/bx;
.super Ldef/kw$c;
.source "ObjFlatMapToLong.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/kw$c;"
    }
.end annotation


# instance fields
.field private final atN:Ldef/is;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/is<",
            "-TT;+",
            "Ldef/ht;",
            ">;"
        }
    .end annotation
.end field

.field private atq:Ldef/kx$c;

.field private final iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Iterator;Ldef/is;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ldef/is<",
            "-TT;+",
            "Ldef/ht;",
            ">;)V"
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ldef/kw$c;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/annimon/stream/operator/bx;->iterator:Ljava/util/Iterator;

    .line 18
    iput-object p2, p0, Lcom/annimon/stream/operator/bx;->atN:Ldef/is;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 4

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/bx;->atq:Ldef/kx$c;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/bx;->atq:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 24
    iget-object v0, p0, Lcom/annimon/stream/operator/bx;->atq:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->next()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/annimon/stream/operator/bx;->asv:J

    .line 25
    iput-boolean v1, p0, Lcom/annimon/stream/operator/bx;->hasNext:Z

    return-void

    .line 28
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/bx;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 29
    iget-object v0, p0, Lcom/annimon/stream/operator/bx;->atq:Ldef/kx$c;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/annimon/stream/operator/bx;->atq:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    .line 30
    :cond_1
    iget-object v0, p0, Lcom/annimon/stream/operator/bx;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 31
    iget-object v2, p0, Lcom/annimon/stream/operator/bx;->atN:Ldef/is;

    invoke-interface {v2, v0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/ht;

    if-eqz v0, :cond_2

    .line 33
    invoke-virtual {v0}, Ldef/ht;->uB()Ldef/kx$c;

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/bx;->atq:Ldef/kx$c;

    .line 36
    :cond_2
    iget-object v0, p0, Lcom/annimon/stream/operator/bx;->atq:Ldef/kx$c;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/bx;->atq:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 37
    iget-object v0, p0, Lcom/annimon/stream/operator/bx;->atq:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->next()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/annimon/stream/operator/bx;->asv:J

    .line 38
    iput-boolean v1, p0, Lcom/annimon/stream/operator/bx;->hasNext:Z

    return-void

    :cond_3
    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lcom/annimon/stream/operator/bx;->hasNext:Z

    return-void
.end method
