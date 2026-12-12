.class public abstract Ldef/bao;
.super Ljava/lang/Object;
.source "BaseTransformer.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$PageTransformer;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected anX()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected anY()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected abstract b(Landroid/view/View;F)V
.end method

.method protected c(Landroid/view/View;F)V
    .locals 4

    .line 53
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    .line 55
    invoke-virtual {p1, v1}, Landroid/view/View;->setRotationX(F)V

    .line 56
    invoke-virtual {p1, v1}, Landroid/view/View;->setRotationY(F)V

    .line 57
    invoke-virtual {p1, v1}, Landroid/view/View;->setRotation(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 58
    invoke-virtual {p1, v2}, Landroid/view/View;->setScaleX(F)V

    .line 59
    invoke-virtual {p1, v2}, Landroid/view/View;->setScaleY(F)V

    .line 60
    invoke-virtual {p1, v1}, Landroid/view/View;->setPivotX(F)V

    .line 61
    invoke-virtual {p1, v1}, Landroid/view/View;->setPivotY(F)V

    .line 62
    invoke-virtual {p1, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 63
    invoke-virtual {p0}, Ldef/bao;->anY()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    neg-float v0, v0

    mul-float v0, v0, p2

    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 65
    invoke-virtual {p0}, Ldef/bao;->anX()Z

    move-result v0

    if-eqz v0, :cond_3

    const/high16 v0, -0x40800000    # -1.0f

    cmpg-float v0, p2, v0

    if-lez v0, :cond_2

    cmpl-float p2, p2, v2

    if-ltz p2, :cond_1

    goto :goto_1

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    .line 66
    :cond_2
    :goto_1
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_2

    .line 68
    :cond_3
    invoke-virtual {p1, v2}, Landroid/view/View;->setAlpha(F)V

    :goto_2
    return-void
.end method

.method protected d(Landroid/view/View;F)V
    .locals 0

    return-void
.end method

.method public transformPage(Landroid/view/View;F)V
    .locals 0

    .line 22
    invoke-virtual {p0, p1, p2}, Ldef/bao;->c(Landroid/view/View;F)V

    .line 23
    invoke-virtual {p0, p1, p2}, Ldef/bao;->b(Landroid/view/View;F)V

    .line 24
    invoke-virtual {p0, p1, p2}, Ldef/bao;->d(Landroid/view/View;F)V

    return-void
.end method
