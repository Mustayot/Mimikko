.class public Lcom/annimon/stream/operator/ch;
.super Ldef/ku;
.source "ObjScan.java"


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
.field private final auc:Ldef/id;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/id<",
            "TT;TT;TT;>;"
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
.method public constructor <init>(Ljava/util/Iterator;Ldef/id;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ldef/id<",
            "TT;TT;TT;>;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ldef/ku;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/ch;->iterator:Ljava/util/Iterator;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/ch;->auc:Ldef/id;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 3

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/ch;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/ch;->hasNext:Z

    .line 20
    iget-boolean v0, p0, Lcom/annimon/stream/operator/ch;->hasNext:Z

    if-eqz v0, :cond_1

    .line 21
    iget-object v0, p0, Lcom/annimon/stream/operator/ch;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 22
    iget-boolean v1, p0, Lcom/annimon/stream/operator/ch;->isInit:Z

    if-eqz v1, :cond_0

    .line 23
    iget-object v1, p0, Lcom/annimon/stream/operator/ch;->auc:Ldef/id;

    iget-object v2, p0, Lcom/annimon/stream/operator/ch;->next:Ljava/lang/Object;

    invoke-interface {v1, v2, v0}, Ldef/id;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/ch;->next:Ljava/lang/Object;

    goto :goto_0

    .line 25
    :cond_0
    iput-object v0, p0, Lcom/annimon/stream/operator/ch;->next:Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method
