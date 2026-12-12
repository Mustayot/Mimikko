.class public Lcom/mimikko/live2d/framework/g;
.super Lcom/mimikko/live2d/framework/f;
.source "L2DModelMatrix.java"


# instance fields
.field private height:F

.field private width:F


# direct methods
.method public constructor <init>(FF)V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/mimikko/live2d/framework/f;-><init>()V

    .line 18
    iput p1, p0, Lcom/mimikko/live2d/framework/g;->width:F

    .line 19
    iput p2, p0, Lcom/mimikko/live2d/framework/g;->height:F

    return-void
.end method


# virtual methods
.method public aJ(F)V
    .locals 0

    .line 38
    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/framework/g;->setY(F)V

    return-void
.end method

.method public aK(F)V
    .locals 2

    .line 44
    iget v0, p0, Lcom/mimikko/live2d/framework/g;->height:F

    invoke-virtual {p0}, Lcom/mimikko/live2d/framework/g;->getScaleY()F

    move-result v1

    mul-float v0, v0, v1

    sub-float/2addr p1, v0

    .line 45
    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/framework/g;->aI(F)V

    return-void
.end method

.method public aL(F)V
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/framework/g;->setX(F)V

    return-void
.end method

.method public aM(F)V
    .locals 2

    .line 57
    iget v0, p0, Lcom/mimikko/live2d/framework/g;->width:F

    invoke-virtual {p0}, Lcom/mimikko/live2d/framework/g;->getScaleX()F

    move-result v1

    mul-float v0, v0, v1

    sub-float/2addr p1, v0

    .line 58
    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/framework/g;->aH(F)V

    return-void
.end method

.method public aN(F)V
    .locals 2

    .line 64
    iget v0, p0, Lcom/mimikko/live2d/framework/g;->width:F

    invoke-virtual {p0}, Lcom/mimikko/live2d/framework/g;->getScaleX()F

    move-result v1

    mul-float v0, v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-float/2addr p1, v0

    .line 65
    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/framework/g;->aH(F)V

    return-void
.end method

.method public aO(F)V
    .locals 2

    .line 71
    iget v0, p0, Lcom/mimikko/live2d/framework/g;->height:F

    invoke-virtual {p0}, Lcom/mimikko/live2d/framework/g;->getScaleY()F

    move-result v1

    mul-float v0, v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-float/2addr p1, v0

    .line 72
    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/framework/g;->aI(F)V

    return-void
.end method

.method public aP(F)V
    .locals 1

    .line 91
    iget v0, p0, Lcom/mimikko/live2d/framework/g;->height:F

    div-float/2addr p1, v0

    neg-float v0, p1

    .line 93
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/live2d/framework/g;->scale(FF)V

    return-void
.end method

.method public aQ(F)V
    .locals 1

    .line 100
    iget v0, p0, Lcom/mimikko/live2d/framework/g;->width:F

    div-float/2addr p1, v0

    neg-float v0, p1

    .line 102
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/live2d/framework/g;->scale(FF)V

    return-void
.end method

.method public setX(F)V
    .locals 0

    .line 78
    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/framework/g;->aH(F)V

    return-void
.end method

.method public setY(F)V
    .locals 0

    .line 84
    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/framework/g;->aI(F)V

    return-void
.end method

.method public v(FF)V
    .locals 0

    .line 24
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/live2d/framework/g;->translate(FF)V

    return-void
.end method

.method public w(FF)V
    .locals 3

    .line 30
    iget v0, p0, Lcom/mimikko/live2d/framework/g;->width:F

    invoke-virtual {p0}, Lcom/mimikko/live2d/framework/g;->getScaleX()F

    move-result v1

    mul-float v0, v0, v1

    .line 31
    iget v1, p0, Lcom/mimikko/live2d/framework/g;->height:F

    invoke-virtual {p0}, Lcom/mimikko/live2d/framework/g;->getScaleY()F

    move-result v2

    mul-float v1, v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    sub-float/2addr p1, v0

    div-float/2addr v1, v2

    sub-float/2addr p2, v1

    .line 32
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/live2d/framework/g;->translate(FF)V

    return-void
.end method
