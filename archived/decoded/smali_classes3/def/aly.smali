.class public Ldef/aly;
.super Ldef/alw;
.source "SurfaceViewMediaRender.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# instance fields
.field private brp:Landroid/view/SurfaceView;


# direct methods
.method public constructor <init>(Landroid/view/SurfaceView;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ldef/alw;-><init>()V

    .line 33
    iput-object p1, p0, Ldef/aly;->brp:Landroid/view/SurfaceView;

    return-void
.end method


# virtual methods
.method public Qk()V
    .locals 1

    .line 38
    iget-object v0, p0, Ldef/aly;->brp:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    .line 39
    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 40
    invoke-interface {v0}, Landroid/view/SurfaceHolder;->isCreating()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Ldef/aly;->brn:Z

    return-void
.end method

.method public Ql()Landroid/view/View;
    .locals 1

    .line 49
    invoke-virtual {p0}, Ldef/aly;->Qo()Landroid/view/SurfaceView;

    move-result-object v0

    return-object v0
.end method

.method public Qm()Z
    .locals 1

    .line 64
    iget-object v0, p0, Ldef/aly;->brp:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 65
    invoke-interface {v0}, Landroid/view/SurfaceHolder;->isCreating()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public Qo()Landroid/view/SurfaceView;
    .locals 1

    .line 44
    iget-object v0, p0, Ldef/aly;->brp:Landroid/view/SurfaceView;

    return-object v0
.end method

.method public a(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 54
    iget-object v0, p0, Ldef/aly;->brp:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    return-void
.end method

.method public b(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 59
    iget-object v0, p0, Ldef/aly;->brp:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 0

    const/4 p1, 0x1

    .line 74
    iput-boolean p1, p0, Ldef/aly;->brn:Z

    .line 75
    iget-object p1, p0, Ldef/aly;->bro:Ldef/alw$a;

    invoke-interface {p1}, Ldef/alw$a;->PW()V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0

    const/4 p1, 0x0

    .line 80
    iput-boolean p1, p0, Ldef/aly;->brn:Z

    .line 81
    iget-object p1, p0, Ldef/aly;->bro:Ldef/alw$a;

    invoke-interface {p1}, Ldef/alw$a;->PX()V

    return-void
.end method
