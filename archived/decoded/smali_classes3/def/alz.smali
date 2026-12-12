.class public Ldef/alz;
.super Ldef/alw;
.source "TextureViewMediaRender.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation build Landroid/support/annotation/RequiresApi;
    api = 0xe
.end annotation


# instance fields
.field private brq:Landroid/view/TextureView;


# direct methods
.method public constructor <init>(Landroid/view/TextureView;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ldef/alw;-><init>()V

    .line 37
    iput-object p1, p0, Ldef/alz;->brq:Landroid/view/TextureView;

    return-void
.end method


# virtual methods
.method public Qk()V
    .locals 1

    .line 42
    iget-object v0, p0, Ldef/alz;->brq:Landroid/view/TextureView;

    invoke-virtual {v0, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 43
    iget-object v0, p0, Ldef/alz;->brq:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 44
    iget-object v0, p0, Ldef/alz;->bro:Ldef/alw$a;

    invoke-interface {v0}, Ldef/alw$a;->PW()V

    :cond_0
    return-void
.end method

.method public Ql()Landroid/view/View;
    .locals 1

    .line 54
    invoke-virtual {p0}, Ldef/alz;->Qp()Landroid/view/TextureView;

    move-result-object v0

    return-object v0
.end method

.method public Qm()Z
    .locals 1

    .line 69
    iget-object v0, p0, Ldef/alz;->brq:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public Qp()Landroid/view/TextureView;
    .locals 1

    .line 49
    iget-object v0, p0, Ldef/alz;->brq:Landroid/view/TextureView;

    return-object v0
.end method

.method public a(Landroid/media/MediaPlayer;)V
    .locals 2

    .line 59
    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Ldef/alz;->brq:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    return-void
.end method

.method public b(Landroid/media/MediaPlayer;)V
    .locals 2

    .line 64
    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Ldef/alz;->brq:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    const/4 p1, 0x1

    .line 74
    iput-boolean p1, p0, Ldef/alz;->brn:Z

    .line 75
    iget-object p1, p0, Ldef/alz;->bro:Ldef/alw$a;

    invoke-interface {p1}, Ldef/alw$a;->PW()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    const/4 p1, 0x0

    .line 84
    iput-boolean p1, p0, Ldef/alz;->brn:Z

    .line 85
    iget-object p1, p0, Ldef/alz;->bro:Ldef/alw$a;

    invoke-interface {p1}, Ldef/alw$a;->PX()V

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method
