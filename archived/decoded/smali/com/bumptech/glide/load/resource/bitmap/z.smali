.class public Lcom/bumptech/glide/load/resource/bitmap/z;
.super Lcom/bumptech/glide/load/resource/bitmap/aa;
.source "VideoBitmapDecoder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bumptech/glide/load/resource/bitmap/aa<",
        "Landroid/os/ParcelFileDescriptor;",
        ">;"
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 23
    invoke-static {p1}, Lcom/bumptech/glide/d;->aZ(Landroid/content/Context;)Lcom/bumptech/glide/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bumptech/glide/d;->vH()Ldef/ml;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bumptech/glide/load/resource/bitmap/z;-><init>(Ldef/ml;)V

    return-void
.end method

.method public constructor <init>(Ldef/ml;)V
    .locals 1

    .line 29
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/aa$d;

    invoke-direct {v0}, Lcom/bumptech/glide/load/resource/bitmap/aa$d;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/bumptech/glide/load/resource/bitmap/aa;-><init>(Ldef/ml;Lcom/bumptech/glide/load/resource/bitmap/aa$c;)V

    return-void
.end method
