.class public Ldef/aul;
.super Ljava/lang/Object;
.source "TouchManager.java"


# static fields
.field static bQh:Z = true


# instance fields
.field private bQi:F

.field private bQj:F

.field private bQk:F

.field private bQl:F

.field private bQm:F

.field private bQn:F

.field private bQo:F

.field private bQp:F

.field private bQq:F

.field private bQr:Z

.field private bQs:Z

.field private scale:F

.field private startX:F

.field private startY:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput v0, p0, Ldef/aul;->bQi:F

    .line 23
    iput v0, p0, Ldef/aul;->bQj:F

    .line 24
    iput v0, p0, Ldef/aul;->bQk:F

    .line 25
    iput v0, p0, Ldef/aul;->bQl:F

    .line 26
    iput v0, p0, Ldef/aul;->bQm:F

    .line 27
    iput v0, p0, Ldef/aul;->bQn:F

    const/high16 v0, -0x40800000    # -1.0f

    .line 29
    iput v0, p0, Ldef/aul;->bQo:F

    return-void
.end method

.method private B(FF)F
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    cmpl-float v3, p1, v2

    if-lez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    cmpl-float v4, p2, v2

    if-lez v4, :cond_1

    const/4 v0, 0x1

    :cond_1
    if-eq v3, v0, :cond_2

    return v2

    :cond_2
    cmpl-float v0, p1, v2

    if-lez v0, :cond_3

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_3
    const/high16 v0, -0x40800000    # -1.0f

    .line 208
    :goto_1
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 209
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpg-float v1, p1, p2

    if-gez v1, :cond_4

    goto :goto_2

    :cond_4
    move p1, p2

    :goto_2
    mul-float v0, v0, p1

    return v0
.end method

.method private distance(FFFF)F
    .locals 0

    sub-float/2addr p1, p3

    mul-float p1, p1, p1

    sub-float/2addr p2, p4

    mul-float p2, p2, p2

    add-float/2addr p1, p2

    float-to-double p1, p1

    .line 197
    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method


# virtual methods
.method public A(FF)V
    .locals 0

    .line 89
    iput p1, p0, Ldef/aul;->bQi:F

    neg-float p1, p2

    .line 90
    iput p1, p0, Ldef/aul;->bQj:F

    const/high16 p1, -0x40800000    # -1.0f

    .line 91
    iput p1, p0, Ldef/aul;->bQo:F

    const/4 p1, 0x1

    .line 92
    iput-boolean p1, p0, Ldef/aul;->bQr:Z

    return-void
.end method

.method public YT()F
    .locals 1

    .line 140
    iget v0, p0, Ldef/aul;->bQp:F

    return v0
.end method

.method public YU()F
    .locals 1

    .line 144
    iget v0, p0, Ldef/aul;->bQq:F

    return v0
.end method

.method public YV()F
    .locals 1

    .line 148
    iget v0, p0, Ldef/aul;->startX:F

    return v0
.end method

.method public YW()F
    .locals 1

    .line 152
    iget v0, p0, Ldef/aul;->startY:F

    return v0
.end method

.method public YX()F
    .locals 1

    .line 168
    iget v0, p0, Ldef/aul;->bQk:F

    return v0
.end method

.method public YY()F
    .locals 1

    .line 172
    iget v0, p0, Ldef/aul;->bQl:F

    return v0
.end method

.method public YZ()F
    .locals 1

    .line 176
    iget v0, p0, Ldef/aul;->bQm:F

    return v0
.end method

.method public Za()F
    .locals 1

    .line 180
    iget v0, p0, Ldef/aul;->bQn:F

    return v0
.end method

.method public Zb()F
    .locals 4

    .line 219
    iget v0, p0, Ldef/aul;->startX:F

    iget v1, p0, Ldef/aul;->startY:F

    iget v2, p0, Ldef/aul;->bQi:F

    iget v3, p0, Ldef/aul;->bQj:F

    invoke-direct {p0, v0, v1, v2, v3}, Ldef/aul;->distance(FFFF)F

    move-result v0

    return v0
.end method

.method public Zc()Z
    .locals 1

    .line 223
    iget-boolean v0, p0, Ldef/aul;->bQr:Z

    return v0
.end method

.method public Zd()Z
    .locals 1

    .line 227
    iget-boolean v0, p0, Ldef/aul;->bQs:Z

    return v0
.end method

.method public Ze()V
    .locals 1

    const/4 v0, 0x0

    .line 231
    iput-boolean v0, p0, Ldef/aul;->bQs:Z

    return-void
.end method

.method public g(FFFF)V
    .locals 1

    .line 51
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/aul;->distance(FFFF)F

    move-result p1

    .line 52
    iget p2, p0, Ldef/aul;->bQk:F

    iget p3, p0, Ldef/aul;->bQm:F

    add-float/2addr p2, p3

    const/high16 p3, 0x3f000000    # 0.5f

    mul-float p2, p2, p3

    .line 53
    iget p4, p0, Ldef/aul;->bQl:F

    neg-float p4, p4

    iget v0, p0, Ldef/aul;->bQn:F

    sub-float/2addr p4, v0

    mul-float p4, p4, p3

    .line 55
    iput p2, p0, Ldef/aul;->bQi:F

    .line 56
    iput p4, p0, Ldef/aul;->bQj:F

    .line 57
    iput p2, p0, Ldef/aul;->startX:F

    .line 58
    iput p4, p0, Ldef/aul;->startY:F

    .line 59
    iput p1, p0, Ldef/aul;->bQo:F

    const/4 p1, 0x1

    .line 60
    iput-boolean p1, p0, Ldef/aul;->bQs:Z

    const/4 p1, 0x0

    .line 61
    iput-boolean p1, p0, Ldef/aul;->bQr:Z

    return-void
.end method

.method public getCenterX()F
    .locals 1

    .line 132
    iget v0, p0, Ldef/aul;->bQi:F

    return v0
.end method

.method public getCenterY()F
    .locals 1

    .line 136
    iget v0, p0, Ldef/aul;->bQj:F

    return v0
.end method

.method public getScale()F
    .locals 1

    .line 156
    iget v0, p0, Ldef/aul;->scale:F

    return v0
.end method

.method public getX()F
    .locals 1

    .line 160
    iget v0, p0, Ldef/aul;->bQi:F

    return v0
.end method

.method public getY()F
    .locals 1

    .line 164
    iget v0, p0, Ldef/aul;->bQj:F

    return v0
.end method

.method public h(FFFF)V
    .locals 8

    .line 107
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/aul;->distance(FFFF)F

    move-result v0

    add-float v1, p1, p3

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v1, v1, v2

    neg-float p2, p2

    neg-float p4, p4

    add-float v3, p2, p4

    mul-float v3, v3, v2

    .line 111
    iget v2, p0, Ldef/aul;->bQo:F

    const/4 v4, 0x0

    cmpl-float v2, v2, v4

    if-lez v2, :cond_0

    .line 112
    iget v2, p0, Ldef/aul;->bQo:F

    div-float v2, v0, v2

    float-to-double v4, v2

    const-wide/high16 v6, 0x3fe8000000000000L    # 0.75

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v2, v4

    iput v2, p0, Ldef/aul;->scale:F

    .line 113
    iget v2, p0, Ldef/aul;->bQk:F

    sub-float v2, p1, v2

    iget v4, p0, Ldef/aul;->bQm:F

    sub-float v4, p3, v4

    invoke-direct {p0, v2, v4}, Ldef/aul;->B(FF)F

    move-result v2

    iput v2, p0, Ldef/aul;->bQp:F

    .line 114
    iget v2, p0, Ldef/aul;->bQl:F

    sub-float v2, p2, v2

    iget v4, p0, Ldef/aul;->bQn:F

    sub-float v4, p4, v4

    invoke-direct {p0, v2, v4}, Ldef/aul;->B(FF)F

    move-result v2

    iput v2, p0, Ldef/aul;->bQq:F

    goto :goto_0

    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    .line 116
    iput v2, p0, Ldef/aul;->scale:F

    .line 117
    iput v4, p0, Ldef/aul;->bQp:F

    .line 118
    iput v4, p0, Ldef/aul;->bQq:F

    .line 121
    :goto_0
    iput v1, p0, Ldef/aul;->bQi:F

    .line 122
    iput v3, p0, Ldef/aul;->bQj:F

    .line 123
    iput p1, p0, Ldef/aul;->bQk:F

    .line 124
    iput p2, p0, Ldef/aul;->bQl:F

    .line 125
    iput p3, p0, Ldef/aul;->bQm:F

    .line 126
    iput p4, p0, Ldef/aul;->bQn:F

    .line 127
    iput v0, p0, Ldef/aul;->bQo:F

    const/4 p1, 0x0

    .line 128
    iput-boolean p1, p0, Ldef/aul;->bQr:Z

    return-void
.end method

.method public z(FF)V
    .locals 0

    .line 72
    iput p1, p0, Ldef/aul;->bQi:F

    neg-float p2, p2

    .line 73
    iput p2, p0, Ldef/aul;->bQj:F

    .line 74
    iput p1, p0, Ldef/aul;->startX:F

    .line 75
    iput p2, p0, Ldef/aul;->startY:F

    const/high16 p1, -0x40800000    # -1.0f

    .line 76
    iput p1, p0, Ldef/aul;->bQo:F

    const/4 p1, 0x1

    .line 77
    iput-boolean p1, p0, Ldef/aul;->bQs:Z

    .line 78
    iput-boolean p1, p0, Ldef/aul;->bQr:Z

    return-void
.end method
