.class public Ldef/pk;
.super Ldef/oz;
.source "GifDrawableResource.java"

# interfaces
.implements Lcom/bumptech/glide/load/engine/p;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/oz<",
        "Ldef/pi;",
        ">;",
        "Lcom/bumptech/glide/load/engine/p;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ldef/pi;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Ldef/oz;-><init>(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method public getSize()I
    .locals 1

    .line 26
    iget-object v0, p0, Ldef/pk;->abq:Landroid/graphics/drawable/Drawable;

    check-cast v0, Ldef/pi;

    invoke-virtual {v0}, Ldef/pi;->getSize()I

    move-result v0

    return v0
.end method

.method public initialize()V
    .locals 1

    .line 37
    iget-object v0, p0, Ldef/pk;->abq:Landroid/graphics/drawable/Drawable;

    check-cast v0, Ldef/pi;

    invoke-virtual {v0}, Ldef/pi;->zx()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->prepareToDraw()V

    return-void
.end method

.method public recycle()V
    .locals 1

    .line 31
    iget-object v0, p0, Ldef/pk;->abq:Landroid/graphics/drawable/Drawable;

    check-cast v0, Ldef/pi;

    invoke-virtual {v0}, Ldef/pi;->stop()V

    .line 32
    iget-object v0, p0, Ldef/pk;->abq:Landroid/graphics/drawable/Drawable;

    check-cast v0, Ldef/pi;

    invoke-virtual {v0}, Ldef/pi;->recycle()V

    return-void
.end method

.method public xV()Ljava/lang/Class;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Ldef/pi;",
            ">;"
        }
    .end annotation

    .line 21
    const-class v0, Ldef/pi;

    return-object v0
.end method
