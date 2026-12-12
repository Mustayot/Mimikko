.class public Lcom/mimikko/live2d/framework/f;
.super Ljava/lang/Object;
.source "L2DMatrix44.java"


# instance fields
.field protected tr:[F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    .line 11
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    .line 16
    invoke-virtual {p0}, Lcom/mimikko/live2d/framework/f;->Ye()V

    return-void
.end method

.method protected static a([F[F[F)V
    .locals 11

    const/16 v0, 0x10

    .line 92
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x4

    if-ge v3, v4, :cond_2

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v4, :cond_1

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v4, :cond_0

    mul-int/lit8 v7, v5, 0x4

    add-int v8, v3, v7

    .line 99
    aget v9, v1, v8

    mul-int/lit8 v10, v6, 0x4

    add-int/2addr v10, v3

    aget v10, p0, v10

    add-int/2addr v7, v6

    aget v7, p1, v7

    mul-float v10, v10, v7

    add-float/2addr v9, v10

    aput v9, v1, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_3
    if-ge v2, v0, :cond_3

    .line 105
    aget p0, v1, v2

    aput p0, p2, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_3
    return-void

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method


# virtual methods
.method public Ye()V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_1

    .line 22
    iget-object v1, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    rem-int/lit8 v2, v0, 0x5

    if-nez v2, :cond_0

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public Yf()[F
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    return-object v0
.end method

.method public aD(F)F
    .locals 2

    .line 64
    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    mul-float v0, v0, p1

    iget-object p1, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/16 v1, 0xc

    aget p1, p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method public aE(F)F
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/4 v1, 0x5

    aget v0, v0, v1

    mul-float v0, v0, p1

    iget-object p1, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/16 v1, 0xd

    aget p1, p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method public aF(F)F
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/16 v1, 0xc

    aget v0, v0, v1

    sub-float/2addr p1, v0

    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    div-float/2addr p1, v0

    return p1
.end method

.method public aG(F)F
    .locals 2

    .line 85
    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/16 v1, 0xd

    aget v0, v0, v1

    sub-float/2addr p1, v0

    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/4 v1, 0x5

    aget v0, v0, v1

    div-float/2addr p1, v0

    return p1
.end method

.method public aH(F)V
    .locals 2

    .line 127
    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/16 v1, 0xc

    aput p1, v0, v1

    return-void
.end method

.method public aI(F)V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/16 v1, 0xd

    aput p1, v0, v1

    return-void
.end method

.method public e([F)V
    .locals 3

    if-eqz p1, :cond_2

    .line 44
    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    array-length v0, v0

    array-length v1, p1

    if-eq v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_1

    .line 45
    iget-object v1, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    aget v2, p1, v0

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public getArray()[F
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    return-object v0
.end method

.method public getScaleX()F
    .locals 2

    .line 51
    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public getScaleY()F
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/4 v1, 0x5

    aget v0, v0, v1

    return v0
.end method

.method public scale(FF)V
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 148
    iget-object p1, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/4 v0, 0x5

    aput p2, p1, v0

    return-void
.end method

.method public t(FF)V
    .locals 4

    const/16 v0, 0x10

    .line 113
    new-array v0, v0, [F

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v2, 0x0

    const/4 v3, 0x1

    aput v2, v0, v3

    const/4 v3, 0x2

    aput v2, v0, v3

    const/4 v3, 0x3

    aput v2, v0, v3

    const/4 v3, 0x4

    aput v2, v0, v3

    const/4 v3, 0x5

    aput v1, v0, v3

    const/4 v3, 0x6

    aput v2, v0, v3

    const/4 v3, 0x7

    aput v2, v0, v3

    const/16 v3, 0x8

    aput v2, v0, v3

    const/16 v3, 0x9

    aput v2, v0, v3

    const/16 v3, 0xa

    aput v1, v0, v3

    const/16 v3, 0xb

    aput v2, v0, v3

    const/16 v3, 0xc

    aput p1, v0, v3

    const/16 p1, 0xd

    aput p2, v0, p1

    const/16 p1, 0xe

    aput v2, v0, p1

    const/16 p1, 0xf

    aput v1, v0, p1

    .line 114
    iget-object p1, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    iget-object p2, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    invoke-static {v0, p1, p2}, Lcom/mimikko/live2d/framework/f;->a([F[F[F)V

    return-void
.end method

.method public translate(FF)V
    .locals 2

    .line 120
    iget-object v0, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/16 v1, 0xc

    aput p1, v0, v1

    .line 121
    iget-object p1, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    const/16 v0, 0xd

    aput p2, p1, v0

    return-void
.end method

.method public u(FF)V
    .locals 2

    const/16 v0, 0x10

    .line 140
    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x0

    const/4 v1, 0x1

    aput p1, v0, v1

    const/4 v1, 0x2

    aput p1, v0, v1

    const/4 v1, 0x3

    aput p1, v0, v1

    const/4 v1, 0x4

    aput p1, v0, v1

    const/4 v1, 0x5

    aput p2, v0, v1

    const/4 p2, 0x6

    aput p1, v0, p2

    const/4 p2, 0x7

    aput p1, v0, p2

    const/16 p2, 0x8

    aput p1, v0, p2

    const/16 p2, 0x9

    aput p1, v0, p2

    const/high16 p2, 0x3f800000    # 1.0f

    const/16 v1, 0xa

    aput p2, v0, v1

    const/16 v1, 0xb

    aput p1, v0, v1

    const/16 v1, 0xc

    aput p1, v0, v1

    const/16 v1, 0xd

    aput p1, v0, v1

    const/16 v1, 0xe

    aput p1, v0, v1

    const/16 p1, 0xf

    aput p2, v0, p1

    .line 141
    iget-object p1, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    iget-object p2, p0, Lcom/mimikko/live2d/framework/f;->tr:[F

    invoke-static {v0, p1, p2}, Lcom/mimikko/live2d/framework/f;->a([F[F[F)V

    return-void
.end method
