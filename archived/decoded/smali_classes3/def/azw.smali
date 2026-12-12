.class public Ldef/azw;
.super Ldef/azt;
.source "TransitionEffectCube.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ldef/azt;-><init>()V

    return-void
.end method


# virtual methods
.method public a(FLandroid/view/View;)V
    .locals 7

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-eqz v1, :cond_3

    .line 8
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    goto :goto_0

    .line 12
    :cond_0
    iget-object v1, p0, Ldef/azw;->cuh:Ldef/azt;

    if-nez v1, :cond_1

    .line 13
    invoke-virtual {p0, p2}, Ldef/azw;->bv(Landroid/view/View;)V

    .line 15
    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    .line 16
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    .line 17
    invoke-virtual {p2}, Landroid/view/View;->getScaleY()F

    move-result v4

    .line 18
    invoke-virtual {p2}, Landroid/view/View;->getTranslationY()F

    move-result v5

    .line 19
    invoke-virtual {p2}, Landroid/view/View;->getPivotY()F

    move-result v6

    .line 20
    invoke-virtual {p2, v2}, Landroid/view/View;->setAlpha(F)V

    sub-float/2addr v6, v3

    sub-float/2addr v2, v4

    mul-float v6, v6, v2

    add-float/2addr v5, v6

    .line 21
    invoke-virtual {p2, v5}, Landroid/view/View;->setTranslationY(F)V

    cmpg-float v2, p1, v0

    if-gez v2, :cond_2

    const/4 v1, 0x0

    .line 25
    :cond_2
    invoke-virtual {p2, v1}, Landroid/view/View;->setPivotX(F)V

    .line 26
    invoke-virtual {p2, v3}, Landroid/view/View;->setPivotY(F)V

    .line 27
    invoke-virtual {p2, v0}, Landroid/view/View;->setRotation(F)V

    .line 28
    invoke-virtual {p2, v0}, Landroid/view/View;->setRotationX(F)V

    const/high16 v0, -0x3d4c0000    # -90.0f

    mul-float p1, p1, v0

    .line 29
    invoke-virtual {p2, p1}, Landroid/view/View;->setRotationY(F)V

    .line 30
    sget p1, Ldef/bae;->cux:F

    invoke-virtual {p2, p1}, Landroid/view/View;->setCameraDistance(F)V

    return-void

    .line 9
    :cond_3
    :goto_0
    invoke-virtual {p0, p2}, Ldef/azw;->bu(Landroid/view/View;)V

    return-void
.end method

.method public a(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 0

    .line 42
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

    const/16 v0, 0x190

    return v0
.end method
