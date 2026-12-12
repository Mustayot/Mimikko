.class public Ldef/azv;
.super Ldef/azt;
.source "TransitionEffectCrossFade.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ldef/azt;-><init>()V

    return-void
.end method


# virtual methods
.method public a(FLandroid/view/View;)V
    .locals 2

    .line 8
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 9
    invoke-virtual {p0, p2}, Ldef/azv;->bu(Landroid/view/View;)V

    return-void

    .line 12
    :cond_0
    iget-object v0, p0, Ldef/azv;->cuh:Ldef/azt;

    if-nez v0, :cond_1

    .line 13
    invoke-virtual {p0, p2}, Ldef/azv;->bv(Landroid/view/View;)V

    .line 15
    :cond_1
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    sub-float/2addr v1, p1

    const p1, 0x3f333333    # 0.7f

    mul-float v1, v1, p1

    const p1, 0x3e99999a    # 0.3f

    add-float/2addr v1, p1

    invoke-virtual {p2, v1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public a(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 0

    .line 27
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

.method public amI()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
