.class public Lcom/android/launcher3/folder/a;
.super Ljava/lang/Object;
.source "ClippedFolderIconLayoutRule.java"

# interfaces
.implements Lcom/android/launcher3/folder/FolderIcon$a;


# static fields
.field static final XP:I = 0x4

.field private static final XQ:I = 0x2

.field private static final XR:F = 0.48f

.field private static final XS:F = 0.58f

.field private static final XT:F = 0.15f

.field private static final XU:F = 1.33f

.field private static final XV:I = -0x2

.field private static final XW:I = -0x3


# instance fields
.field private XX:[F

.field private XY:F

.field private XZ:F

.field private Ya:F

.field private mIsRtl:Z

.field private mRadius:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 17
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/android/launcher3/folder/a;->XX:[F

    return-void
.end method

.method private a(II[F)V
    .locals 6

    const/4 v0, 0x4

    const/4 v1, 0x0

    .line 78
    invoke-direct {p0, v1, v0, p3}, Lcom/android/launcher3/folder/a;->b(II[F)V

    .line 79
    aget v2, p3, v1

    const/4 v3, 0x1

    .line 80
    aget v4, p3, v3

    const/4 v5, 0x3

    .line 82
    invoke-direct {p0, v5, v0, p3}, Lcom/android/launcher3/folder/a;->b(II[F)V

    .line 83
    aget v0, p3, v1

    sub-float/2addr v0, v2

    .line 84
    aget v5, p3, v3

    sub-float/2addr v5, v4

    int-to-float p2, p2

    mul-float p2, p2, v0

    add-float/2addr v2, p2

    .line 86
    aput v2, p3, v1

    int-to-float p1, p1

    mul-float p1, p1, v5

    add-float/2addr v4, p1

    .line 87
    aput v4, p3, v3

    return-void
.end method

.method private b(II[F)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x2

    move/from16 v3, p2

    .line 92
    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 96
    iget-boolean v4, v0, Lcom/android/launcher3/folder/a;->mIsRtl:Z

    const-wide/16 v5, 0x0

    if-eqz v4, :cond_0

    move-wide v7, v5

    goto :goto_0

    :cond_0
    const-wide v7, 0x400921fb54442d18L    # Math.PI

    .line 99
    :goto_0
    iget-boolean v4, v0, Lcom/android/launcher3/folder/a;->mIsRtl:Z

    if-eqz v4, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, -0x1

    :goto_1
    const/4 v10, 0x4

    const/4 v11, 0x3

    if-ne v3, v11, :cond_2

    const-wide v5, 0x3fe0c152382d7365L    # 0.5235987755982988

    goto :goto_2

    :cond_2
    if-ne v3, v10, :cond_3

    const-wide v5, 0x3fe921fb54442d18L    # 0.7853981633974483

    :cond_3
    :goto_2
    int-to-double v12, v4

    .line 107
    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v12

    add-double/2addr v7, v5

    if-ne v3, v10, :cond_4

    if-ne v1, v11, :cond_4

    const/4 v11, 0x2

    goto :goto_3

    :cond_4
    if-ne v3, v10, :cond_5

    if-ne v1, v2, :cond_5

    goto :goto_3

    :cond_5
    move v11, v1

    .line 119
    :goto_3
    iget v1, v0, Lcom/android/launcher3/folder/a;->mRadius:F

    const/high16 v2, 0x3f800000    # 1.0f

    const v4, 0x3e19999a    # 0.15f

    add-int/lit8 v5, v3, -0x2

    int-to-float v5, v5

    mul-float v5, v5, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v5, v4

    add-float/2addr v5, v2

    mul-float v1, v1, v5

    int-to-double v5, v11

    const-wide v14, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v9, v3

    .line 121
    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v14, v9

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v14

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v12

    add-double/2addr v7, v5

    .line 123
    iget v2, v0, Lcom/android/launcher3/folder/a;->XZ:F

    invoke-virtual {v0, v11, v3}, Lcom/android/launcher3/folder/a;->J(II)F

    move-result v3

    mul-float v2, v2, v3

    div-float/2addr v2, v4

    const/4 v3, 0x0

    .line 128
    iget v5, v0, Lcom/android/launcher3/folder/a;->XY:F

    div-float/2addr v5, v4

    float-to-double v9, v1

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v11

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    div-double/2addr v9, v11

    double-to-float v6, v9

    add-float/2addr v5, v6

    sub-float/2addr v5, v2

    aput v5, p3, v3

    .line 129
    iget v3, v0, Lcom/android/launcher3/folder/a;->XY:F

    div-float/2addr v3, v4

    neg-float v1, v1

    float-to-double v4, v1

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    div-double/2addr v4, v11

    double-to-float v1, v4

    add-float/2addr v3, v1

    sub-float/2addr v3, v2

    const/4 v1, 0x1

    aput v3, p3, v1

    return-void
.end method


# virtual methods
.method public J(II)F
    .locals 0

    const/4 p1, 0x2

    if-gt p2, p1, :cond_0

    const p1, 0x3f147ae1    # 0.58f

    goto :goto_0

    :cond_0
    const/4 p1, 0x3

    if-ne p2, p1, :cond_1

    const p1, 0x3f07ae14    # 0.53f

    goto :goto_0

    :cond_1
    const p1, 0x3ef5c28f    # 0.48f

    .line 145
    :goto_0
    iget p2, p0, Lcom/android/launcher3/folder/a;->Ya:F

    mul-float p1, p1, p2

    return p1
.end method

.method public a(IILcom/android/launcher3/folder/g;)Lcom/android/launcher3/folder/g;
    .locals 6

    .line 37
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/folder/a;->J(II)F

    move-result v0

    .line 42
    invoke-virtual {p0}, Lcom/android/launcher3/folder/a;->pV()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne p1, v1, :cond_0

    .line 45
    iget-object p1, p0, Lcom/android/launcher3/folder/a;->XX:[F

    invoke-direct {p0, v4, v2, p1}, Lcom/android/launcher3/folder/a;->a(II[F)V

    goto :goto_0

    .line 46
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/folder/a;->pW()I

    move-result v1

    if-ne p1, v1, :cond_1

    .line 49
    iget-object p1, p0, Lcom/android/launcher3/folder/a;->XX:[F

    invoke-direct {p0, v3, v2, p1}, Lcom/android/launcher3/folder/a;->a(II[F)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x4

    if-lt p1, v1, :cond_2

    .line 52
    iget-object p1, p0, Lcom/android/launcher3/folder/a;->XX:[F

    iget-object p2, p0, Lcom/android/launcher3/folder/a;->XX:[F

    iget v1, p0, Lcom/android/launcher3/folder/a;->XY:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iget v5, p0, Lcom/android/launcher3/folder/a;->XZ:F

    mul-float v5, v5, v0

    div-float/2addr v5, v2

    sub-float/2addr v1, v5

    aput v1, p2, v3

    aput v1, p1, v4

    goto :goto_0

    .line 54
    :cond_2
    iget-object v1, p0, Lcom/android/launcher3/folder/a;->XX:[F

    invoke-direct {p0, p1, p2, v1}, Lcom/android/launcher3/folder/a;->b(II[F)V

    .line 57
    :goto_0
    iget-object p1, p0, Lcom/android/launcher3/folder/a;->XX:[F

    aget p1, p1, v4

    .line 58
    iget-object p2, p0, Lcom/android/launcher3/folder/a;->XX:[F

    aget p2, p2, v3

    const/4 v1, 0x0

    if-nez p3, :cond_3

    .line 61
    new-instance p3, Lcom/android/launcher3/folder/g;

    invoke-direct {p3, p1, p2, v0, v1}, Lcom/android/launcher3/folder/g;-><init>(FFFF)V

    goto :goto_1

    .line 63
    :cond_3
    invoke-virtual {p3, p1, p2, v0}, Lcom/android/launcher3/folder/g;->d(FFF)V

    .line 64
    iput v1, p3, Lcom/android/launcher3/folder/g;->abn:F

    :goto_1
    return-object p3
.end method

.method public a(IFIIZ)V
    .locals 0

    int-to-float p1, p1

    .line 27
    iput p1, p0, Lcom/android/launcher3/folder/a;->XY:F

    const p3, 0x3faa3d71    # 1.33f

    mul-float p3, p3, p1

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr p3, p4

    .line 28
    iput p3, p0, Lcom/android/launcher3/folder/a;->mRadius:F

    .line 29
    iput p2, p0, Lcom/android/launcher3/folder/a;->XZ:F

    .line 30
    iput-boolean p5, p0, Lcom/android/launcher3/folder/a;->mIsRtl:Z

    const/high16 p3, 0x3f800000    # 1.0f

    mul-float p2, p2, p3

    div-float/2addr p1, p2

    .line 31
    iput p1, p0, Lcom/android/launcher3/folder/a;->Ya:F

    return-void
.end method

.method public pR()F
    .locals 1

    .line 150
    iget v0, p0, Lcom/android/launcher3/folder/a;->XZ:F

    return v0
.end method

.method public pS()I
    .locals 1

    const/4 v0, 0x4

    return v0
.end method

.method public pT()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public pU()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public pV()I
    .locals 1

    const/4 v0, -0x2

    return v0
.end method

.method public pW()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method
