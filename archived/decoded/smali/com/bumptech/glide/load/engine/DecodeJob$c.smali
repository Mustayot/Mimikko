.class Lcom/bumptech/glide/load/engine/DecodeJob$c;
.super Ljava/lang/Object;
.source "DecodeJob.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bumptech/glide/load/engine/DecodeJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Z:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private azx:Lcom/bumptech/glide/load/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/load/i<",
            "TZ;>;"
        }
    .end annotation
.end field

.field private azy:Lcom/bumptech/glide/load/engine/s;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/load/engine/s<",
            "TZ;>;"
        }
    .end annotation
.end field

.field private key:Lcom/bumptech/glide/load/d;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 649
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method a(Lcom/bumptech/glide/load/d;Lcom/bumptech/glide/load/i;Lcom/bumptech/glide/load/engine/s;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<X:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/bumptech/glide/load/d;",
            "Lcom/bumptech/glide/load/i<",
            "TX;>;",
            "Lcom/bumptech/glide/load/engine/s<",
            "TX;>;)V"
        }
    .end annotation

    .line 654
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/DecodeJob$c;->key:Lcom/bumptech/glide/load/d;

    .line 655
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/DecodeJob$c;->azx:Lcom/bumptech/glide/load/i;

    .line 656
    iput-object p3, p0, Lcom/bumptech/glide/load/engine/DecodeJob$c;->azy:Lcom/bumptech/glide/load/engine/s;

    return-void
.end method

.method a(Lcom/bumptech/glide/load/engine/DecodeJob$d;Lcom/bumptech/glide/load/g;)V
    .locals 4

    const-string v0, "DecodeJob.encode"

    .line 660
    invoke-static {v0}, Ldef/sc;->beginSection(Ljava/lang/String;)V

    .line 662
    :try_start_0
    invoke-interface {p1}, Lcom/bumptech/glide/load/engine/DecodeJob$d;->xj()Ldef/mx;

    move-result-object p1

    iget-object v0, p0, Lcom/bumptech/glide/load/engine/DecodeJob$c;->key:Lcom/bumptech/glide/load/d;

    new-instance v1, Lcom/bumptech/glide/load/engine/d;

    iget-object v2, p0, Lcom/bumptech/glide/load/engine/DecodeJob$c;->azx:Lcom/bumptech/glide/load/i;

    iget-object v3, p0, Lcom/bumptech/glide/load/engine/DecodeJob$c;->azy:Lcom/bumptech/glide/load/engine/s;

    invoke-direct {v1, v2, v3, p2}, Lcom/bumptech/glide/load/engine/d;-><init>(Lcom/bumptech/glide/load/a;Ljava/lang/Object;Lcom/bumptech/glide/load/g;)V

    invoke-interface {p1, v0, v1}, Ldef/mx;->a(Lcom/bumptech/glide/load/d;Ldef/mx$b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 665
    iget-object p1, p0, Lcom/bumptech/glide/load/engine/DecodeJob$c;->azy:Lcom/bumptech/glide/load/engine/s;

    invoke-virtual {p1}, Lcom/bumptech/glide/load/engine/s;->unlock()V

    .line 666
    invoke-static {}, Ldef/sc;->endSection()V

    return-void

    :catchall_0
    move-exception p1

    .line 665
    iget-object p2, p0, Lcom/bumptech/glide/load/engine/DecodeJob$c;->azy:Lcom/bumptech/glide/load/engine/s;

    invoke-virtual {p2}, Lcom/bumptech/glide/load/engine/s;->unlock()V

    .line 666
    invoke-static {}, Ldef/sc;->endSection()V

    throw p1
.end method

.method clear()V
    .locals 1

    const/4 v0, 0x0

    .line 675
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/DecodeJob$c;->key:Lcom/bumptech/glide/load/d;

    .line 676
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/DecodeJob$c;->azx:Lcom/bumptech/glide/load/i;

    .line 677
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/DecodeJob$c;->azy:Lcom/bumptech/glide/load/engine/s;

    return-void
.end method

.method xF()Z
    .locals 1

    .line 671
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/DecodeJob$c;->azy:Lcom/bumptech/glide/load/engine/s;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
