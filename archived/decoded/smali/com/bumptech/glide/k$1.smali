.class Lcom/bumptech/glide/k$1;
.super Ljava/lang/Object;
.source "RequestBuilder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bumptech/glide/k;->am(II)Lcom/bumptech/glide/request/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic avA:Lcom/bumptech/glide/k;

.field final synthetic avz:Lcom/bumptech/glide/request/e;


# direct methods
.method constructor <init>(Lcom/bumptech/glide/k;Lcom/bumptech/glide/request/e;)V
    .locals 0

    .line 743
    iput-object p1, p0, Lcom/bumptech/glide/k$1;->avA:Lcom/bumptech/glide/k;

    iput-object p2, p0, Lcom/bumptech/glide/k$1;->avz:Lcom/bumptech/glide/request/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 746
    iget-object v0, p0, Lcom/bumptech/glide/k$1;->avz:Lcom/bumptech/glide/request/e;

    invoke-virtual {v0}, Lcom/bumptech/glide/request/e;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 747
    iget-object v0, p0, Lcom/bumptech/glide/k$1;->avA:Lcom/bumptech/glide/k;

    iget-object v1, p0, Lcom/bumptech/glide/k$1;->avz:Lcom/bumptech/glide/request/e;

    iget-object v2, p0, Lcom/bumptech/glide/k$1;->avz:Lcom/bumptech/glide/request/e;

    invoke-virtual {v0, v1, v2}, Lcom/bumptech/glide/k;->a(Ldef/qw;Lcom/bumptech/glide/request/f;)Ldef/qw;

    :cond_0
    return-void
.end method
