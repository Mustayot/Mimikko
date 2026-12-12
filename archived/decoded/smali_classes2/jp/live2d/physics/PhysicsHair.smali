.class public Ljp/live2d/physics/PhysicsHair;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/live2d/physics/PhysicsHair$a;,
        Ljp/live2d/physics/PhysicsHair$b;,
        Ljp/live2d/physics/PhysicsHair$c;,
        Ljp/live2d/physics/PhysicsHair$d;,
        Ljp/live2d/physics/PhysicsHair$e;,
        Ljp/live2d/physics/PhysicsHair$Src;,
        Ljp/live2d/physics/PhysicsHair$Target;
    }
.end annotation


# instance fields
.field c:F

.field d:F

.field dLQ:F

.field dMN:Ljp/live2d/physics/PhysicsHair$c;

.field dMO:Ljp/live2d/physics/PhysicsHair$c;

.field dMP:Ljava/util/ArrayList;

.field e:F

.field g:F

.field h:F

.field i:J

.field j:J

.field l:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljp/live2d/physics/PhysicsHair$c;

    invoke-direct {v0}, Ljp/live2d/physics/PhysicsHair$c;-><init>()V

    iput-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    new-instance v0, Ljp/live2d/physics/PhysicsHair$c;

    invoke-direct {v0}, Ljp/live2d/physics/PhysicsHair$c;-><init>()V

    iput-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    const/4 v0, 0x0

    iput v0, p0, Ljp/live2d/physics/PhysicsHair;->c:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair;->d:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair;->e:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair;->dLQ:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair;->g:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair;->h:F

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ljp/live2d/physics/PhysicsHair;->i:J

    iput-wide v0, p0, Ljp/live2d/physics/PhysicsHair;->j:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMP:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/live2d/physics/PhysicsHair;->l:Ljava/util/ArrayList;

    const v0, 0x3e99999a    # 0.3f

    const/high16 v1, 0x3f000000    # 0.5f

    const v2, 0x3dcccccd    # 0.1f

    invoke-virtual {p0, v0, v1, v2}, Ljp/live2d/physics/PhysicsHair;->q(FFF)V

    return-void
.end method

.method public constructor <init>(FFF)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljp/live2d/physics/PhysicsHair$c;

    invoke-direct {v0}, Ljp/live2d/physics/PhysicsHair$c;-><init>()V

    iput-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    new-instance v0, Ljp/live2d/physics/PhysicsHair$c;

    invoke-direct {v0}, Ljp/live2d/physics/PhysicsHair$c;-><init>()V

    iput-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    const/4 v0, 0x0

    iput v0, p0, Ljp/live2d/physics/PhysicsHair;->c:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair;->d:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair;->e:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair;->dLQ:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair;->g:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair;->h:F

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ljp/live2d/physics/PhysicsHair;->i:J

    iput-wide v0, p0, Ljp/live2d/physics/PhysicsHair;->j:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMP:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/live2d/physics/PhysicsHair;->l:Ljava/util/ArrayList;

    invoke-virtual {p0, p1, p2, p3}, Ljp/live2d/physics/PhysicsHair;->q(FFF)V

    return-void
.end method


# virtual methods
.method Wi()F
    .locals 1

    iget v0, p0, Ljp/live2d/physics/PhysicsHair;->dLQ:F

    return v0
.end method

.method a(F)V
    .locals 0

    iput p1, p0, Ljp/live2d/physics/PhysicsHair;->d:F

    return-void
.end method

.method a(Ljp/live2d/ALive2DModel;F)V
    .locals 9

    const/high16 p1, 0x3f800000    # 1.0f

    div-float/2addr p1, p2

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->bEG:F

    sub-float/2addr v1, v2

    mul-float v1, v1, p1

    iput v1, v0, Ljp/live2d/physics/PhysicsHair$c;->d:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->k:F

    sub-float/2addr v1, v2

    mul-float v1, v1, p1

    iput v1, v0, Ljp/live2d/physics/PhysicsHair$c;->e:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->d:F

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->oe:F

    sub-float/2addr v1, v2

    mul-float v1, v1, p1

    iput v1, v0, Ljp/live2d/physics/PhysicsHair$c;->dLQ:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->e:F

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->of:F

    sub-float/2addr v1, v2

    mul-float v1, v1, p1

    iput v1, v0, Ljp/live2d/physics/PhysicsHair$c;->g:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->dLQ:F

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->a:F

    mul-float v1, v1, v2

    iput v1, v0, Ljp/live2d/physics/PhysicsHair$c;->h:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->g:F

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->a:F

    mul-float v1, v1, v2

    iput v1, v0, Ljp/live2d/physics/PhysicsHair$c;->od:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    invoke-virtual {v0}, Ljp/live2d/physics/PhysicsHair$c;->a()V

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v0, v0, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->c:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iget-object v3, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v3, v3, Ljp/live2d/physics/PhysicsHair$c;->b:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    double-to-float v0, v0

    neg-float v0, v0

    float-to-double v1, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->a:F

    const v4, 0x411ccccd    # 9.8f

    mul-float v2, v2, v4

    iget v4, p0, Ljp/live2d/physics/PhysicsHair;->d:F

    sget v5, Ldef/bvk;->b:F

    mul-float v4, v4, v5

    float-to-double v5, v2

    sub-float/2addr v0, v4

    float-to-double v7, v0

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v7

    double-to-float v0, v5

    mul-float v2, v0, v1

    mul-float v0, v0, v3

    iget-object v4, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v4, v4, Ljp/live2d/physics/PhysicsHair$c;->h:F

    neg-float v4, v4

    mul-float v4, v4, v1

    mul-float v4, v4, v1

    iget-object v5, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v5, v5, Ljp/live2d/physics/PhysicsHair$c;->od:F

    neg-float v5, v5

    mul-float v5, v5, v1

    mul-float v5, v5, v3

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->d:F

    neg-float v1, v1

    iget v3, p0, Ljp/live2d/physics/PhysicsHair;->e:F

    mul-float v1, v1, v3

    iget-object v3, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v3, v3, Ljp/live2d/physics/PhysicsHair$c;->e:F

    neg-float v3, v3

    iget v6, p0, Ljp/live2d/physics/PhysicsHair;->e:F

    mul-float v3, v3, v6

    iget-object v6, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    add-float/2addr v2, v4

    add-float/2addr v2, v1

    iput v2, v6, Ljp/live2d/physics/PhysicsHair$c;->h:F

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    add-float/2addr v0, v5

    add-float/2addr v0, v3

    iput v0, v1, Ljp/live2d/physics/PhysicsHair$c;->od:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->h:F

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->a:F

    div-float/2addr v1, v2

    iput v1, v0, Ljp/live2d/physics/PhysicsHair$c;->dLQ:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->od:F

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->a:F

    div-float/2addr v1, v2

    iput v1, v0, Ljp/live2d/physics/PhysicsHair$c;->g:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v0, Ljp/live2d/physics/PhysicsHair$c;->d:F

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->dLQ:F

    mul-float v2, v2, p2

    add-float/2addr v1, v2

    iput v1, v0, Ljp/live2d/physics/PhysicsHair$c;->d:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v0, Ljp/live2d/physics/PhysicsHair$c;->e:F

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->g:F

    mul-float v2, v2, p2

    add-float/2addr v1, v2

    iput v1, v0, Ljp/live2d/physics/PhysicsHair$c;->e:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v0, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->d:F

    mul-float v2, v2, p2

    add-float/2addr v1, v2

    iput v1, v0, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v0, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->e:F

    mul-float v2, v2, p2

    add-float/2addr v1, v2

    iput v1, v0, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iget-object p2, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget p2, p2, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v0, v0, Ljp/live2d/physics/PhysicsHair$c;->b:F

    sub-float/2addr p2, v0

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v0, v0, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->b:F

    sub-float/2addr v0, v1

    mul-float p2, p2, v0

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v0, v0, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->c:F

    sub-float/2addr v0, v1

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->c:F

    sub-float/2addr v1, v2

    mul-float v0, v0, v1

    add-float/2addr p2, v0

    float-to-double v0, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p2, v0

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iget v2, p0, Ljp/live2d/physics/PhysicsHair;->c:F

    iget-object v3, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v3, v3, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iget-object v4, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v4, v4, Ljp/live2d/physics/PhysicsHair$c;->b:F

    sub-float/2addr v3, v4

    mul-float v2, v2, v3

    div-float/2addr v2, p2

    add-float/2addr v1, v2

    iput v1, v0, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iget v2, p0, Ljp/live2d/physics/PhysicsHair;->c:F

    iget-object v3, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v3, v3, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iget-object v4, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v4, v4, Ljp/live2d/physics/PhysicsHair$c;->c:F

    sub-float/2addr v3, v4

    mul-float v2, v2, v3

    div-float/2addr v2, p2

    add-float/2addr v1, v2

    iput v1, v0, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iget-object p2, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v0, v0, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->bEG:F

    sub-float/2addr v0, v1

    mul-float v0, v0, p1

    iput v0, p2, Ljp/live2d/physics/PhysicsHair$c;->d:F

    iget-object p2, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v0, v0, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->k:F

    sub-float/2addr v0, v1

    mul-float v0, v0, p1

    iput v0, p2, Ljp/live2d/physics/PhysicsHair$c;->e:F

    iget-object p1, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    invoke-virtual {p1}, Ljp/live2d/physics/PhysicsHair$c;->a()V

    return-void
.end method

.method public a(Ljp/live2d/ALive2DModel;J)V
    .locals 5

    iget-wide v0, p0, Ljp/live2d/physics/PhysicsHair;->i:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iput-wide p2, p0, Ljp/live2d/physics/PhysicsHair;->j:J

    iput-wide p2, p0, Ljp/live2d/physics/PhysicsHair;->i:J

    iget-object p1, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget p1, p1, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iget-object p2, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget p2, p2, Ljp/live2d/physics/PhysicsHair$c;->b:F

    sub-float/2addr p1, p2

    iget-object p2, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget p2, p2, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iget-object p3, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget p3, p3, Ljp/live2d/physics/PhysicsHair$c;->b:F

    sub-float/2addr p2, p3

    mul-float p1, p1, p2

    iget-object p2, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget p2, p2, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iget-object p3, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget p3, p3, Ljp/live2d/physics/PhysicsHair$c;->c:F

    sub-float/2addr p2, p3

    iget-object p3, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget p3, p3, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v0, v0, Ljp/live2d/physics/PhysicsHair$c;->c:F

    sub-float/2addr p3, v0

    mul-float p2, p2, p3

    add-float/2addr p1, p2

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    double-to-float p1, p1

    iput p1, p0, Ljp/live2d/physics/PhysicsHair;->c:F

    return-void

    :cond_0
    iget-wide v0, p0, Ljp/live2d/physics/PhysicsHair;->j:J

    sub-long v0, p2, v0

    long-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMP:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-gez v1, :cond_1

    invoke-virtual {p0, p1, v0}, Ljp/live2d/physics/PhysicsHair;->a(Ljp/live2d/ALive2DModel;F)V

    invoke-virtual {p0}, Ljp/live2d/physics/PhysicsHair;->aLy()F

    move-result v1

    iput v1, p0, Ljp/live2d/physics/PhysicsHair;->dLQ:F

    iget v1, p0, Ljp/live2d/physics/PhysicsHair;->dLQ:F

    iget v2, p0, Ljp/live2d/physics/PhysicsHair;->g:F

    sub-float/2addr v1, v2

    div-float/2addr v1, v0

    iput v1, p0, Ljp/live2d/physics/PhysicsHair;->h:F

    iget v0, p0, Ljp/live2d/physics/PhysicsHair;->dLQ:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair;->g:F

    goto :goto_1

    :cond_1
    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMP:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljp/live2d/physics/PhysicsHair$a;

    invoke-virtual {v2, p1, p0}, Ljp/live2d/physics/PhysicsHair$a;->a(Ljp/live2d/ALive2DModel;Ljp/live2d/physics/PhysicsHair;)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_2
    :goto_1
    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_2
    if-gez v0, :cond_3

    iput-wide p2, p0, Ljp/live2d/physics/PhysicsHair;->j:J

    return-void

    :cond_3
    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->l:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/live2d/physics/PhysicsHair$b;

    invoke-virtual {v1, p1, p0}, Ljp/live2d/physics/PhysicsHair$b;->a(Ljp/live2d/ALive2DModel;Ljp/live2d/physics/PhysicsHair;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_2
.end method

.method public a(Ljp/live2d/physics/PhysicsHair$Src;Ljava/lang/String;FF)V
    .locals 1

    new-instance v0, Ljp/live2d/physics/PhysicsHair$d;

    invoke-direct {v0, p1, p2, p3, p4}, Ljp/live2d/physics/PhysicsHair$d;-><init>(Ljp/live2d/physics/PhysicsHair$Src;Ljava/lang/String;FF)V

    iget-object p1, p0, Ljp/live2d/physics/PhysicsHair;->dMP:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Ljp/live2d/physics/PhysicsHair$Target;Ljava/lang/String;FF)V
    .locals 1

    new-instance v0, Ljp/live2d/physics/PhysicsHair$e;

    invoke-direct {v0, p1, p2, p3, p4}, Ljp/live2d/physics/PhysicsHair$e;-><init>(Ljp/live2d/physics/PhysicsHair$Target;Ljava/lang/String;FF)V

    iget-object p1, p0, Ljp/live2d/physics/PhysicsHair;->l:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method aLy()F
    .locals 4

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v0, v0, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v1, v1, Ljp/live2d/physics/PhysicsHair$c;->b:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iget v2, v2, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iget-object v3, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iget v3, v3, Ljp/live2d/physics/PhysicsHair$c;->c:F

    sub-float/2addr v2, v3

    neg-float v2, v2

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    const-wide v2, -0x3f99800000000000L    # -180.0

    mul-double v0, v0, v2

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v0, v2

    double-to-float v0, v0

    return v0
.end method

.method aMc()Ljp/live2d/physics/PhysicsHair$c;
    .locals 1

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    return-object v0
.end method

.method aMd()Ljp/live2d/physics/PhysicsHair$c;
    .locals 1

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    return-object v0
.end method

.method aMe()F
    .locals 1

    iget v0, p0, Ljp/live2d/physics/PhysicsHair;->d:F

    return v0
.end method

.method e()F
    .locals 1

    iget v0, p0, Ljp/live2d/physics/PhysicsHair;->h:F

    return v0
.end method

.method public q(FFF)V
    .locals 0

    iput p1, p0, Ljp/live2d/physics/PhysicsHair;->c:F

    iput p2, p0, Ljp/live2d/physics/PhysicsHair;->e:F

    iget-object p2, p0, Ljp/live2d/physics/PhysicsHair;->dMN:Ljp/live2d/physics/PhysicsHair$c;

    iput p3, p2, Ljp/live2d/physics/PhysicsHair$c;->a:F

    iget-object p2, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iput p3, p2, Ljp/live2d/physics/PhysicsHair$c;->a:F

    iget-object p2, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    iput p1, p2, Ljp/live2d/physics/PhysicsHair$c;->c:F

    invoke-virtual {p0}, Ljp/live2d/physics/PhysicsHair;->setup()V

    return-void
.end method

.method public setup()V
    .locals 1

    invoke-virtual {p0}, Ljp/live2d/physics/PhysicsHair;->aLy()F

    move-result v0

    iput v0, p0, Ljp/live2d/physics/PhysicsHair;->g:F

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair;->dMO:Ljp/live2d/physics/PhysicsHair$c;

    invoke-virtual {v0}, Ljp/live2d/physics/PhysicsHair$c;->a()V

    return-void
.end method
