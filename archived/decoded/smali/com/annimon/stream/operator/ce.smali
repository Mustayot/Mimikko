.class public Lcom/annimon/stream/operator/ce;
.super Ldef/kx$b;
.source "ObjMapToInt.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/kx$b;"
    }
.end annotation


# instance fields
.field private final atU:Ldef/kk;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/kk<",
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
.method public constructor <init>(Ljava/util/Iterator;Ldef/kk;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ldef/kk<",
            "-TT;>;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ldef/kx$b;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/ce;->iterator:Ljava/util/Iterator;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/ce;->atU:Ldef/kk;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/ce;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextInt()I
    .locals 2

    .line 24
    iget-object v0, p0, Lcom/annimon/stream/operator/ce;->atU:Ldef/kk;

    iget-object v1, p0, Lcom/annimon/stream/operator/ce;->iterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/kk;->applyAsInt(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
