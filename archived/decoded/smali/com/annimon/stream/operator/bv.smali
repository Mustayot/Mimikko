.class public Lcom/annimon/stream/operator/bv;
.super Ldef/kw$a;
.source "ObjFlatMapToDouble.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/kw$a;"
    }
.end annotation


# instance fields
.field private asD:Ldef/kx$a;

.field private final atN:Ldef/is;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/is<",
            "-TT;+",
            "Ldef/hp;",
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
            "Ldef/hp;",
            ">;)V"
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ldef/kw$a;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/annimon/stream/operator/bv;->iterator:Ljava/util/Iterator;

    .line 18
    iput-object p2, p0, Lcom/annimon/stream/operator/bv;->atN:Ldef/is;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 4

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/bv;->asD:Ldef/kx$a;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/bv;->asD:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 24
    iget-object v0, p0, Lcom/annimon/stream/operator/bv;->asD:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->next()Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    iput-wide v2, p0, Lcom/annimon/stream/operator/bv;->ast:D

    .line 25
    iput-boolean v1, p0, Lcom/annimon/stream/operator/bv;->hasNext:Z

    return-void

    .line 28
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/bv;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 29
    iget-object v0, p0, Lcom/annimon/stream/operator/bv;->asD:Ldef/kx$a;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/annimon/stream/operator/bv;->asD:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    .line 30
    :cond_1
    iget-object v0, p0, Lcom/annimon/stream/operator/bv;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 31
    iget-object v2, p0, Lcom/annimon/stream/operator/bv;->atN:Ldef/is;

    invoke-interface {v2, v0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/hp;

    if-eqz v0, :cond_2

    .line 33
    invoke-virtual {v0}, Ldef/hp;->uc()Ldef/kx$a;

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/bv;->asD:Ldef/kx$a;

    .line 36
    :cond_2
    iget-object v0, p0, Lcom/annimon/stream/operator/bv;->asD:Ldef/kx$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/bv;->asD:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 37
    iget-object v0, p0, Lcom/annimon/stream/operator/bv;->asD:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->next()Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    iput-wide v2, p0, Lcom/annimon/stream/operator/bv;->ast:D

    .line 38
    iput-boolean v1, p0, Lcom/annimon/stream/operator/bv;->hasNext:Z

    return-void

    :cond_3
    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lcom/annimon/stream/operator/bv;->hasNext:Z

    return-void
.end method
