.class public Lcom/annimon/stream/operator/bw;
.super Ldef/kw$b;
.source "ObjFlatMapToInt.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/kw$b;"
    }
.end annotation


# instance fields
.field private asZ:Ldef/kx$b;

.field private final atN:Ldef/is;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/is<",
            "-TT;+",
            "Ldef/hs;",
            ">;"
        }
    .end annotation
.end field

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
            "Ldef/hs;",
            ">;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ldef/kw$b;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/annimon/stream/operator/bw;->iterator:Ljava/util/Iterator;

    .line 17
    iput-object p2, p0, Lcom/annimon/stream/operator/bw;->atN:Ldef/is;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 3

    .line 22
    iget-object v0, p0, Lcom/annimon/stream/operator/bw;->asZ:Ldef/kx$b;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/bw;->asZ:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/bw;->asZ:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->next()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/annimon/stream/operator/bw;->asu:I

    .line 24
    iput-boolean v1, p0, Lcom/annimon/stream/operator/bw;->hasNext:Z

    return-void

    .line 27
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/bw;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 28
    iget-object v0, p0, Lcom/annimon/stream/operator/bw;->asZ:Ldef/kx$b;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/annimon/stream/operator/bw;->asZ:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    .line 29
    :cond_1
    iget-object v0, p0, Lcom/annimon/stream/operator/bw;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 30
    iget-object v2, p0, Lcom/annimon/stream/operator/bw;->atN:Ldef/is;

    invoke-interface {v2, v0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/hs;

    if-eqz v0, :cond_2

    .line 32
    invoke-virtual {v0}, Ldef/hs;->ur()Ldef/kx$b;

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/bw;->asZ:Ldef/kx$b;

    .line 35
    :cond_2
    iget-object v0, p0, Lcom/annimon/stream/operator/bw;->asZ:Ldef/kx$b;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/bw;->asZ:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 36
    iget-object v0, p0, Lcom/annimon/stream/operator/bw;->asZ:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->next()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/annimon/stream/operator/bw;->asu:I

    .line 37
    iput-boolean v1, p0, Lcom/annimon/stream/operator/bw;->hasNext:Z

    return-void

    :cond_3
    const/4 v0, 0x0

    .line 41
    iput-boolean v0, p0, Lcom/annimon/stream/operator/bw;->hasNext:Z

    return-void
.end method
