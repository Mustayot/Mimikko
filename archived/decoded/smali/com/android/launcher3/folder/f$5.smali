.class Lcom/android/launcher3/folder/f$5;
.super Ljava/lang/Object;
.source "PreviewBackground.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/f;->a(FFLjava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aaZ:Lcom/android/launcher3/folder/f;

.field final synthetic aal:F

.field final synthetic aba:F

.field final synthetic abb:F

.field final synthetic abc:F


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/f;FFFF)V
    .locals 0

    .line 428
    iput-object p1, p0, Lcom/android/launcher3/folder/f$5;->aaZ:Lcom/android/launcher3/folder/f;

    iput p2, p0, Lcom/android/launcher3/folder/f$5;->aba:F

    iput p3, p0, Lcom/android/launcher3/folder/f$5;->aal:F

    iput p4, p0, Lcom/android/launcher3/folder/f$5;->abb:F

    iput p5, p0, Lcom/android/launcher3/folder/f$5;->abc:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 431
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    .line 432
    iget-object v0, p0, Lcom/android/launcher3/folder/f$5;->aaZ:Lcom/android/launcher3/folder/f;

    iget v1, p0, Lcom/android/launcher3/folder/f$5;->aba:F

    mul-float v1, v1, p1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p1

    iget v3, p0, Lcom/android/launcher3/folder/f$5;->aal:F

    mul-float v3, v3, v2

    add-float/2addr v1, v3

    iput v1, v0, Lcom/android/launcher3/folder/f;->mScale:F

    .line 433
    iget-object v0, p0, Lcom/android/launcher3/folder/f$5;->aaZ:Lcom/android/launcher3/folder/f;

    iget v1, p0, Lcom/android/launcher3/folder/f$5;->abb:F

    mul-float p1, p1, v1

    iget v1, p0, Lcom/android/launcher3/folder/f$5;->abc:F

    mul-float v2, v2, v1

    add-float/2addr p1, v2

    invoke-static {v0, p1}, Lcom/android/launcher3/folder/f;->a(Lcom/android/launcher3/folder/f;F)F

    .line 434
    iget-object p1, p0, Lcom/android/launcher3/folder/f$5;->aaZ:Lcom/android/launcher3/folder/f;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/f;->invalidate()V

    return-void
.end method
