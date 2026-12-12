.class public Lcom/annimon/stream/operator/l;
.super Ldef/kv;
.source "DoubleMapToObj.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/kv<",
        "TR;>;"
    }
.end annotation


# instance fields
.field private final aqn:Ldef/kx$a;

.field private final asC:Ldef/im;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/im<",
            "+TR;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/kx$a;Ldef/im;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kx$a;",
            "Ldef/im<",
            "+TR;>;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ldef/kv;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/l;->aqn:Ldef/kx$a;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/l;->asC:Ldef/im;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/l;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    return v0
.end method

.method public vx()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TR;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lcom/annimon/stream/operator/l;->asC:Ldef/im;

    iget-object v1, p0, Lcom/annimon/stream/operator/l;->aqn:Ldef/kx$a;

    invoke-virtual {v1}, Ldef/kx$a;->nextDouble()D

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Ldef/im;->apply(D)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
