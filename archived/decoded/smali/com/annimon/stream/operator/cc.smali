.class public Lcom/annimon/stream/operator/cc;
.super Ldef/kv;
.source "ObjMapIndexed.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/kv<",
        "TR;>;"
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

.field private final atS:Ldef/iw;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/iw<",
            "-TT;+TR;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/ks;Ldef/iw;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ks<",
            "+TT;>;",
            "Ldef/iw<",
            "-TT;+TR;>;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ldef/kv;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/cc;->atL:Ldef/ks;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/cc;->atS:Ldef/iw;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/cc;->atL:Ldef/ks;

    invoke-virtual {v0}, Ldef/ks;->hasNext()Z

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
    iget-object v0, p0, Lcom/annimon/stream/operator/cc;->atS:Ldef/iw;

    iget-object v1, p0, Lcom/annimon/stream/operator/cc;->atL:Ldef/ks;

    invoke-virtual {v1}, Ldef/ks;->getIndex()I

    move-result v1

    iget-object v2, p0, Lcom/annimon/stream/operator/cc;->atL:Ldef/ks;

    invoke-virtual {v2}, Ldef/ks;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ldef/iw;->c(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
