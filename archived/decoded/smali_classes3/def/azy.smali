.class public Ldef/azy;
.super Ldef/azt;
.source "TransitionEffectLeftPage.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ldef/azt;-><init>()V

    return-void
.end method


# virtual methods
.method public a(FLandroid/view/View;)V
    .locals 10

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-eqz v1, :cond_2

    .line 8
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    goto :goto_0

    .line 12
    :cond_0
    iget-object v1, p0, Ldef/azy;->cuh:Ldef/azt;

    if-nez v1, :cond_1

    .line 13
    invoke-virtual {p0, p2}, Ldef/azy;->bv(Landroid/view/View;)V

    .line 15
    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v1, v3

    .line 17
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    .line 18
    invoke-virtual {p2}, Landroid/view/View;->getScaleY()F

    move-result v3

    .line 19
    invoke-virtual {p2}, Landroid/view/View;->getScaleX()F

    move-result v6

    .line 20
    invoke-virtual {p2}, Landroid/view/View;->getTranslationY()F

    move-result v7

    .line 21
    invoke-virtual {p2}, Landroid/view/View;->getPivotY()F

    move-result v8

    .line 22
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v9

    sub-float v9, v2, v9

    invoke-virtual {p2, v9}, Landroid/view/View;->setAlpha(F)V

    sub-float/2addr v8, v5

    sub-float v9, v2, v3

    mul-float v8, v8, v9

    add-float/2addr v7, v8

    .line 23
    invoke-virtual {p2, v7}, Landroid/view/View;->setTranslationY(F)V

    mul-float v7, v1, p1

    .line 24
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v8

    mul-float v8, v8, v1

    const v1, 0x3e99999a    # 0.3f

    mul-float v8, v8, v1

    sub-float/2addr v7, v8

    mul-float v7, v7, v6

    invoke-virtual {p2, v7}, Landroid/view/View;->setTranslationX(F)V

    mul-float v1, v1, p1

    add-float/2addr v1, v2

    mul-float v6, v6, v1

    .line 26
    invoke-virtual {p2, v6}, Landroid/view/View;->setScaleX(F)V

    mul-float v1, v1, v3

    .line 27
    invoke-virtual {p2, v1}, Landroid/view/View;->setScaleY(F)V

    .line 28
    invoke-virtual {p2, v4}, Landroid/view/View;->setPivotX(F)V

    .line 29
    invoke-virtual {p2, v5}, Landroid/view/View;->setPivotY(F)V

    .line 30
    invoke-virtual {p2, v0}, Landroid/view/View;->setRotation(F)V

    .line 31
    invoke-virtual {p2, v0}, Landroid/view/View;->setRotationX(F)V

    const/high16 v0, 0x42340000    # 45.0f

    neg-float p1, p1

    mul-float p1, p1, v0

    .line 32
    invoke-virtual {p2, p1}, Landroid/view/View;->setRotationY(F)V

    .line 33
    sget p1, Ldef/bae;->cux:F

    invoke-virtual {p2, p1}, Landroid/view/View;->setCameraDistance(F)V

    return-void

    .line 9
    :cond_2
    :goto_0
    invoke-virtual {p0, p2}, Ldef/azy;->bu(Landroid/view/View;)V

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

    const/16 v0, 0x14a

    return v0
.end method
