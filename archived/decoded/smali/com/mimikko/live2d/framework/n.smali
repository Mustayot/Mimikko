.class public Lcom/mimikko/live2d/framework/n;
.super Lcom/mimikko/live2d/framework/f;
.source "L2DViewMatrix.java"


# instance fields
.field private bOA:F

.field private bOB:F

.field private bOC:F

.field private bOD:F

.field private bOE:F

.field private bOv:F

.field private bOw:F

.field private bOx:F

.field private bOy:F

.field private bOz:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Lcom/mimikko/live2d/framework/f;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 28
    iput v0, p0, Lcom/mimikko/live2d/framework/n;->bOv:F

    .line 29
    iput v0, p0, Lcom/mimikko/live2d/framework/n;->bOw:F

    return-void
.end method


# virtual methods
.method public Yi()Z
    .locals 2

    .line 59
    invoke-virtual {p0}, Lcom/mimikko/live2d/framework/n;->getScaleX()F

    move-result v0

    iget v1, p0, Lcom/mimikko/live2d/framework/n;->bOv:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public Yj()Z
    .locals 2

    .line 65
    invoke-virtual {p0}, Lcom/mimikko/live2d/framework/n;->getScaleX()F

    move-result v0

    iget v1, p0, Lcom/mimikko/live2d/framework/n;->bOw:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public Yk()F
    .locals 1

    .line 125
    iget v0, p0, Lcom/mimikko/live2d/framework/n;->bOx:F

    return v0
.end method

.method public Yl()F
    .locals 1

    .line 131
    iget v0, p0, Lcom/mimikko/live2d/framework/n;->bOy:F

    return v0
.end method

.method public Ym()F
    .locals 1

    .line 137
    iget v0, p0, Lcom/mimikko/live2d/framework/n;->bOA:F

    return v0
.end method

.method public Yn()F
    .locals 1

    .line 143
    iget v0, p0, Lcom/mimikko/live2d/framework/n;->bOz:F

    return v0
.end method

.method public Yo()F
    .locals 1

    .line 149
    iget v0, p0, Lcom/mimikko/live2d/framework/n;->bOB:F

    return v0
.end method

.method public Yp()F
    .locals 1

    .line 155
    iget v0, p0, Lcom/mimikko/live2d/framework/n;->bOC:F

    return v0
.end method

.method public Yq()F
    .locals 1

    .line 161
    iget v0, p0, Lcom/mimikko/live2d/framework/n;->bOE:F

    return v0
.end method

.method public Yr()F
    .locals 1

    .line 167
    iget v0, p0, Lcom/mimikko/live2d/framework/n;->bOD:F

    return v0
.end method

.method public aR(F)V
    .locals 0

    .line 47
    iput p1, p0, Lcom/mimikko/live2d/framework/n;->bOv:F

    return-void
.end method

.method public e(FFFF)V
    .locals 0

    .line 106
    iput p1, p0, Lcom/mimikko/live2d/framework/n;->bOx:F

    .line 107
    iput p2, p0, Lcom/mimikko/live2d/framework/n;->bOy:F

    .line 108
    iput p4, p0, Lcom/mimikko/live2d/framework/n;->bOz:F

    .line 109
    iput p3, p0, Lcom/mimikko/live2d/framework/n;->bOA:F

    return-void
.end method

.method public f(FFFF)V
    .locals 0

    .line 116
    iput p1, p0, Lcom/mimikko/live2d/framework/n;->bOB:F

    .line 117
    iput p2, p0, Lcom/mimikko/live2d/framework/n;->bOC:F

    .line 118
    iput p4, p0, Lcom/mimikko/live2d/framework/n;->bOD:F

    .line 119
    iput p3, p0, Lcom/mimikko/live2d/framework/n;->bOE:F

    return-void
.end method

.method public getMaxScale()F
    .locals 1

    .line 35
    iget v0, p0, Lcom/mimikko/live2d/framework/n;->bOv:F

    return v0
.end method

.method public getMinScale()F
    .locals 1

    .line 41
    iget v0, p0, Lcom/mimikko/live2d/framework/n;->bOw:F

    return v0
.end method

.method public j(FFF)V
    .locals 21

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    .line 86
    iget-object v3, v0, Lcom/mimikko/live2d/framework/n;->tr:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    mul-float v3, v3, p3

    .line 87
    iget v6, v0, Lcom/mimikko/live2d/framework/n;->bOw:F

    const/4 v7, 0x0

    cmpg-float v6, v3, v6

    if-gez v6, :cond_0

    .line 88
    iget-object v3, v0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v3, v3, v4

    cmpl-float v3, v3, v7

    if-lez v3, :cond_1

    iget v3, v0, Lcom/mimikko/live2d/framework/n;->bOw:F

    iget-object v5, v0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v5, v5, v4

    div-float/2addr v3, v5

    goto :goto_0

    .line 89
    :cond_0
    iget v6, v0, Lcom/mimikko/live2d/framework/n;->bOv:F

    cmpl-float v3, v3, v6

    if-lez v3, :cond_1

    .line 90
    iget-object v3, v0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v3, v3, v4

    cmpl-float v3, v3, v7

    if-lez v3, :cond_1

    iget v3, v0, Lcom/mimikko/live2d/framework/n;->bOv:F

    iget-object v5, v0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v5, v5, v4

    div-float/2addr v3, v5

    goto :goto_0

    :cond_1
    move/from16 v3, p3

    :goto_0
    const/16 v5, 0x10

    .line 93
    new-array v6, v5, [F

    const/high16 v8, 0x3f800000    # 1.0f

    aput v8, v6, v4

    const/4 v9, 0x1

    aput v7, v6, v9

    const/4 v10, 0x2

    aput v7, v6, v10

    const/4 v11, 0x3

    aput v7, v6, v11

    const/4 v12, 0x4

    aput v7, v6, v12

    const/4 v13, 0x5

    aput v8, v6, v13

    const/4 v14, 0x6

    aput v7, v6, v14

    const/4 v15, 0x7

    aput v7, v6, v15

    const/16 v16, 0x8

    aput v7, v6, v16

    const/16 v17, 0x9

    aput v7, v6, v17

    const/16 v18, 0xa

    aput v8, v6, v18

    const/16 v19, 0xb

    aput v7, v6, v19

    const/16 v20, 0xc

    aput v1, v6, v20

    const/16 v20, 0xd

    aput v2, v6, v20

    const/16 v20, 0xe

    aput v7, v6, v20

    const/16 v20, 0xf

    aput v8, v6, v20

    .line 94
    new-array v8, v5, [F

    aput v3, v8, v4

    aput v7, v8, v9

    aput v7, v8, v10

    aput v7, v8, v11

    aput v7, v8, v12

    aput v3, v8, v13

    aput v7, v8, v14

    aput v7, v8, v15

    aput v7, v8, v16

    aput v7, v8, v17

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v8, v18

    aput v7, v8, v19

    const/16 v20, 0xc

    aput v7, v8, v20

    const/16 v20, 0xd

    aput v7, v8, v20

    const/16 v20, 0xe

    aput v7, v8, v20

    const/16 v20, 0xf

    aput v3, v8, v20

    .line 95
    new-array v5, v5, [F

    aput v3, v5, v4

    aput v7, v5, v9

    aput v7, v5, v10

    aput v7, v5, v11

    aput v7, v5, v12

    aput v3, v5, v13

    aput v7, v5, v14

    aput v7, v5, v15

    aput v7, v5, v16

    aput v7, v5, v17

    aput v3, v5, v18

    aput v7, v5, v19

    const/16 v4, 0xc

    neg-float v1, v1

    aput v1, v5, v4

    const/16 v1, 0xd

    neg-float v2, v2

    aput v2, v5, v1

    const/16 v1, 0xe

    aput v7, v5, v1

    const/16 v1, 0xf

    aput v3, v5, v1

    .line 97
    iget-object v1, v0, Lcom/mimikko/live2d/framework/n;->tr:[F

    iget-object v2, v0, Lcom/mimikko/live2d/framework/n;->tr:[F

    invoke-static {v5, v1, v2}, Lcom/mimikko/live2d/framework/n;->a([F[F[F)V

    .line 98
    iget-object v1, v0, Lcom/mimikko/live2d/framework/n;->tr:[F

    iget-object v2, v0, Lcom/mimikko/live2d/framework/n;->tr:[F

    invoke-static {v8, v1, v2}, Lcom/mimikko/live2d/framework/n;->a([F[F[F)V

    .line 99
    iget-object v1, v0, Lcom/mimikko/live2d/framework/n;->tr:[F

    iget-object v2, v0, Lcom/mimikko/live2d/framework/n;->tr:[F

    invoke-static {v6, v1, v2}, Lcom/mimikko/live2d/framework/n;->a([F[F[F)V

    return-void
.end method

.method public setMinScale(F)V
    .locals 0

    .line 53
    iput p1, p0, Lcom/mimikko/live2d/framework/n;->bOw:F

    return-void
.end method

.method public x(FF)V
    .locals 7

    .line 72
    iget-object v0, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iget v2, p0, Lcom/mimikko/live2d/framework/n;->bOB:F

    mul-float v0, v0, v2

    iget-object v2, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    const/16 v3, 0xc

    aget v2, v2, v3

    add-float/2addr v2, p1

    add-float/2addr v0, v2

    iget v2, p0, Lcom/mimikko/live2d/framework/n;->bOx:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_0

    iget p1, p0, Lcom/mimikko/live2d/framework/n;->bOx:F

    iget-object v0, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v0, v0, v1

    iget v2, p0, Lcom/mimikko/live2d/framework/n;->bOB:F

    mul-float v0, v0, v2

    sub-float/2addr p1, v0

    iget-object v0, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v0, v0, v3

    sub-float/2addr p1, v0

    .line 73
    :cond_0
    iget-object v0, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v0, v0, v1

    iget v2, p0, Lcom/mimikko/live2d/framework/n;->bOC:F

    mul-float v0, v0, v2

    iget-object v2, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v2, v2, v3

    add-float/2addr v2, p1

    add-float/2addr v0, v2

    iget v2, p0, Lcom/mimikko/live2d/framework/n;->bOy:F

    cmpg-float v0, v0, v2

    if-gez v0, :cond_1

    iget p1, p0, Lcom/mimikko/live2d/framework/n;->bOy:F

    iget-object v0, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v0, v0, v1

    iget v2, p0, Lcom/mimikko/live2d/framework/n;->bOC:F

    mul-float v0, v0, v2

    sub-float/2addr p1, v0

    iget-object v0, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v0, v0, v3

    sub-float/2addr p1, v0

    .line 75
    :cond_1
    iget-object v0, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    const/4 v2, 0x5

    aget v0, v0, v2

    iget v4, p0, Lcom/mimikko/live2d/framework/n;->bOD:F

    mul-float v0, v0, v4

    iget-object v4, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    const/16 v5, 0xd

    aget v4, v4, v5

    add-float/2addr v4, p2

    add-float/2addr v0, v4

    iget v4, p0, Lcom/mimikko/live2d/framework/n;->bOz:F

    cmpg-float v0, v0, v4

    if-gez v0, :cond_2

    iget p2, p0, Lcom/mimikko/live2d/framework/n;->bOz:F

    iget-object v0, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v0, v0, v2

    iget v4, p0, Lcom/mimikko/live2d/framework/n;->bOD:F

    mul-float v0, v0, v4

    sub-float/2addr p2, v0

    iget-object v0, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v0, v0, v5

    sub-float/2addr p2, v0

    .line 76
    :cond_2
    iget-object v0, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v0, v0, v2

    iget v4, p0, Lcom/mimikko/live2d/framework/n;->bOE:F

    mul-float v0, v0, v4

    iget-object v4, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v4, v4, v5

    add-float/2addr v4, p2

    add-float/2addr v0, v4

    iget v4, p0, Lcom/mimikko/live2d/framework/n;->bOA:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_3

    iget p2, p0, Lcom/mimikko/live2d/framework/n;->bOA:F

    iget-object v0, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v0, v0, v2

    iget v4, p0, Lcom/mimikko/live2d/framework/n;->bOE:F

    mul-float v0, v0, v4

    sub-float/2addr p2, v0

    iget-object v0, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    aget v0, v0, v5

    sub-float/2addr p2, v0

    :cond_3
    const/16 v0, 0x10

    .line 78
    new-array v0, v0, [F

    const/high16 v4, 0x3f800000    # 1.0f

    aput v4, v0, v1

    const/4 v1, 0x1

    const/4 v6, 0x0

    aput v6, v0, v1

    const/4 v1, 0x2

    aput v6, v0, v1

    const/4 v1, 0x3

    aput v6, v0, v1

    const/4 v1, 0x4

    aput v6, v0, v1

    aput v4, v0, v2

    const/4 v1, 0x6

    aput v6, v0, v1

    const/4 v1, 0x7

    aput v6, v0, v1

    const/16 v1, 0x8

    aput v6, v0, v1

    const/16 v1, 0x9

    aput v6, v0, v1

    const/16 v1, 0xa

    aput v4, v0, v1

    const/16 v1, 0xb

    aput v6, v0, v1

    aput p1, v0, v3

    aput p2, v0, v5

    const/16 p1, 0xe

    aput v6, v0, p1

    const/16 p1, 0xf

    aput v4, v0, p1

    .line 79
    iget-object p1, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    iget-object p2, p0, Lcom/mimikko/live2d/framework/n;->tr:[F

    invoke-static {v0, p1, p2}, Lcom/mimikko/live2d/framework/n;->a([F[F[F)V

    return-void
.end method
