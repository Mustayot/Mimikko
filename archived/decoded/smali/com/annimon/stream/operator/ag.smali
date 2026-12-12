.class public Lcom/annimon/stream/operator/ag;
.super Ldef/kv;
.source "IntMapToObj.java"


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
.field private final aqt:Ldef/kx$b;

.field private final asY:Ldef/ja;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ja<",
            "+TR;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/kx$b;Ldef/ja;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kx$b;",
            "Ldef/ja<",
            "+TR;>;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ldef/kv;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/ag;->aqt:Ldef/kx$b;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/ag;->asY:Ldef/ja;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/ag;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    return v0
.end method

.method public vx()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TR;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lcom/annimon/stream/operator/ag;->asY:Ldef/ja;

    iget-object v1, p0, Lcom/annimon/stream/operator/ag;->aqt:Ldef/kx$b;

    invoke-virtual {v1}, Ldef/kx$b;->nextInt()I

    move-result v1

    invoke-interface {v0, v1}, Ldef/ja;->apply(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
