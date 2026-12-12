.class public Lcom/annimon/stream/operator/bb;
.super Ldef/kv;
.source "LongMapToObj.java"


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
.field private final aqx:Ldef/kx$c;

.field private final atp:Ldef/ji;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ji<",
            "+TR;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/kx$c;Ldef/ji;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kx$c;",
            "Ldef/ji<",
            "+TR;>;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ldef/kv;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/bb;->aqx:Ldef/kx$c;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/bb;->atp:Ldef/ji;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/bb;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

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
    iget-object v0, p0, Lcom/annimon/stream/operator/bb;->atp:Ldef/ji;

    iget-object v1, p0, Lcom/annimon/stream/operator/bb;->aqx:Ldef/kx$c;

    invoke-virtual {v1}, Ldef/kx$c;->nextLong()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Ldef/ji;->apply(J)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
