.class public Lcom/annimon/stream/operator/bz;
.super Ldef/kv;
.source "ObjIterate.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/kv<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final atQ:Ldef/km;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/km<",
            "TT;>;"
        }
    .end annotation
.end field

.field private atR:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ldef/km;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ldef/km<",
            "TT;>;)V"
        }
    .end annotation

    .line 11
    invoke-direct {p0}, Ldef/kv;-><init>()V

    .line 12
    iput-object p2, p0, Lcom/annimon/stream/operator/bz;->atQ:Ldef/km;

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/bz;->atR:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public vx()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/bz;->atR:Ljava/lang/Object;

    .line 24
    iget-object v1, p0, Lcom/annimon/stream/operator/bz;->atQ:Ldef/km;

    iget-object v2, p0, Lcom/annimon/stream/operator/bz;->atR:Ljava/lang/Object;

    invoke-interface {v1, v2}, Ldef/km;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/annimon/stream/operator/bz;->atR:Ljava/lang/Object;

    return-object v0
.end method
