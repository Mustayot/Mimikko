.class Lcom/android/launcher3/CellLayout$1;
.super Ljava/lang/Object;
.source "CellLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/CellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic tx:Lcom/android/launcher3/x;

.field final synthetic ty:I

.field final synthetic tz:Lcom/android/launcher3/CellLayout;


# direct methods
.method constructor <init>(Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/x;I)V
    .locals 0

    .line 273
    iput-object p1, p0, Lcom/android/launcher3/CellLayout$1;->tz:Lcom/android/launcher3/CellLayout;

    iput-object p2, p0, Lcom/android/launcher3/CellLayout$1;->tx:Lcom/android/launcher3/x;

    iput p3, p0, Lcom/android/launcher3/CellLayout$1;->ty:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 275
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$1;->tx:Lcom/android/launcher3/x;

    invoke-virtual {v0}, Lcom/android/launcher3/x;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 286
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    goto :goto_0

    .line 288
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$1;->tz:Lcom/android/launcher3/CellLayout;

    iget-object v0, v0, Lcom/android/launcher3/CellLayout;->sJ:[F

    iget v1, p0, Lcom/android/launcher3/CellLayout$1;->ty:I

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    aput p1, v0, v1

    .line 289
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$1;->tz:Lcom/android/launcher3/CellLayout;

    iget-object v0, p0, Lcom/android/launcher3/CellLayout$1;->tz:Lcom/android/launcher3/CellLayout;

    iget-object v0, v0, Lcom/android/launcher3/CellLayout;->sI:[Landroid/graphics/Rect;

    iget v1, p0, Lcom/android/launcher3/CellLayout$1;->ty:I

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/CellLayout;->invalidate(Landroid/graphics/Rect;)V

    :goto_0
    return-void
.end method
