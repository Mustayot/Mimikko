.class public Lcom/annimon/stream/operator/cm;
.super Ldef/ku;
.source "ObjTakeUntil.java"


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
.field private final aug:Ldef/jr;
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
    iput-object p1, p0, Lcom/annimon/stream/operator/cm;->iterator:Ljava/util/Iterator;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/cm;->aug:Ldef/jr;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 2

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/cm;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/annimon/stream/operator/cm;->isInit:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/cm;->aug:Ldef/jr;

    iget-object v1, p0, Lcom/annimon/stream/operator/cm;->next:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ldef/jr;->test(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/annimon/stream/operator/cm;->hasNext:Z

    .line 20
    iget-boolean v0, p0, Lcom/annimon/stream/operator/cm;->hasNext:Z

    if-eqz v0, :cond_2

    .line 21
    iget-object v0, p0, Lcom/annimon/stream/operator/cm;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/cm;->next:Ljava/lang/Object;

    :cond_2
    return-void
.end method
