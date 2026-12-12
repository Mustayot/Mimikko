.class public Lcom/annimon/stream/operator/bm;
.super Ldef/kv;
.source "ObjChunkBy.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "K:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/kv<",
        "Ljava/util/List<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field private final atF:Ldef/is;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/is<",
            "-TT;+TK;>;"
        }
    .end annotation
.end field

.field private atG:Z

.field private final iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private next:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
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
            "-TT;+TK;>;)V"
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ldef/kv;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/annimon/stream/operator/bm;->iterator:Ljava/util/Iterator;

    .line 18
    iput-object p2, p0, Lcom/annimon/stream/operator/bm;->atF:Ldef/is;

    return-void
.end method

.method private peek()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 45
    iget-boolean v0, p0, Lcom/annimon/stream/operator/bm;->atG:Z

    if-nez v0, :cond_0

    .line 46
    iget-object v0, p0, Lcom/annimon/stream/operator/bm;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/bm;->next:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 47
    iput-boolean v0, p0, Lcom/annimon/stream/operator/bm;->atG:Z

    .line 49
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/bm;->next:Ljava/lang/Object;

    return-object v0
.end method

.method private vA()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Lcom/annimon/stream/operator/bm;->peek()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    .line 40
    iput-boolean v1, p0, Lcom/annimon/stream/operator/bm;->atG:Z

    return-object v0
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 23
    iget-boolean v0, p0, Lcom/annimon/stream/operator/bm;->atG:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/annimon/stream/operator/bm;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public synthetic vx()Ljava/lang/Object;
    .locals 1

    .line 9
    invoke-virtual {p0}, Lcom/annimon/stream/operator/bm;->vz()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public vz()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lcom/annimon/stream/operator/bm;->atF:Ldef/is;

    invoke-direct {p0}, Lcom/annimon/stream/operator/bm;->peek()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 30
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 32
    :cond_0
    invoke-direct {p0}, Lcom/annimon/stream/operator/bm;->vA()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 33
    iget-object v2, p0, Lcom/annimon/stream/operator/bm;->iterator:Ljava/util/Iterator;

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/annimon/stream/operator/bm;->atF:Ldef/is;

    invoke-direct {p0}, Lcom/annimon/stream/operator/bm;->peek()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    :cond_1
    return-object v1
.end method
