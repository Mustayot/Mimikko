.class Lcom/android/launcher3/dragndrop/DragLayer$2;
.super Ljava/lang/Object;
.source "DragLayer.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/Rect;Landroid/graphics/Rect;FFFFFILandroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;Ljava/lang/Runnable;ILandroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic VA:F

.field final synthetic VB:F

.field final synthetic VC:F

.field final synthetic VD:F

.field final synthetic VE:F

.field final synthetic VF:F

.field final synthetic VG:F

.field final synthetic VH:Landroid/graphics/Rect;

.field final synthetic VI:Landroid/graphics/Rect;

.field final synthetic Vw:Lcom/android/launcher3/dragndrop/DragLayer;

.field final synthetic Vx:Lcom/android/launcher3/dragndrop/DragView;

.field final synthetic Vy:Landroid/view/animation/Interpolator;

.field final synthetic Vz:Landroid/view/animation/Interpolator;


# direct methods
.method constructor <init>(Lcom/android/launcher3/dragndrop/DragLayer;Lcom/android/launcher3/dragndrop/DragView;Landroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;FFFFFFFLandroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 0

    .line 737
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vw:Lcom/android/launcher3/dragndrop/DragLayer;

    iput-object p2, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vx:Lcom/android/launcher3/dragndrop/DragView;

    iput-object p3, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vy:Landroid/view/animation/Interpolator;

    iput-object p4, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vz:Landroid/view/animation/Interpolator;

    iput p5, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VA:F

    iput p6, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VB:F

    iput p7, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VC:F

    iput p8, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VD:F

    iput p9, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VE:F

    iput p10, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VF:F

    iput p11, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VG:F

    iput-object p12, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VH:Landroid/graphics/Rect;

    iput-object p13, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VI:Landroid/graphics/Rect;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 10

    .line 740
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 741
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vx:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredWidth()I

    move-result v0

    .line 742
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vx:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v1}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredHeight()I

    move-result v1

    .line 744
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vy:Landroid/view/animation/Interpolator;

    if-nez v2, :cond_0

    move v2, p1

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vy:Landroid/view/animation/Interpolator;

    .line 745
    invoke-interface {v2, p1}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v2

    .line 746
    :goto_0
    iget-object v3, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vz:Landroid/view/animation/Interpolator;

    if-nez v3, :cond_1

    move v3, p1

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vz:Landroid/view/animation/Interpolator;

    .line 747
    invoke-interface {v3, p1}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v3

    .line 749
    :goto_1
    iget v4, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VA:F

    iget v5, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VB:F

    mul-float v4, v4, v5

    .line 750
    iget v5, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VC:F

    iget v6, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VB:F

    mul-float v5, v5, v6

    .line 751
    iget v6, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VD:F

    mul-float v6, v6, p1

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v8, v7, p1

    mul-float v9, v4, v8

    add-float/2addr v6, v9

    .line 752
    iget v9, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VE:F

    mul-float v9, v9, p1

    mul-float v8, v8, v5

    add-float/2addr v9, v8

    .line 753
    iget p1, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VF:F

    mul-float p1, p1, v2

    iget v8, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VG:F

    sub-float v2, v7, v2

    mul-float v8, v8, v2

    add-float/2addr p1, v8

    .line 755
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VH:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    sub-float/2addr v4, v7

    int-to-float v0, v0

    mul-float v4, v4, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v4, v0

    add-float/2addr v2, v4

    .line 756
    iget-object v4, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VH:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    sub-float/2addr v5, v7

    int-to-float v1, v1

    mul-float v5, v5, v1

    div-float/2addr v5, v0

    add-float/2addr v4, v5

    .line 758
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VI:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    sub-float/2addr v0, v2

    mul-float v0, v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v2, v0

    float-to-int v0, v2

    .line 759
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->VI:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    sub-float/2addr v1, v4

    mul-float v1, v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v4, v1

    float-to-int v1, v4

    .line 761
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vw:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v2, v2, Lcom/android/launcher3/dragndrop/DragLayer;->mAnchorView:Landroid/view/View;

    if-nez v2, :cond_2

    const/4 v2, 0x0

    goto :goto_2

    :cond_2
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vw:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v2, v2, Lcom/android/launcher3/dragndrop/DragLayer;->mAnchorView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getScaleX()F

    move-result v2

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vw:Lcom/android/launcher3/dragndrop/DragLayer;

    iget v3, v3, Lcom/android/launcher3/dragndrop/DragLayer;->Vj:I

    iget-object v4, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vw:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v4, v4, Lcom/android/launcher3/dragndrop/DragLayer;->mAnchorView:Landroid/view/View;

    .line 762
    invoke-virtual {v4}, Landroid/view/View;->getScrollX()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    mul-float v2, v2, v3

    float-to-int v2, v2

    .line 764
    :goto_2
    iget-object v3, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vw:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v3, v3, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v3}, Lcom/android/launcher3/dragndrop/DragView;->getScrollX()I

    move-result v3

    sub-int/2addr v0, v3

    add-int/2addr v0, v2

    .line 765
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vw:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v2, v2, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v2}, Lcom/android/launcher3/dragndrop/DragView;->getScrollY()I

    move-result v2

    sub-int/2addr v1, v2

    .line 767
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vw:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v2, v2, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    int-to-float v0, v0

    invoke-virtual {v2, v0}, Lcom/android/launcher3/dragndrop/DragView;->setTranslationX(F)V

    .line 768
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vw:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v0, v0, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragView;->setTranslationY(F)V

    .line 769
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vw:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v0, v0, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v0, v6}, Lcom/android/launcher3/dragndrop/DragView;->setScaleX(F)V

    .line 770
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vw:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v0, v0, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v0, v9}, Lcom/android/launcher3/dragndrop/DragView;->setScaleY(F)V

    .line 771
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer$2;->Vw:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v0, v0, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/DragView;->setAlpha(F)V

    return-void
.end method
