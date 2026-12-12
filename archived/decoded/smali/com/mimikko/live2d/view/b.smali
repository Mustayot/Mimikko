.class public Lcom/mimikko/live2d/view/b;
.super Ljava/lang/Object;
.source "Live2dRenderer.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# static fields
.field private static final TAG:Ljava/lang/String; = "Live2dRenderer"

.field private static final bQA:J = 0x10L


# instance fields
.field private bMS:F

.field private bMT:F

.field private bQB:Lcom/mimikko/live2d/view/a;

.field private bQC:Z

.field private volatile bQD:[F

.field private bQE:J


# direct methods
.method public constructor <init>(Lcom/mimikko/live2d/view/a;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput v0, p0, Lcom/mimikko/live2d/view/b;->bMS:F

    .line 31
    iput v0, p0, Lcom/mimikko/live2d/view/b;->bMT:F

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lcom/mimikko/live2d/view/b;->bQC:Z

    .line 40
    iput-object p1, p0, Lcom/mimikko/live2d/view/b;->bQB:Lcom/mimikko/live2d/view/a;

    return-void
.end method


# virtual methods
.method public cJ(Z)V
    .locals 0

    .line 158
    iput-boolean p1, p0, Lcom/mimikko/live2d/view/b;->bQC:Z

    return-void
.end method

.method public i(FFF)V
    .locals 0

    .line 153
    iput p1, p0, Lcom/mimikko/live2d/view/b;->bMS:F

    .line 154
    iput p2, p0, Lcom/mimikko/live2d/view/b;->bMT:F

    return-void
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 5

    .line 85
    iget-boolean v0, p0, Lcom/mimikko/live2d/view/b;->bQC:Z

    if-nez v0, :cond_0

    return-void

    .line 89
    :cond_0
    iget-wide v0, p0, Lcom/mimikko/live2d/view/b;->bQE:J

    const-wide/16 v2, 0x10

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    .line 91
    :try_start_0
    iget-wide v0, p0, Lcom/mimikko/live2d/view/b;->bQE:J

    const/4 v4, 0x0

    sub-long/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 93
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 97
    :cond_1
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/16 v2, 0x4000

    .line 99
    invoke-interface {p1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glClear(I)V

    .line 102
    iget-object v2, p0, Lcom/mimikko/live2d/view/b;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {v2, p1}, Lcom/mimikko/live2d/view/a;->f(Ljavax/microedition/khronos/opengles/GL10;)V

    const/16 v2, 0x1700

    .line 106
    invoke-interface {p1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glMatrixMode(I)V

    .line 107
    invoke-interface {p1}, Ljavax/microedition/khronos/opengles/GL10;->glLoadIdentity()V

    const/16 v2, 0xb71

    .line 110
    invoke-interface {p1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glDisable(I)V

    const/16 v2, 0xb44

    .line 111
    invoke-interface {p1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glDisable(I)V

    const/16 v2, 0xbe2

    .line 112
    invoke-interface {p1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    const/4 v2, 0x1

    const/16 v3, 0x303

    .line 113
    invoke-interface {p1, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    const/16 v2, 0xde1

    .line 115
    invoke-interface {p1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    const v3, 0x8078

    .line 116
    invoke-interface {p1, v3}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    const v3, 0x8074

    .line 117
    invoke-interface {p1, v3}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    const/16 v3, 0x2802

    const v4, 0x812f

    .line 120
    invoke-interface {p1, v2, v3, v4}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterx(III)V

    const/16 v3, 0x2803

    .line 121
    invoke-interface {p1, v2, v3, v4}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterx(III)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 123
    invoke-interface {p1, v2, v2, v2, v2}, Ljavax/microedition/khronos/opengles/GL10;->glColor4f(FFFF)V

    .line 126
    iget-object v2, p0, Lcom/mimikko/live2d/view/b;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {v2}, Lcom/mimikko/live2d/view/a;->Zj()Z

    move-result v2

    if-eqz v2, :cond_2

    return-void

    .line 132
    :cond_2
    invoke-interface {p1}, Ljavax/microedition/khronos/opengles/GL10;->glPushMatrix()V

    .line 135
    iget-object v2, p0, Lcom/mimikko/live2d/view/b;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {v2}, Lcom/mimikko/live2d/view/a;->getViewMatrix()Lcom/mimikko/live2d/framework/n;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 137
    invoke-virtual {v2}, Lcom/mimikko/live2d/framework/n;->getArray()[F

    move-result-object v2

    iput-object v2, p0, Lcom/mimikko/live2d/view/b;->bQD:[F

    .line 138
    iget-object v2, p0, Lcom/mimikko/live2d/view/b;->bQD:[F

    const/4 v3, 0x0

    invoke-interface {p1, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glMultMatrixf([FI)V

    .line 141
    :cond_3
    iget-object v2, p0, Lcom/mimikko/live2d/view/b;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {v2}, Lcom/mimikko/live2d/view/a;->Zm()Ldef/aud;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 142
    invoke-virtual {v2}, Ldef/aud;->isInitialized()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Ldef/aud;->XZ()Z

    move-result v3

    if-nez v3, :cond_4

    .line 143
    invoke-virtual {v2}, Ldef/aud;->update()V

    .line 144
    invoke-virtual {v2, p1}, Ldef/aud;->c(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 147
    :cond_4
    invoke-interface {p1}, Ljavax/microedition/khronos/opengles/GL10;->glPopMatrix()V

    .line 149
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    iput-wide v2, p0, Lcom/mimikko/live2d/view/b;->bQE:J

    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 7

    const-string v0, "Live2dRenderer"

    .line 56
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSurfaceChanged width="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", height="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    iget-object v0, p0, Lcom/mimikko/live2d/view/b;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mimikko/live2d/view/a;->onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V

    const/4 v0, 0x0

    .line 60
    invoke-interface {p1, v0, v0, p2, p3}, Ljavax/microedition/khronos/opengles/GL10;->glViewport(IIII)V

    const/16 p2, 0x1701

    .line 62
    invoke-interface {p1, p2}, Ljavax/microedition/khronos/opengles/GL10;->glMatrixMode(I)V

    .line 63
    invoke-interface {p1}, Ljavax/microedition/khronos/opengles/GL10;->glLoadIdentity()V

    .line 66
    iget-object p2, p0, Lcom/mimikko/live2d/view/b;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {p2}, Lcom/mimikko/live2d/view/a;->getViewMatrix()Lcom/mimikko/live2d/framework/n;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 69
    invoke-virtual {p2}, Lcom/mimikko/live2d/framework/n;->Yk()F

    move-result v1

    invoke-virtual {p2}, Lcom/mimikko/live2d/framework/n;->Yl()F

    move-result v2

    invoke-virtual {p2}, Lcom/mimikko/live2d/framework/n;->Ym()F

    move-result v3

    invoke-virtual {p2}, Lcom/mimikko/live2d/framework/n;->Yn()F

    move-result v4

    const/high16 v5, 0x3f000000    # 0.5f

    const/high16 v6, -0x41000000    # -0.5f

    move-object v0, p1

    invoke-interface/range {v0 .. v6}, Ljavax/microedition/khronos/opengles/GL10;->glOrthof(FFFFFF)V

    :cond_0
    const/16 p2, 0x1700

    .line 73
    invoke-interface {p1, p2}, Ljavax/microedition/khronos/opengles/GL10;->glMatrixMode(I)V

    .line 74
    invoke-interface {p1}, Ljavax/microedition/khronos/opengles/GL10;->glLoadIdentity()V

    const/4 p2, 0x0

    .line 76
    invoke-interface {p1, p2, p2, p2, p2}, Ljavax/microedition/khronos/opengles/GL10;->glClearColor(FFFF)V

    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 0

    const-string p1, "Live2dRenderer"

    const-string p2, "onSurfaceCreated"

    .line 48
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
