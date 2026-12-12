.class public Lcom/annimon/stream/operator/co;
.super Ldef/ku;
.source "ObjTakeWhile.java"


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
.field private final atK:Ldef/jr;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/jr<",
            "-TT;>;"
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
.method public constructor <init>(Ljava/util/Iterator;Ldef/jr;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ldef/jr<",
            "-TT;>;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ldef/ku;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/co;->iterator:Ljava/util/Iterator;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/co;->atK:Ldef/jr;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 2

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/co;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/co;->atK:Ldef/jr;

    iget-object v1, p0, Lcom/annimon/stream/operator/co;->iterator:Ljava/util/Iterator;

    .line 20
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/annimon/stream/operator/co;->next:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ldef/jr;->test(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/annimon/stream/operator/co;->hasNext:Z

    return-void
.end method
