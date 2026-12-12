.class public Lcom/annimon/stream/operator/br;
.super Ldef/ku;
.source "ObjDropWhileIndexed.java"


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

.field private final atM:Ldef/ix;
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
    iput-object p1, p0, Lcom/annimon/stream/operator/br;->atL:Ldef/ks;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/br;->atM:Ldef/ix;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 3

    .line 19
    iget-boolean v0, p0, Lcom/annimon/stream/operator/br;->isInit:Z

    if-nez v0, :cond_1

    .line 21
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/br;->atL:Ldef/ks;

    invoke-virtual {v0}, Ldef/ks;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/br;->hasNext:Z

    if-eqz v0, :cond_1

    .line 22
    iget-object v0, p0, Lcom/annimon/stream/operator/br;->atL:Ldef/ks;

    invoke-virtual {v0}, Ldef/ks;->getIndex()I

    move-result v0

    .line 23
    iget-object v1, p0, Lcom/annimon/stream/operator/br;->atL:Ldef/ks;

    invoke-virtual {v1}, Ldef/ks;->next()Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/annimon/stream/operator/br;->next:Ljava/lang/Object;

    .line 24
    iget-object v1, p0, Lcom/annimon/stream/operator/br;->atM:Ldef/ix;

    iget-object v2, p0, Lcom/annimon/stream/operator/br;->next:Ljava/lang/Object;

    invoke-interface {v1, v0, v2}, Ldef/ix;->e(ILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 30
    :cond_1
    iget-boolean v0, p0, Lcom/annimon/stream/operator/br;->hasNext:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/annimon/stream/operator/br;->atL:Ldef/ks;

    invoke-virtual {v0}, Ldef/ks;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/annimon/stream/operator/br;->hasNext:Z

    .line 31
    iget-boolean v0, p0, Lcom/annimon/stream/operator/br;->hasNext:Z

    if-nez v0, :cond_3

    return-void

    .line 33
    :cond_3
    iget-object v0, p0, Lcom/annimon/stream/operator/br;->atL:Ldef/ks;

    invoke-virtual {v0}, Ldef/ks;->next()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/br;->next:Ljava/lang/Object;

    return-void
.end method
