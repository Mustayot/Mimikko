.class Lcom/bumptech/glide/load/engine/i$b$1;
.super Ljava/lang/Object;
.source "Engine.java"

# interfaces
.implements Ldef/sb$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bumptech/glide/load/engine/i$b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/sb$a<",
        "Lcom/bumptech/glide/load/engine/j<",
        "*>;>;"
    }
.end annotation


# instance fields
.field final synthetic aAb:Lcom/bumptech/glide/load/engine/i$b;


# direct methods
.method constructor <init>(Lcom/bumptech/glide/load/engine/i$b;)V
    .locals 0

    .line 460
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/i$b$1;->aAb:Lcom/bumptech/glide/load/engine/i$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic xL()Ljava/lang/Object;
    .locals 1

    .line 460
    invoke-virtual {p0}, Lcom/bumptech/glide/load/engine/i$b$1;->xM()Lcom/bumptech/glide/load/engine/j;

    move-result-object v0

    return-object v0
.end method

.method public xM()Lcom/bumptech/glide/load/engine/j;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bumptech/glide/load/engine/j<",
            "*>;"
        }
    .end annotation

    .line 463
    new-instance v7, Lcom/bumptech/glide/load/engine/j;

    iget-object v0, p0, Lcom/bumptech/glide/load/engine/i$b$1;->aAb:Lcom/bumptech/glide/load/engine/i$b;

    iget-object v1, v0, Lcom/bumptech/glide/load/engine/i$b;->auA:Ldef/nk;

    iget-object v0, p0, Lcom/bumptech/glide/load/engine/i$b$1;->aAb:Lcom/bumptech/glide/load/engine/i$b;

    iget-object v2, v0, Lcom/bumptech/glide/load/engine/i$b;->auz:Ldef/nk;

    iget-object v0, p0, Lcom/bumptech/glide/load/engine/i$b$1;->aAb:Lcom/bumptech/glide/load/engine/i$b;

    iget-object v3, v0, Lcom/bumptech/glide/load/engine/i$b;->azZ:Ldef/nk;

    iget-object v0, p0, Lcom/bumptech/glide/load/engine/i$b$1;->aAb:Lcom/bumptech/glide/load/engine/i$b;

    iget-object v4, v0, Lcom/bumptech/glide/load/engine/i$b;->auG:Ldef/nk;

    iget-object v0, p0, Lcom/bumptech/glide/load/engine/i$b$1;->aAb:Lcom/bumptech/glide/load/engine/i$b;

    iget-object v5, v0, Lcom/bumptech/glide/load/engine/i$b;->aAa:Lcom/bumptech/glide/load/engine/k;

    iget-object v0, p0, Lcom/bumptech/glide/load/engine/i$b$1;->aAb:Lcom/bumptech/glide/load/engine/i$b;

    iget-object v6, v0, Lcom/bumptech/glide/load/engine/i$b;->azc:Landroid/support/v4/util/Pools$Pool;

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/bumptech/glide/load/engine/j;-><init>(Ldef/nk;Ldef/nk;Ldef/nk;Ldef/nk;Lcom/bumptech/glide/load/engine/k;Landroid/support/v4/util/Pools$Pool;)V

    return-object v7
.end method
