.class public Lcom/annimon/stream/operator/bp;
.super Ldef/ku;
.source "ObjDistinctBy.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "K:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/ku<",
        "TT;>;"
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

.field private final atJ:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "TK;>;"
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
            "-TT;+TK;>;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ldef/ku;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/annimon/stream/operator/bp;->iterator:Ljava/util/Iterator;

    .line 17
    iput-object p2, p0, Lcom/annimon/stream/operator/bp;->atF:Ldef/is;

    .line 18
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/annimon/stream/operator/bp;->atJ:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 2

    .line 23
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/bp;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/bp;->hasNext:Z

    if-eqz v0, :cond_1

    .line 24
    iget-object v0, p0, Lcom/annimon/stream/operator/bp;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/bp;->next:Ljava/lang/Object;

    .line 25
    iget-object v0, p0, Lcom/annimon/stream/operator/bp;->atF:Ldef/is;

    iget-object v1, p0, Lcom/annimon/stream/operator/bp;->next:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 26
    iget-object v1, p0, Lcom/annimon/stream/operator/bp;->atJ:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_1
    return-void
.end method
