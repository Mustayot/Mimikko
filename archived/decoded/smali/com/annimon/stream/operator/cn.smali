.class public Lcom/annimon/stream/operator/cn;
.super Ldef/ku;
.source "ObjTakeUntilIndexed.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/ku<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final atL:Ldef/ks;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ks<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private final auh:Ldef/ix;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ix<",
            "-TT;>;"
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

    .line 12
    invoke-direct {p0}, Ldef/ku;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/cn;->atL:Ldef/ks;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/cn;->auh:Ldef/ix;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 3

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/cn;->atL:Ldef/ks;

    invoke-virtual {v0}, Ldef/ks;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/annimon/stream/operator/cn;->isInit:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/cn;->auh:Ldef/ix;

    iget-object v1, p0, Lcom/annimon/stream/operator/cn;->atL:Ldef/ks;

    invoke-virtual {v1}, Ldef/ks;->getIndex()I

    move-result v1

    iget-object v2, p0, Lcom/annimon/stream/operator/cn;->next:Ljava/lang/Object;

    invoke-interface {v0, v1, v2}, Ldef/ix;->e(ILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/annimon/stream/operator/cn;->hasNext:Z

    .line 20
    iget-boolean v0, p0, Lcom/annimon/stream/operator/cn;->hasNext:Z

    if-eqz v0, :cond_2

    .line 21
    iget-object v0, p0, Lcom/annimon/stream/operator/cn;->atL:Ldef/ks;

    invoke-virtual {v0}, Ldef/ks;->next()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/cn;->next:Ljava/lang/Object;

    :cond_2
    return-void
.end method
