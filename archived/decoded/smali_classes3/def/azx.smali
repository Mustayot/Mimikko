.class public Ldef/azx;
.super Ldef/azt;
.source "TransitionEffectEditingMode.java"


# static fields
.field private static final cui:F = -0.025f


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ldef/azt;-><init>()V

    return-void
.end method


# virtual methods
.method public a(FLandroid/view/View;)V
    .locals 8

    .line 10
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3f8a3d70    # 1.0799999f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 11
    invoke-virtual {p0, p2}, Ldef/azx;->bu(Landroid/view/View;)V

    return-void

    .line 14
    :cond_0
    iget-object v0, p0, Ldef/azx;->cuh:Ldef/azt;

    if-nez v0, :cond_1

    .line 15
    invoke-virtual {p0, p2}, Ldef/azx;->bv(Landroid/view/View;)V

    .line 17
    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    .line 18
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3d23d708    # 0.03999999f

    mul-float v2, v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v4, v2, v3

    mul-float v4, v4, p1

    const v5, -0x43333333    # -0.025f

    mul-float v5, v5, v1

    const/high16 v6, 0x3f800000    # 1.0f

    .line 22
    invoke-virtual {p2, v6}, Landroid/view/View;->setAlpha(F)V

    const/4 v6, 0x0

    cmpl-float v7, p1, v6

    if-lez v7, :cond_2

    sub-float/2addr v4, v2

    goto :goto_0

    :cond_2
    add-float/2addr v4, v2

    .line 23
    :goto_0
    invoke-virtual {p2, v4}, Landroid/view/View;->setTranslationX(F)V

    .line 24
    invoke-virtual {p2, v5}, Landroid/view/View;->setTranslationY(F)V

    const v2, 0x3f6b851f    # 0.92f

    .line 25
    invoke-virtual {p2, v2}, Landroid/view/View;->setScaleX(F)V

    .line 26
    invoke-virtual {p2, v2}, Landroid/view/View;->setScaleY(F)V

    cmpg-float p1, p1, v6

    if-gtz p1, :cond_3

    const/4 v0, 0x0

    .line 30
    :cond_3
    invoke-virtual {p2, v0}, Landroid/view/View;->setPivotX(F)V

    div-float/2addr v1, v3

    .line 31
    invoke-virtual {p2, v1}, Landroid/view/View;->setPivotY(F)V

    .line 32
    invoke-virtual {p2, v6}, Landroid/view/View;->setRotation(F)V

    .line 33
    invoke-virtual {p2, v6}, Landroid/view/View;->setRotationX(F)V

    .line 34
    invoke-virtual {p2, v6}, Landroid/view/View;->setRotationY(F)V

    .line 35
    sget p1, Ldef/bae;->cuw:F

    invoke-virtual {p2, p1}, Landroid/view/View;->setCameraDistance(F)V

    return-void
.end method

.method public a(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 0

    .line 62
    invoke-virtual {p0, p1}, Ldef/azx;->bu(Landroid/view/View;)V

    return-void
.end method

.method public amG()F
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public amH()I
    .locals 1

    const/16 v0, 0xb4

    return v0
.end method

.method protected bv(Landroid/view/View;)V
    .locals 4

    .line 47
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    .line 48
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, -0x43333333    # -0.025f

    mul-float v2, v2, v1

    .line 49
    invoke-virtual {p1, v2}, Landroid/view/View;->setTranslationY(F)V

    const/4 v2, 0x0

    .line 50
    invoke-virtual {p1, v2}, Landroid/view/View;->setTranslationX(F)V

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    div-float/2addr v0, v3

    .line 52
    invoke-virtual {p1, v0}, Landroid/view/View;->setPivotX(F)V

    .line 53
    invoke-virtual {p1, v1}, Landroid/view/View;->setPivotY(F)V

    const v0, 0x3f6b851f    # 0.92f

    .line 54
    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    .line 55
    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    .line 56
    invoke-virtual {p1, v2}, Landroid/view/View;->setRotationX(F)V

    .line 57
    invoke-virtual {p1, v2}, Landroid/view/View;->setRotationY(F)V

    .line 58
    sget v0, Ldef/bae;->cuw:F

    invoke-virtual {p1, v0}, Landroid/view/View;->setCameraDistance(F)V

    return-void
.end method
