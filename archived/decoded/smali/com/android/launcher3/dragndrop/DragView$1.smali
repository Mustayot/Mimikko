.class Lcom/android/launcher3/dragndrop/DragView$1;
.super Ljava/lang/Object;
.source "DragView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/dragndrop/DragView;-><init>(Lcom/android/launcher3/Launcher;Landroid/graphics/Bitmap;IIFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Wr:F

.field final synthetic Ws:F

.field final synthetic Wt:Lcom/android/launcher3/dragndrop/DragView;


# direct methods
.method constructor <init>(Lcom/android/launcher3/dragndrop/DragView;FF)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView$1;->Wt:Lcom/android/launcher3/dragndrop/DragView;

    iput p2, p0, Lcom/android/launcher3/dragndrop/DragView$1;->Wr:F

    iput p3, p0, Lcom/android/launcher3/dragndrop/DragView$1;->Ws:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 5

    .line 151
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 153
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView$1;->Wt:Lcom/android/launcher3/dragndrop/DragView;

    iget v2, p0, Lcom/android/launcher3/dragndrop/DragView$1;->Wr:F

    iget v3, p0, Lcom/android/launcher3/dragndrop/DragView$1;->Ws:F

    iget v4, p0, Lcom/android/launcher3/dragndrop/DragView$1;->Wr:F

    sub-float/2addr v3, v4

    mul-float v3, v3, v0

    add-float/2addr v2, v3

    invoke-virtual {v1, v2}, Lcom/android/launcher3/dragndrop/DragView;->setScaleX(F)V

    .line 154
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView$1;->Wt:Lcom/android/launcher3/dragndrop/DragView;

    iget v2, p0, Lcom/android/launcher3/dragndrop/DragView$1;->Wr:F

    iget v3, p0, Lcom/android/launcher3/dragndrop/DragView$1;->Ws:F

    iget v4, p0, Lcom/android/launcher3/dragndrop/DragView$1;->Wr:F

    sub-float/2addr v3, v4

    mul-float v3, v3, v0

    add-float/2addr v2, v3

    invoke-virtual {v1, v2}, Lcom/android/launcher3/dragndrop/DragView;->setScaleY(F)V

    .line 155
    sget v1, Lcom/android/launcher3/dragndrop/DragView;->VS:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_0

    .line 156
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView$1;->Wt:Lcom/android/launcher3/dragndrop/DragView;

    sget v3, Lcom/android/launcher3/dragndrop/DragView;->VS:F

    mul-float v3, v3, v0

    sub-float/2addr v2, v0

    add-float/2addr v3, v2

    invoke-virtual {v1, v3}, Lcom/android/launcher3/dragndrop/DragView;->setAlpha(F)V

    .line 159
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView$1;->Wt:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_1

    .line 160
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_1
    return-void
.end method
