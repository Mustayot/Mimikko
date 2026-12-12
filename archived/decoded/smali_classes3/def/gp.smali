.class public abstract Ldef/gp;
.super Landroid/view/ViewOutlineProvider;
.source "RevealOutlineAnimation.java"


# instance fields
.field protected Rh:Landroid/graphics/Rect;

.field protected Ri:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    .line 23
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ldef/gp;->Rh:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method public H(Landroid/view/View;)Landroid/animation/ValueAnimator;
    .locals 1

    const/4 v0, 0x0

    .line 32
    invoke-virtual {p0, p1, v0}, Ldef/gp;->b(Landroid/view/View;Z)Landroid/animation/ValueAnimator;

    move-result-object p1

    return-object p1
.end method

.method public b(Landroid/view/View;Z)Landroid/animation/ValueAnimator;
    .locals 2

    const/4 v0, 0x2

    if-eqz p2, :cond_0

    .line 36
    new-array p2, v0, [F

    fill-array-data p2, :array_0

    .line 37
    :goto_0
    invoke-static {p2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    goto :goto_1

    :cond_0
    new-array p2, v0, [F

    fill-array-data p2, :array_1

    goto :goto_0

    .line 38
    :goto_1
    invoke-virtual {p1}, Landroid/view/View;->getElevation()F

    move-result v0

    .line 40
    new-instance v1, Ldef/gp$1;

    invoke-direct {v1, p0, p1, v0}, Ldef/gp$1;-><init>(Ldef/gp;Landroid/view/View;F)V

    invoke-virtual {p2, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 68
    new-instance v0, Ldef/gp$2;

    invoke-direct {v0, p0, p1}, Ldef/gp$2;-><init>(Ldef/gp;Landroid/view/View;)V

    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-object p2

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 1

    .line 84
    iget-object p1, p0, Ldef/gp;->Rh:Landroid/graphics/Rect;

    iget v0, p0, Ldef/gp;->Ri:F

    invoke-virtual {p2, p1, v0}, Landroid/graphics/Outline;->setRoundRect(Landroid/graphics/Rect;F)V

    return-void
.end method

.method public getRadius()F
    .locals 1

    .line 88
    iget v0, p0, Ldef/gp;->Ri:F

    return v0
.end method

.method abstract oB()Z
.end method

.method abstract setProgress(F)V
.end method
