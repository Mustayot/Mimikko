.class Lcom/bumptech/glide/l$1;
.super Ljava/lang/Object;
.source "RequestManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bumptech/glide/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic avK:Lcom/bumptech/glide/l;


# direct methods
.method constructor <init>(Lcom/bumptech/glide/l;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/bumptech/glide/l$1;->avK:Lcom/bumptech/glide/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 67
    iget-object v0, p0, Lcom/bumptech/glide/l$1;->avK:Lcom/bumptech/glide/l;

    iget-object v0, v0, Lcom/bumptech/glide/l;->avE:Lcom/bumptech/glide/manager/h;

    iget-object v1, p0, Lcom/bumptech/glide/l$1;->avK:Lcom/bumptech/glide/l;

    invoke-interface {v0, v1}, Lcom/bumptech/glide/manager/h;->a(Lcom/bumptech/glide/manager/i;)V

    return-void
.end method
