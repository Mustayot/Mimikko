.class public Lcom/annimon/stream/operator/ci;
.super Ldef/ku;
.source "ObjScanIdentity.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/ku<",
        "TR;>;"
    }
.end annotation


# instance fields
.field private final auc:Ldef/id;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/id<",
            "-TR;-TT;+TR;>;"
        }
    .end annotation
.end field

.field private final aud:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TR;"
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
.method public constructor <init>(Ljava/util/Iterator;Ljava/lang/Object;Ldef/id;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;TR;",
            "Ldef/id<",
            "-TR;-TT;+TR;>;)V"
        }
    .end annotation

    .line 14
    invoke-direct {p0}, Ldef/ku;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/annimon/stream/operator/ci;->iterator:Ljava/util/Iterator;

    .line 16
    iput-object p2, p0, Lcom/annimon/stream/operator/ci;->aud:Ljava/lang/Object;

    .line 17
    iput-object p3, p0, Lcom/annimon/stream/operator/ci;->auc:Ldef/id;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 3

    .line 22
    iget-boolean v0, p0, Lcom/annimon/stream/operator/ci;->isInit:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 24
    iput-boolean v0, p0, Lcom/annimon/stream/operator/ci;->hasNext:Z

    .line 25
    iget-object v0, p0, Lcom/annimon/stream/operator/ci;->aud:Ljava/lang/Object;

    iput-object v0, p0, Lcom/annimon/stream/operator/ci;->next:Ljava/lang/Object;

    return-void

    .line 28
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/ci;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/ci;->hasNext:Z

    .line 29
    iget-boolean v0, p0, Lcom/annimon/stream/operator/ci;->hasNext:Z

    if-eqz v0, :cond_1

    .line 30
    iget-object v0, p0, Lcom/annimon/stream/operator/ci;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 31
    iget-object v1, p0, Lcom/annimon/stream/operator/ci;->auc:Ldef/id;

    iget-object v2, p0, Lcom/annimon/stream/operator/ci;->next:Ljava/lang/Object;

    invoke-interface {v1, v2, v0}, Ldef/id;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/ci;->next:Ljava/lang/Object;

    :cond_1
    return-void
.end method
