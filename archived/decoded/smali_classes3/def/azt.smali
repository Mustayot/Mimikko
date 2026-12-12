.class public abstract Ldef/azt;
.super Ljava/lang/Object;
.source "TransitionEffect.java"


# instance fields
.field public cuh:Ldef/azt;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 7
    iput-object v0, p0, Ldef/azt;->cuh:Ldef/azt;

    return-void
.end method


# virtual methods
.method public abstract a(FLandroid/view/View;)V
.end method

.method public abstract a(Landroid/view/View;Landroid/view/ViewGroup;)V
.end method

.method public abstract amG()F
.end method

.method public abstract amH()I
.end method

.method public amI()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected bu(Landroid/view/View;)V
    .locals 1

    .line 18
    iget-object v0, p0, Ldef/azt;->cuh:Ldef/azt;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/azt;->cuh:Ldef/azt;

    if-ne v0, p0, :cond_0

    goto :goto_0

    .line 21
    :cond_0
    iget-object v0, p0, Ldef/azt;->cuh:Ldef/azt;

    invoke-virtual {v0, p1}, Ldef/azt;->bu(Landroid/view/View;)V

    goto :goto_1

    .line 19
    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Ldef/azt;->bv(Landroid/view/View;)V

    :goto_1
    return-void
.end method

.method protected bv(Landroid/view/View;)V
    .locals 2

    const/4 v0, 0x0

    .line 26
    invoke-virtual {p1, v0}, Landroid/view/View;->setPivotX(F)V

    .line 27
    invoke-virtual {p1, v0}, Landroid/view/View;->setPivotY(F)V

    .line 28
    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 29
    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 30
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleX(F)V

    .line 31
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleY(F)V

    .line 32
    invoke-virtual {p1, v0}, Landroid/view/View;->setRotation(F)V

    .line 33
    invoke-virtual {p1, v0}, Landroid/view/View;->setRotationX(F)V

    .line 34
    invoke-virtual {p1, v0}, Landroid/view/View;->setRotationY(F)V

    .line 35
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method
