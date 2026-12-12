.class Lcom/android/launcher3/ButtonDropTarget$1;
.super Ljava/lang/Object;
.source "ButtonDropTarget.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/ButtonDropTarget;->O(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic sf:Lcom/android/launcher3/ButtonDropTarget;


# direct methods
.method constructor <init>(Lcom/android/launcher3/ButtonDropTarget;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcom/android/launcher3/ButtonDropTarget$1;->sf:Lcom/android/launcher3/ButtonDropTarget;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 178
    iget-object p1, p0, Lcom/android/launcher3/ButtonDropTarget$1;->sf:Lcom/android/launcher3/ButtonDropTarget;

    iget-object p1, p1, Lcom/android/launcher3/ButtonDropTarget;->mDrawable:Landroid/graphics/drawable/Drawable;

    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    iget-object v1, p0, Lcom/android/launcher3/ButtonDropTarget$1;->sf:Lcom/android/launcher3/ButtonDropTarget;

    iget-object v1, v1, Lcom/android/launcher3/ButtonDropTarget;->se:Landroid/graphics/ColorMatrix;

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 179
    iget-object p1, p0, Lcom/android/launcher3/ButtonDropTarget$1;->sf:Lcom/android/launcher3/ButtonDropTarget;

    invoke-virtual {p1}, Lcom/android/launcher3/ButtonDropTarget;->invalidate()V

    return-void
.end method
