.class public Lcom/annimon/stream/operator/bt;
.super Ljava/lang/Object;
.source "ObjFilterIndexed.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private asB:Z

.field private final atL:Ldef/ks;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ks<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private final atM:Ldef/ix;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ix<",
            "-TT;>;"
        }
    .end annotation
.end field

.field private hasNext:Z

.field private next:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/ks;Ldef/ix;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ks<",
            "+TT;>;",
            "Ldef/ix<",
            "-TT;>;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/annimon/stream/operator/bt;->atL:Ldef/ks;

    .line 17
    iput-object p2, p0, Lcom/annimon/stream/operator/bt;->atM:Ldef/ix;

    return-void
.end method

.method private vw()V
    .locals 3

    .line 42
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/bt;->atL:Ldef/ks;

    invoke-virtual {v0}, Ldef/ks;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 43
    iget-object v0, p0, Lcom/annimon/stream/operator/bt;->atL:Ldef/ks;

    invoke-virtual {v0}, Ldef/ks;->getIndex()I

    move-result v0

    .line 44
    iget-object v1, p0, Lcom/annimon/stream/operator/bt;->atL:Ldef/ks;

    invoke-virtual {v1}, Ldef/ks;->next()Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/annimon/stream/operator/bt;->next:Ljava/lang/Object;

    .line 45
    iget-object v1, p0, Lcom/annimon/stream/operator/bt;->atM:Ldef/ix;

    iget-object v2, p0, Lcom/annimon/stream/operator/bt;->next:Ljava/lang/Object;

    invoke-interface {v1, v0, v2}, Ldef/ix;->e(ILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 46
    iput-boolean v0, p0, Lcom/annimon/stream/operator/bt;->hasNext:Z

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lcom/annimon/stream/operator/bt;->hasNext:Z

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 22
    iget-boolean v0, p0, Lcom/annimon/stream/operator/bt;->asB:Z

    if-nez v0, :cond_0

    .line 23
    invoke-direct {p0}, Lcom/annimon/stream/operator/bt;->vw()V

    const/4 v0, 0x1

    .line 24
    iput-boolean v0, p0, Lcom/annimon/stream/operator/bt;->asB:Z

    .line 26
    :cond_0
    iget-boolean v0, p0, Lcom/annimon/stream/operator/bt;->hasNext:Z

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 31
    iget-boolean v0, p0, Lcom/annimon/stream/operator/bt;->asB:Z

    if-nez v0, :cond_0

    .line 32
    invoke-virtual {p0}, Lcom/annimon/stream/operator/bt;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/bt;->hasNext:Z

    .line 34
    :cond_0
    iget-boolean v0, p0, Lcom/annimon/stream/operator/bt;->hasNext:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/annimon/stream/operator/bt;->asB:Z

    .line 38
    iget-object v0, p0, Lcom/annimon/stream/operator/bt;->next:Ljava/lang/Object;

    return-object v0

    .line 35
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .locals 2

    .line 55
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "remove not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
