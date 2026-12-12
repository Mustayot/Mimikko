.class Lcom/android/launcher3/CellLayout$d$1;
.super Ljava/lang/Object;
.source "CellLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/CellLayout$d;->hK()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic um:Lcom/android/launcher3/CellLayout$d;


# direct methods
.method constructor <init>(Lcom/android/launcher3/CellLayout$d;)V
    .locals 0

    .line 2210
    iput-object p1, p0, Lcom/android/launcher3/CellLayout$d$1;->um:Lcom/android/launcher3/CellLayout$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 5

    .line 2213
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 2214
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$d$1;->um:Lcom/android/launcher3/CellLayout$d;

    iget v0, v0, Lcom/android/launcher3/CellLayout$d;->mode:I

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/CellLayout$d$1;->um:Lcom/android/launcher3/CellLayout$d;

    iget-boolean v0, v0, Lcom/android/launcher3/CellLayout$d;->uf:Z

    if-eqz v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    move v0, p1

    .line 2215
    :goto_0
    iget-object v2, p0, Lcom/android/launcher3/CellLayout$d$1;->um:Lcom/android/launcher3/CellLayout$d;

    iget v2, v2, Lcom/android/launcher3/CellLayout$d;->tZ:F

    mul-float v2, v2, v0

    sub-float v3, v1, v0

    iget-object v4, p0, Lcom/android/launcher3/CellLayout$d$1;->um:Lcom/android/launcher3/CellLayout$d;

    iget v4, v4, Lcom/android/launcher3/CellLayout$d;->ub:F

    mul-float v4, v4, v3

    add-float/2addr v2, v4

    .line 2216
    iget-object v4, p0, Lcom/android/launcher3/CellLayout$d$1;->um:Lcom/android/launcher3/CellLayout$d;

    iget v4, v4, Lcom/android/launcher3/CellLayout$d;->ua:F

    mul-float v0, v0, v4

    iget-object v4, p0, Lcom/android/launcher3/CellLayout$d$1;->um:Lcom/android/launcher3/CellLayout$d;

    iget v4, v4, Lcom/android/launcher3/CellLayout$d;->uc:F

    mul-float v3, v3, v4

    add-float/2addr v0, v3

    .line 2217
    iget-object v3, p0, Lcom/android/launcher3/CellLayout$d$1;->um:Lcom/android/launcher3/CellLayout$d;

    iget-object v3, v3, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->setTranslationX(F)V

    .line 2218
    iget-object v2, p0, Lcom/android/launcher3/CellLayout$d$1;->um:Lcom/android/launcher3/CellLayout$d;

    iget-object v2, v2, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 2219
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$d$1;->um:Lcom/android/launcher3/CellLayout$d;

    iget v0, v0, Lcom/android/launcher3/CellLayout$d;->ud:F

    mul-float v0, v0, p1

    sub-float/2addr v1, p1

    iget-object p1, p0, Lcom/android/launcher3/CellLayout$d$1;->um:Lcom/android/launcher3/CellLayout$d;

    iget p1, p1, Lcom/android/launcher3/CellLayout$d;->ue:F

    mul-float v1, v1, p1

    add-float/2addr v0, v1

    .line 2220
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$d$1;->um:Lcom/android/launcher3/CellLayout$d;

    iget-object p1, p1, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    .line 2221
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$d$1;->um:Lcom/android/launcher3/CellLayout$d;

    iget-object p1, p1, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method
