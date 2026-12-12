.class public Lcom/mimikko/live2d/framework/m;
.super Ljava/lang/Object;
.source "L2DTargetPoint.java"


# static fields
.field public static final bOn:I = 0x1e


# instance fields
.field private bOo:F

.field private bOp:F

.field private bOq:F

.field private bOr:F

.field private bOs:F

.field private bOt:F

.field private bOu:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput v0, p0, Lcom/mimikko/live2d/framework/m;->bOo:F

    .line 16
    iput v0, p0, Lcom/mimikko/live2d/framework/m;->bOp:F

    .line 18
    iput v0, p0, Lcom/mimikko/live2d/framework/m;->bOq:F

    .line 19
    iput v0, p0, Lcom/mimikko/live2d/framework/m;->bOr:F

    .line 21
    iput v0, p0, Lcom/mimikko/live2d/framework/m;->bOs:F

    .line 22
    iput v0, p0, Lcom/mimikko/live2d/framework/m;->bOt:F

    const-wide/16 v0, 0x0

    .line 24
    iput-wide v0, p0, Lcom/mimikko/live2d/framework/m;->bOu:J

    return-void
.end method


# virtual methods
.method public getX()F
    .locals 1

    .line 37
    iget v0, p0, Lcom/mimikko/live2d/framework/m;->bOq:F

    return v0
.end method

.method public getY()F
    .locals 1

    .line 44
    iget v0, p0, Lcom/mimikko/live2d/framework/m;->bOr:F

    return v0
.end method

.method public set(FF)V
    .locals 0

    .line 29
    iput p1, p0, Lcom/mimikko/live2d/framework/m;->bOo:F

    .line 30
    iput p2, p0, Lcom/mimikko/live2d/framework/m;->bOp:F

    return-void
.end method

.method public update()V
    .locals 7

    .line 57
    iget-wide v0, p0, Lcom/mimikko/live2d/framework/m;->bOu:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 59
    invoke-static {}, Ldef/bvl;->aMp()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/live2d/framework/m;->bOu:J

    return-void

    .line 63
    :cond_0
    invoke-static {}, Ldef/bvl;->aMp()J

    move-result-wide v0

    .line 65
    iget-wide v2, p0, Lcom/mimikko/live2d/framework/m;->bOu:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    const/high16 v3, 0x41f00000    # 30.0f

    mul-float v2, v2, v3

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    .line 66
    iput-wide v0, p0, Lcom/mimikko/live2d/framework/m;->bOu:J

    const v0, 0x3e360b61

    mul-float v2, v2, v0

    const/high16 v1, 0x40900000    # 4.5f

    div-float/2addr v2, v1

    .line 71
    iget v1, p0, Lcom/mimikko/live2d/framework/m;->bOo:F

    iget v3, p0, Lcom/mimikko/live2d/framework/m;->bOq:F

    sub-float/2addr v1, v3

    .line 72
    iget v3, p0, Lcom/mimikko/live2d/framework/m;->bOp:F

    iget v4, p0, Lcom/mimikko/live2d/framework/m;->bOr:F

    sub-float/2addr v3, v4

    const/4 v4, 0x0

    cmpl-float v5, v1, v4

    if-nez v5, :cond_1

    cmpl-float v4, v3, v4

    if-nez v4, :cond_1

    return-void

    :cond_1
    mul-float v4, v1, v1

    mul-float v5, v3, v3

    add-float/2addr v4, v5

    float-to-double v4, v4

    .line 75
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float v1, v1, v0

    div-float/2addr v1, v4

    mul-float v3, v3, v0

    div-float/2addr v3, v4

    .line 80
    iget v0, p0, Lcom/mimikko/live2d/framework/m;->bOs:F

    sub-float/2addr v1, v0

    .line 81
    iget v0, p0, Lcom/mimikko/live2d/framework/m;->bOt:F

    sub-float/2addr v3, v0

    mul-float v0, v1, v1

    mul-float v5, v3, v3

    add-float/2addr v0, v5

    float-to-double v5, v0

    .line 83
    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    double-to-float v0, v5

    neg-float v5, v2

    cmpg-float v5, v0, v5

    if-ltz v5, :cond_2

    cmpl-float v5, v0, v2

    if-lez v5, :cond_3

    :cond_2
    div-float v0, v2, v0

    mul-float v1, v1, v0

    mul-float v3, v3, v0

    .line 92
    :cond_3
    iget v0, p0, Lcom/mimikko/live2d/framework/m;->bOs:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/mimikko/live2d/framework/m;->bOs:F

    .line 93
    iget v0, p0, Lcom/mimikko/live2d/framework/m;->bOt:F

    add-float/2addr v0, v3

    iput v0, p0, Lcom/mimikko/live2d/framework/m;->bOt:F

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v1, v2, v2

    const/high16 v3, 0x41800000    # 16.0f

    mul-float v3, v3, v2

    mul-float v3, v3, v4

    add-float/2addr v1, v3

    const/high16 v3, 0x41000000    # 8.0f

    mul-float v3, v3, v2

    mul-float v3, v3, v4

    sub-float/2addr v1, v3

    float-to-double v3, v1

    .line 103
    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v1, v3

    sub-float/2addr v1, v2

    mul-float v1, v1, v0

    .line 104
    iget v0, p0, Lcom/mimikko/live2d/framework/m;->bOs:F

    iget v2, p0, Lcom/mimikko/live2d/framework/m;->bOs:F

    mul-float v0, v0, v2

    iget v2, p0, Lcom/mimikko/live2d/framework/m;->bOt:F

    iget v3, p0, Lcom/mimikko/live2d/framework/m;->bOt:F

    mul-float v2, v2, v3

    add-float/2addr v0, v2

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v0, v2

    cmpl-float v2, v0, v1

    if-lez v2, :cond_4

    .line 108
    iget v2, p0, Lcom/mimikko/live2d/framework/m;->bOs:F

    div-float/2addr v1, v0

    mul-float v2, v2, v1

    iput v2, p0, Lcom/mimikko/live2d/framework/m;->bOs:F

    .line 109
    iget v0, p0, Lcom/mimikko/live2d/framework/m;->bOt:F

    mul-float v0, v0, v1

    iput v0, p0, Lcom/mimikko/live2d/framework/m;->bOt:F

    .line 113
    :cond_4
    iget v0, p0, Lcom/mimikko/live2d/framework/m;->bOq:F

    iget v1, p0, Lcom/mimikko/live2d/framework/m;->bOs:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/mimikko/live2d/framework/m;->bOq:F

    .line 114
    iget v0, p0, Lcom/mimikko/live2d/framework/m;->bOr:F

    iget v1, p0, Lcom/mimikko/live2d/framework/m;->bOt:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/mimikko/live2d/framework/m;->bOr:F

    return-void
.end method
