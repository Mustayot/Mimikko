.class public Lcom/mimikko/live2d/view/Live2dView;
.super Landroid/opengl/GLSurfaceView;
.source "Live2dView.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "Live2dView"


# instance fields
.field aPt:Landroid/view/GestureDetector;

.field private bQB:Lcom/mimikko/live2d/view/a;

.field private bQF:Lcom/mimikko/live2d/view/b;

.field private bQG:Lcom/mimikko/live2d/framework/f;

.field private bQH:Lcom/mimikko/live2d/framework/n;

.field private bQI:Ldef/auf;

.field private bQJ:Ldef/aul;

.field private bQK:Lcom/mimikko/live2d/framework/m;

.field private bQL:Z

.field private bQM:F

.field private bQN:Ljava/lang/Runnable;

.field private bQO:Ljava/lang/Runnable;

.field private final bQP:Landroid/view/GestureDetector$SimpleOnGestureListener;

.field private handler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    .line 57
    invoke-direct {p0, p1}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;)V

    .line 47
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->handler:Landroid/os/Handler;

    const/high16 p1, 0x40000000    # 2.0f

    .line 53
    iput p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQM:F

    .line 174
    new-instance p1, Lcom/mimikko/live2d/view/Live2dView$1;

    invoke-direct {p1, p0}, Lcom/mimikko/live2d/view/Live2dView$1;-><init>(Lcom/mimikko/live2d/view/Live2dView;)V

    iput-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQN:Ljava/lang/Runnable;

    .line 186
    new-instance p1, Lcom/mimikko/live2d/view/Live2dView$2;

    invoke-direct {p1, p0}, Lcom/mimikko/live2d/view/Live2dView$2;-><init>(Lcom/mimikko/live2d/view/Live2dView;)V

    iput-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQO:Ljava/lang/Runnable;

    .line 417
    new-instance p1, Lcom/mimikko/live2d/view/Live2dView$3;

    invoke-direct {p1, p0}, Lcom/mimikko/live2d/view/Live2dView$3;-><init>(Lcom/mimikko/live2d/view/Live2dView;)V

    iput-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQP:Landroid/view/GestureDetector$SimpleOnGestureListener;

    const/4 p1, 0x1

    .line 58
    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/view/Live2dView;->setFocusable(Z)V

    const/4 p1, 0x0

    .line 59
    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/view/Live2dView;->setZOrderOnTop(Z)V

    const/16 v1, 0x8

    const/16 v2, 0x8

    const/16 v3, 0x8

    const/16 v4, 0x8

    const/16 v5, 0x10

    const/4 v6, 0x0

    move-object v0, p0

    .line 60
    invoke-virtual/range {v0 .. v6}, Lcom/mimikko/live2d/view/Live2dView;->setEGLConfigChooser(IIIIII)V

    .line 61
    invoke-virtual {p0}, Lcom/mimikko/live2d/view/Live2dView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    const/4 v0, -0x3

    invoke-interface {p1, v0}, Landroid/view/SurfaceHolder;->setFormat(I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/live2d/view/Live2dView;F)F
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/mimikko/live2d/view/Live2dView;->aT(F)F

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/mimikko/live2d/view/Live2dView;)Ldef/auf;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQI:Ldef/auf;

    return-object p0
.end method

.method private aT(F)F
    .locals 1

    .line 310
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQG:Lcom/mimikko/live2d/framework/f;

    invoke-virtual {v0, p1}, Lcom/mimikko/live2d/framework/f;->aD(F)F

    move-result p1

    .line 311
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQH:Lcom/mimikko/live2d/framework/n;

    invoke-virtual {v0, p1}, Lcom/mimikko/live2d/framework/n;->aF(F)F

    move-result p1

    return p1
.end method

.method private aU(F)F
    .locals 1

    .line 315
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQG:Lcom/mimikko/live2d/framework/f;

    invoke-virtual {v0, p1}, Lcom/mimikko/live2d/framework/f;->aE(F)F

    move-result p1

    .line 316
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQH:Lcom/mimikko/live2d/framework/n;

    invoke-virtual {v0, p1}, Lcom/mimikko/live2d/framework/n;->aG(F)F

    move-result p1

    return p1
.end method

.method static synthetic b(Lcom/mimikko/live2d/view/Live2dView;F)F
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/mimikko/live2d/view/Live2dView;->aU(F)F

    move-result p0

    return p0
.end method

.method static synthetic b(Lcom/mimikko/live2d/view/Live2dView;)Lcom/mimikko/live2d/view/b;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQF:Lcom/mimikko/live2d/view/b;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/live2d/view/Live2dView;)Ldef/aul;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/live2d/view/Live2dView;)Lcom/mimikko/live2d/view/a;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    return-object p0
.end method


# virtual methods
.method public A(FF)V
    .locals 3

    .line 348
    sget-boolean v0, Ldef/aub;->bOV:Z

    if-eqz v0, :cond_0

    const-string v0, "Live2dView"

    .line 349
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "touchesMovedx:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " y:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    :cond_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {v0, p1, p2}, Ldef/aul;->A(FF)V

    .line 351
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p1}, Ldef/aul;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/live2d/view/Live2dView;->aT(F)F

    move-result p1

    .line 352
    iget-object p2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p2}, Ldef/aul;->getY()F

    move-result p2

    invoke-direct {p0, p2}, Lcom/mimikko/live2d/view/Live2dView;->aU(F)F

    move-result p2

    .line 354
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQK:Lcom/mimikko/live2d/framework/m;

    invoke-virtual {v0, p1, p2}, Lcom/mimikko/live2d/framework/m;->set(FF)V

    .line 360
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p1}, Ldef/aul;->Zc()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p1}, Ldef/aul;->Zd()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 361
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p1}, Ldef/aul;->Zb()F

    move-result p1

    const/high16 p2, 0x42c80000    # 100.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_1

    .line 364
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p1}, Ldef/aul;->YV()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/live2d/view/Live2dView;->aT(F)F

    move-result p1

    .line 365
    iget-object p2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p2}, Ldef/aul;->YW()F

    move-result p2

    invoke-direct {p0, p2}, Lcom/mimikko/live2d/view/Live2dView;->aU(F)F

    move-result p2

    .line 366
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {p0}, Lcom/mimikko/live2d/view/Live2dView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1, p2}, Lcom/mimikko/live2d/view/a;->b(Landroid/content/Context;FF)V

    .line 367
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p1}, Ldef/aul;->Ze()V

    :cond_1
    return-void
.end method

.method public C(FF)V
    .locals 3

    .line 323
    sget-boolean v0, Ldef/aub;->bOV:Z

    if-eqz v0, :cond_0

    const-string v0, "Live2dView"

    .line 324
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "touchesBegan x:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " y:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    :cond_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {v0, p1, p2}, Ldef/aul;->z(FF)V

    .line 327
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p1}, Ldef/aul;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/live2d/view/Live2dView;->aT(F)F

    move-result p1

    .line 328
    iget-object p2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p2}, Ldef/aul;->getY()F

    move-result p2

    invoke-direct {p0, p2}, Lcom/mimikko/live2d/view/Live2dView;->aU(F)F

    move-result p2

    .line 330
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQK:Lcom/mimikko/live2d/framework/m;

    invoke-virtual {v0, p1, p2}, Lcom/mimikko/live2d/framework/m;->set(FF)V

    return-void
.end method

.method public Zw()V
    .locals 2

    .line 403
    sget-boolean v0, Ldef/aub;->bOV:Z

    if-eqz v0, :cond_0

    const-string v0, "Live2dView"

    const-string v1, "touchesEnded"

    .line 404
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    :cond_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {v0}, Lcom/mimikko/live2d/view/a;->Zs()V

    .line 407
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQK:Lcom/mimikko/live2d/framework/m;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/mimikko/live2d/framework/m;->set(FF)V

    return-void
.end method

.method public a(FFFFFZ)V
    .locals 2

    .line 281
    iget-object p3, p0, Lcom/mimikko/live2d/view/Live2dView;->bQH:Lcom/mimikko/live2d/framework/n;

    invoke-virtual {p3}, Lcom/mimikko/live2d/framework/n;->Yi()Z

    move-result p3

    .line 282
    iget-object p4, p0, Lcom/mimikko/live2d/view/Live2dView;->bQH:Lcom/mimikko/live2d/framework/n;

    invoke-virtual {p4}, Lcom/mimikko/live2d/framework/n;->Yj()Z

    move-result p4

    .line 286
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQH:Lcom/mimikko/live2d/framework/n;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, p5}, Lcom/mimikko/live2d/framework/n;->j(FFF)V

    .line 289
    iget-object p5, p0, Lcom/mimikko/live2d/view/Live2dView;->bQH:Lcom/mimikko/live2d/framework/n;

    invoke-virtual {p5, p1, p2}, Lcom/mimikko/live2d/framework/n;->x(FF)V

    if-eqz p6, :cond_1

    if-nez p3, :cond_0

    .line 294
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQH:Lcom/mimikko/live2d/framework/n;

    invoke-virtual {p1}, Lcom/mimikko/live2d/framework/n;->Yi()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 295
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {p1}, Lcom/mimikko/live2d/view/a;->Zn()V

    :cond_0
    if-nez p4, :cond_1

    .line 300
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQH:Lcom/mimikko/live2d/framework/n;

    invoke-virtual {p1}, Lcom/mimikko/live2d/framework/n;->Yj()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 301
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {p1}, Lcom/mimikko/live2d/view/a;->Zo()V

    :cond_1
    return-void
.end method

.method public cA(Landroid/content/Context;)V
    .locals 1

    .line 95
    new-instance v0, Ldef/auf;

    invoke-direct {v0, p1}, Ldef/auf;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQI:Ldef/auf;

    return-void
.end method

.method public getViewMatrix()Lcom/mimikko/live2d/framework/n;
    .locals 1

    .line 411
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQH:Lcom/mimikko/live2d/framework/n;

    return-object v0
.end method

.method public h(FFFF)V
    .locals 7

    .line 373
    sget-boolean v0, Ldef/aub;->bOV:Z

    if-eqz v0, :cond_0

    const-string v0, "Live2dView"

    .line 374
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "touchesMoved x1:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " y1:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " x2:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " y2:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    :cond_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {v0}, Lcom/mimikko/live2d/view/a;->Zr()V

    .line 377
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldef/aul;->h(FFFF)V

    .line 380
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p1}, Ldef/aul;->YT()F

    move-result p1

    iget-object p2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQG:Lcom/mimikko/live2d/framework/f;

    invoke-virtual {p2}, Lcom/mimikko/live2d/framework/f;->getScaleX()F

    move-result p2

    mul-float v1, p1, p2

    .line 381
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p1}, Ldef/aul;->YU()F

    move-result p1

    iget-object p2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQG:Lcom/mimikko/live2d/framework/f;

    invoke-virtual {p2}, Lcom/mimikko/live2d/framework/f;->getScaleY()F

    move-result p2

    mul-float v2, p1, p2

    .line 382
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQG:Lcom/mimikko/live2d/framework/f;

    iget-object p2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p2}, Ldef/aul;->getCenterX()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/mimikko/live2d/framework/f;->aD(F)F

    move-result p1

    iget-object p2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p2}, Ldef/aul;->getScale()F

    move-result p2

    mul-float v3, p1, p2

    .line 383
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQG:Lcom/mimikko/live2d/framework/f;

    iget-object p2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p2}, Ldef/aul;->getCenterY()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/mimikko/live2d/framework/f;->aE(F)F

    move-result p1

    iget-object p2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p2}, Ldef/aul;->getScale()F

    move-result p2

    mul-float v4, p1, p2

    .line 384
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p1}, Ldef/aul;->getScale()F

    move-result v5

    .line 386
    sget-boolean p1, Ldef/aub;->bOV:Z

    if-eqz p1, :cond_1

    const-string p1, "Live2dView"

    .line 387
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "view  dx:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p3, " dy:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p3, " cx:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p3, " cy:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p3, " scale:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/4 v6, 0x1

    move-object v0, p0

    .line 389
    invoke-virtual/range {v0 .. v6}, Lcom/mimikko/live2d/view/Live2dView;->a(FFFFFZ)V

    .line 391
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p1}, Ldef/aul;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/live2d/view/Live2dView;->aT(F)F

    move-result p1

    .line 392
    iget-object p2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p2}, Ldef/aul;->getY()F

    move-result p2

    invoke-direct {p0, p2}, Lcom/mimikko/live2d/view/Live2dView;->aU(F)F

    move-result p2

    .line 394
    iget-object p3, p0, Lcom/mimikko/live2d/view/Live2dView;->bQK:Lcom/mimikko/live2d/framework/m;

    invoke-virtual {p3, p1, p2}, Lcom/mimikko/live2d/framework/m;->set(FF)V

    return-void
.end method

.method public i(FFFF)V
    .locals 3

    .line 334
    sget-boolean v0, Ldef/aub;->bOV:Z

    if-eqz v0, :cond_0

    const-string v0, "Live2dView"

    .line 335
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "touchesBegan x1:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " y1:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " x2:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " y2:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    :cond_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldef/aul;->g(FFFF)V

    .line 338
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p1}, Ldef/aul;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/live2d/view/Live2dView;->aT(F)F

    move-result p1

    .line 339
    iget-object p2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    invoke-virtual {p2}, Ldef/aul;->getY()F

    move-result p2

    invoke-direct {p0, p2}, Lcom/mimikko/live2d/view/Live2dView;->aU(F)F

    move-result p2

    .line 341
    iget-object p3, p0, Lcom/mimikko/live2d/view/Live2dView;->bQK:Lcom/mimikko/live2d/framework/m;

    invoke-virtual {p3, p1, p2}, Lcom/mimikko/live2d/framework/m;->set(FF)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 157
    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onAttachedToWindow()V

    const-string v0, "Live2dView"

    const-string v1, "onAttachedToWindow"

    .line 158
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    iget-boolean v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQL:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 160
    iput-boolean v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQL:Z

    .line 161
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    if-eqz v0, :cond_0

    .line 162
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {v0}, Lcom/mimikko/live2d/view/a;->Zg()V

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    const-string v0, "Live2dView"

    const-string v1, "onDestroy"

    .line 229
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 169
    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onDetachedFromWindow()V

    const/4 v0, 0x1

    .line 170
    iput-boolean v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQL:Z

    const-string v0, "Live2dView"

    const-string v1, "onDetachedFromWindow"

    .line 171
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onPause()V
    .locals 4

    const-string v0, "Live2dView"

    const-string v1, "onPause"

    .line 218
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQN:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 221
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQO:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 222
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQI:Ldef/auf;

    if-eqz v0, :cond_0

    .line 223
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQO:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 4

    const-string v0, "Live2dView"

    const-string v1, "onResume"

    .line 203
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQF:Lcom/mimikko/live2d/view/b;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/live2d/view/b;->cJ(Z)V

    const/4 v0, 0x0

    .line 205
    invoke-virtual {p0, v0}, Lcom/mimikko/live2d/view/Live2dView;->setVisibility(I)V

    .line 206
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQN:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 207
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQO:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 208
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQI:Ldef/auf;

    if-eqz v0, :cond_0

    .line 209
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQN:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    iget-boolean v0, v0, Lcom/mimikko/live2d/view/a;->bQt:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 109
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x6

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v0, v2, :cond_4

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    .line 131
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ne v0, v4, :cond_1

    .line 134
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {p0, v0, v2}, Lcom/mimikko/live2d/view/Live2dView;->A(FF)V

    goto/16 :goto_1

    :cond_1
    if-ne v0, v3, :cond_5

    .line 135
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {v0}, Lcom/mimikko/live2d/view/a;->isLocked()Z

    move-result v0

    if-nez v0, :cond_5

    .line 136
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    invoke-virtual {p0, v0, v2, v3, v4}, Lcom/mimikko/live2d/view/Live2dView;->h(FFFF)V

    goto :goto_1

    .line 127
    :pswitch_1
    invoke-virtual {p0}, Lcom/mimikko/live2d/view/Live2dView;->Zw()V

    goto :goto_1

    .line 114
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ne v0, v4, :cond_2

    .line 117
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/live2d/view/Live2dView;->C(FF)V

    goto :goto_0

    :cond_2
    if-ne v0, v3, :cond_3

    .line 118
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {v0}, Lcom/mimikko/live2d/view/a;->isLocked()Z

    move-result v0

    if-nez v0, :cond_3

    .line 119
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/mimikko/live2d/view/Live2dView;->i(FFFF)V

    :cond_3
    :goto_0
    const/4 v1, 0x1

    goto :goto_1

    :cond_4
    const-string v0, "Live2dView"

    .line 142
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getPointerCount="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", index="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 142
    invoke-static {v0, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ne v0, v3, :cond_5

    .line 145
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {v0}, Lcom/mimikko/live2d/view/a;->Zq()V

    .line 150
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->aPt:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    or-int/2addr p1, v1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public setLive2DManager(Lcom/mimikko/live2d/view/a;)V
    .locals 2

    .line 65
    iput-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    .line 66
    new-instance v0, Lcom/mimikko/live2d/view/b;

    invoke-direct {v0, p1}, Lcom/mimikko/live2d/view/b;-><init>(Lcom/mimikko/live2d/view/a;)V

    iput-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQF:Lcom/mimikko/live2d/view/b;

    .line 68
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQF:Lcom/mimikko/live2d/view/b;

    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/view/Live2dView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 70
    new-instance p1, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Lcom/mimikko/live2d/view/Live2dView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQP:Landroid/view/GestureDetector$SimpleOnGestureListener;

    invoke-direct {p1, v0, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->aPt:Landroid/view/GestureDetector;

    .line 73
    new-instance p1, Lcom/mimikko/live2d/framework/f;

    invoke-direct {p1}, Lcom/mimikko/live2d/framework/f;-><init>()V

    iput-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQG:Lcom/mimikko/live2d/framework/f;

    .line 75
    new-instance p1, Lcom/mimikko/live2d/framework/n;

    invoke-direct {p1}, Lcom/mimikko/live2d/framework/n;-><init>()V

    iput-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQH:Lcom/mimikko/live2d/framework/n;

    .line 78
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQH:Lcom/mimikko/live2d/framework/n;

    const v0, 0x400ccccd    # 2.2f

    invoke-virtual {p1, v0}, Lcom/mimikko/live2d/framework/n;->aR(F)V

    .line 79
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQH:Lcom/mimikko/live2d/framework/n;

    const v0, 0x3f19999a    # 0.6f

    invoke-virtual {p1, v0}, Lcom/mimikko/live2d/framework/n;->setMinScale(F)V

    .line 82
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQH:Lcom/mimikko/live2d/framework/n;

    const/high16 v0, 0x41000000    # 8.0f

    const/high16 v1, -0x3f000000    # -8.0f

    invoke-virtual {p1, v1, v0, v1, v0}, Lcom/mimikko/live2d/framework/n;->f(FFFF)V

    .line 88
    new-instance p1, Ldef/aul;

    invoke-direct {p1}, Ldef/aul;-><init>()V

    iput-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQJ:Ldef/aul;

    .line 90
    new-instance p1, Lcom/mimikko/live2d/framework/m;

    invoke-direct {p1}, Lcom/mimikko/live2d/framework/m;-><init>()V

    iput-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQK:Lcom/mimikko/live2d/framework/m;

    return-void
.end method

.method public setShakeValue(F)V
    .locals 0

    .line 446
    iput p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQM:F

    return-void
.end method

.method public setupView(II)V
    .locals 6

    int-to-float p2, p2

    int-to-float v0, p1

    div-float v1, p2, v0

    neg-float v2, v1

    .line 241
    iget-object v3, p0, Lcom/mimikko/live2d/view/Live2dView;->bQH:Lcom/mimikko/live2d/framework/n;

    const/high16 v4, -0x40800000    # -1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4, v5, v2, v1}, Lcom/mimikko/live2d/framework/n;->e(FFFF)V

    const/high16 v1, -0x40000000    # -2.0f

    .line 243
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 244
    iget-object v2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQG:Lcom/mimikko/live2d/framework/f;

    invoke-virtual {v2}, Lcom/mimikko/live2d/framework/f;->Ye()V

    .line 245
    iget-object v2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQG:Lcom/mimikko/live2d/framework/f;

    neg-int p1, p1

    int-to-float p1, p1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr p1, v3

    div-float/2addr p2, v3

    invoke-virtual {v2, p1, p2}, Lcom/mimikko/live2d/framework/f;->t(FF)V

    .line 246
    iget-object p1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQG:Lcom/mimikko/live2d/framework/f;

    div-float/2addr v1, v0

    invoke-virtual {p1, v1, v1}, Lcom/mimikko/live2d/framework/f;->u(FF)V

    return-void
.end method

.method public update()V
    .locals 4

    .line 250
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQK:Lcom/mimikko/live2d/framework/m;

    invoke-virtual {v0}, Lcom/mimikko/live2d/framework/m;->update()V

    .line 251
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    iget-object v1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQK:Lcom/mimikko/live2d/framework/m;

    invoke-virtual {v1}, Lcom/mimikko/live2d/framework/m;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQK:Lcom/mimikko/live2d/framework/m;

    invoke-virtual {v2}, Lcom/mimikko/live2d/framework/m;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/live2d/view/a;->s(FF)V

    .line 253
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQI:Ldef/auf;

    invoke-virtual {v0}, Ldef/auf;->update()V

    .line 255
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQI:Ldef/auf;

    invoke-virtual {v0}, Ldef/auf;->Yv()F

    move-result v0

    iget v1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQM:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 256
    sget-boolean v0, Ldef/aub;->bOU:Z

    if-eqz v0, :cond_0

    const-string v0, "Live2dView"

    const-string v1, "shake event"

    .line 257
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    :cond_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    invoke-virtual {p0}, Lcom/mimikko/live2d/view/Live2dView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/live2d/view/a;->cz(Landroid/content/Context;)V

    .line 260
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQI:Ldef/auf;

    invoke-virtual {v0}, Ldef/auf;->Yw()V

    .line 263
    :cond_1
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQB:Lcom/mimikko/live2d/view/a;

    iget-object v1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQI:Ldef/auf;

    invoke-virtual {v1}, Ldef/auf;->Yx()F

    move-result v1

    iget-object v2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQI:Ldef/auf;

    invoke-virtual {v2}, Ldef/auf;->Yy()F

    move-result v2

    iget-object v3, p0, Lcom/mimikko/live2d/view/Live2dView;->bQI:Ldef/auf;

    invoke-virtual {v3}, Ldef/auf;->Yz()F

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimikko/live2d/view/a;->i(FFF)V

    .line 264
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView;->bQF:Lcom/mimikko/live2d/view/b;

    iget-object v1, p0, Lcom/mimikko/live2d/view/Live2dView;->bQI:Ldef/auf;

    invoke-virtual {v1}, Ldef/auf;->Yx()F

    move-result v1

    iget-object v2, p0, Lcom/mimikko/live2d/view/Live2dView;->bQI:Ldef/auf;

    invoke-virtual {v2}, Ldef/auf;->Yy()F

    move-result v2

    iget-object v3, p0, Lcom/mimikko/live2d/view/Live2dView;->bQI:Ldef/auf;

    invoke-virtual {v3}, Ldef/auf;->Yz()F

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimikko/live2d/view/b;->i(FFF)V

    return-void
.end method
