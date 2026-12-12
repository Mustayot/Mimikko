.class public Ldef/bad;
.super Ldef/azt;
.source "TransitionEffectStack.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ldef/azt;-><init>()V

    return-void
.end method


# virtual methods
.method public a(FLandroid/view/View;)V
    .locals 11

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-lez v1, :cond_2

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, p1, v1

    if-ltz v2, :cond_0

    goto :goto_0

    .line 12
    :cond_0
    iget-object v2, p0, Ldef/bad;->cuh:Ldef/azt;

    if-nez v2, :cond_1

    .line 13
    invoke-virtual {p0, p2}, Ldef/bad;->bv(Landroid/view/View;)V

    .line 15
    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    .line 16
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    .line 17
    invoke-virtual {p2}, Landroid/view/View;->getScaleY()F

    move-result v5

    .line 18
    invoke-virtual {p2}, Landroid/view/View;->getScaleX()F

    move-result v6

    .line 19
    invoke-virtual {p2}, Landroid/view/View;->getTranslationY()F

    move-result v7

    .line 20
    invoke-virtual {p2}, Landroid/view/View;->getPivotY()F

    move-result v8

    sub-float p1, v1, p1

    .line 21
    invoke-virtual {p2, p1}, Landroid/view/View;->setAlpha(F)V

    const v9, 0x3f19999a    # 0.6f

    const v10, 0x3ecccccd    # 0.4f

    mul-float p1, p1, v10

    add-float/2addr p1, v9

    sub-float/2addr v8, v3

    sub-float v9, v1, v5

    mul-float v8, v8, v9

    add-float/2addr v7, v8

    .line 23
    invoke-virtual {p2, v7}, Landroid/view/View;->setTranslationY(F)V

    sub-float v7, v1, p1

    mul-float v7, v7, v2

    const/high16 v8, 0x40400000    # 3.0f

    mul-float v7, v7, v8

    sub-float/2addr v1, v6

    mul-float v1, v1, v2

    div-float/2addr v1, v4

    add-float/2addr v7, v1

    .line 25
    invoke-virtual {p2, v7}, Landroid/view/View;->setTranslationX(F)V

    mul-float v6, v6, p1

    .line 26
    invoke-virtual {p2, v6}, Landroid/view/View;->setScaleX(F)V

    mul-float p1, p1, v5

    .line 27
    invoke-virtual {p2, p1}, Landroid/view/View;->setScaleY(F)V

    .line 28
    invoke-virtual {p2, v0}, Landroid/view/View;->setPivotX(F)V

    .line 29
    invoke-virtual {p2, v3}, Landroid/view/View;->setPivotY(F)V

    .line 30
    invoke-virtual {p2, v0}, Landroid/view/View;->setRotation(F)V

    .line 31
    invoke-virtual {p2, v0}, Landroid/view/View;->setRotationX(F)V

    .line 32
    invoke-virtual {p2, v0}, Landroid/view/View;->setRotationY(F)V

    .line 33
    sget p1, Ldef/bae;->cuw:F

    invoke-virtual {p2, p1}, Landroid/view/View;->setCameraDistance(F)V

    return-void

    .line 9
    :cond_2
    :goto_0
    invoke-virtual {p0, p2}, Ldef/bad;->bu(Landroid/view/View;)V

    return-void
.end method

.method public a(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 0

    .line 45
    invoke-super {p0, p1}, Ldef/azt;->bu(Landroid/view/View;)V

    return-void
.end method

.method public amG()F
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public amH()I
    .locals 1

    const/16 v0, 0x10e

    return v0
.end method
