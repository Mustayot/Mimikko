.class Lcom/bumptech/glide/l$2;
.super Ljava/lang/Object;
.source "RequestManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bumptech/glide/l;->d(Ldef/qw;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic avK:Lcom/bumptech/glide/l;

.field final synthetic avL:Ldef/qw;


# direct methods
.method constructor <init>(Lcom/bumptech/glide/l;Ldef/qw;)V
    .locals 0

    .line 561
    iput-object p1, p0, Lcom/bumptech/glide/l$2;->avK:Lcom/bumptech/glide/l;

    iput-object p2, p0, Lcom/bumptech/glide/l$2;->avL:Ldef/qw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 564
    iget-object v0, p0, Lcom/bumptech/glide/l$2;->avK:Lcom/bumptech/glide/l;

    iget-object v1, p0, Lcom/bumptech/glide/l$2;->avL:Ldef/qw;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/l;->d(Ldef/qw;)V

    return-void
.end method
