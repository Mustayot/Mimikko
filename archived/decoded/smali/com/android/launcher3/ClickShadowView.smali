.class public Lcom/android/launcher3/ClickShadowView;
.super Landroid/view/View;
.source "ClickShadowView.java"


# static fields
.field private static final uF:I = 0x3

.field private static final uG:I = 0x1e

.field private static final uH:I = 0x3c


# instance fields
.field private mBitmap:Landroid/graphics/Bitmap;

.field private final mPaint:Landroid/graphics/Paint;

.field private final uI:F
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private final uJ:F
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 45
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 46
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/launcher3/ClickShadowView;->mPaint:Landroid/graphics/Paint;

    .line 47
    iget-object p1, p0, Lcom/android/launcher3/ClickShadowView;->mPaint:Landroid/graphics/Paint;

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 49
    invoke-virtual {p0}, Lcom/android/launcher3/ClickShadowView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$g;->blur_size_click_shadow:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/ClickShadowView;->uJ:F

    .line 50
    invoke-virtual {p0}, Lcom/android/launcher3/ClickShadowView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$g;->click_shadow_high_shift:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/ClickShadowView;->uI:F

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/BubbleTextView;Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 9

    .line 96
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getLeft()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getLeft()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/launcher3/ClickShadowView;->getLeft()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    .line 97
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getTop()I

    move-result v1

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getTop()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/android/launcher3/ClickShadowView;->getTop()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    .line 98
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getRight()I

    move-result v2

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getLeft()I

    move-result v3

    sub-int/2addr v2, v3

    .line 99
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getBottom()I

    move-result v3

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getTop()I

    move-result v4

    sub-int/2addr v3, v4

    .line 100
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getCompoundPaddingRight()I

    move-result v4

    sub-int v4, v2, v4

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getCompoundPaddingLeft()I

    move-result v5

    sub-int/2addr v4, v5

    .line 101
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    if-eqz p3, :cond_0

    const/4 v6, 0x2

    .line 105
    new-array v6, v6, [I

    fill-array-data v6, :array_0

    .line 106
    invoke-virtual {p0}, Lcom/android/launcher3/ClickShadowView;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    const/4 v8, 0x0

    invoke-static {p3, v7, v6, v8}, Lcom/android/launcher3/bf;->a(Landroid/view/View;Landroid/view/View;[IZ)F

    .line 108
    aget p3, v6, v8

    int-to-float p3, p3

    sub-float/2addr p3, v0

    iget v7, p0, Lcom/android/launcher3/ClickShadowView;->uJ:F

    sub-float/2addr p3, v7

    const/4 v7, 0x0

    invoke-static {v7, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    float-to-int p3, p3

    const/4 v8, 0x1

    .line 109
    aget v6, v6, v8

    int-to-float v6, v6

    sub-float/2addr v6, v1

    iget v8, p0, Lcom/android/launcher3/ClickShadowView;->uJ:F

    sub-float/2addr v6, v8

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    float-to-int v6, v6

    .line 110
    new-instance v7, Landroid/graphics/Rect;

    add-int v8, p3, v2

    add-int/2addr v3, v6

    invoke-direct {v7, p3, v6, v8, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0, v7}, Lcom/android/launcher3/ClickShadowView;->setClipBounds(Landroid/graphics/Rect;)V

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 113
    invoke-virtual {p0, p3}, Lcom/android/launcher3/ClickShadowView;->setClipBounds(Landroid/graphics/Rect;)V

    .line 117
    :goto_0
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getTranslationX()F

    move-result p3

    add-float/2addr v0, p3

    .line 118
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getCompoundPaddingLeft()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getScaleX()F

    move-result v3

    mul-float p3, p3, v3

    add-float/2addr v0, p3

    int-to-float p3, v4

    sub-float/2addr p3, v5

    .line 119
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getScaleX()F

    move-result v3

    mul-float p3, p3, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr p3, v3

    add-float/2addr v0, p3

    int-to-float p3, v2

    .line 120
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getScaleX()F

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v2, v4, v2

    mul-float p3, p3, v2

    div-float/2addr p3, v3

    add-float/2addr v0, p3

    iget p3, p0, Lcom/android/launcher3/ClickShadowView;->uJ:F

    sub-float/2addr v0, p3

    .line 116
    invoke-virtual {p0, v0}, Lcom/android/launcher3/ClickShadowView;->setTranslationX(F)V

    .line 124
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getTranslationY()F

    move-result p2

    add-float/2addr v1, p2

    .line 125
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getPaddingTop()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getScaleY()F

    move-result p3

    mul-float p2, p2, p3

    add-float/2addr v1, p2

    .line 126
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getHeight()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getScaleY()F

    move-result p1

    sub-float/2addr v4, p1

    mul-float p2, p2, v4

    div-float/2addr p2, v3

    add-float/2addr v1, p2

    iget p1, p0, Lcom/android/launcher3/ClickShadowView;->uJ:F

    sub-float/2addr v1, p1

    .line 123
    invoke-virtual {p0, v1}, Lcom/android/launcher3/ClickShadowView;->setTranslationY(F)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public c(Landroid/graphics/Bitmap;)Z
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/android/launcher3/ClickShadowView;->mBitmap:Landroid/graphics/Bitmap;

    if-eq p1, v0, :cond_0

    .line 66
    iput-object p1, p0, Lcom/android/launcher3/ClickShadowView;->mBitmap:Landroid/graphics/Bitmap;

    .line 67
    invoke-virtual {p0}, Lcom/android/launcher3/ClickShadowView;->invalidate()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getExtraSize()I
    .locals 2

    .line 57
    iget v0, p0, Lcom/android/launcher3/ClickShadowView;->uJ:F

    const/high16 v1, 0x40400000    # 3.0f

    mul-float v0, v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public hQ()V
    .locals 3

    const/4 v0, 0x0

    .line 84
    invoke-virtual {p0, v0}, Lcom/android/launcher3/ClickShadowView;->setAlpha(F)V

    .line 85
    invoke-virtual {p0}, Lcom/android/launcher3/ClickShadowView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    .line 86
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Lcom/android/launcher3/n;->CLICK_FEEDBACK_INTERPOLATOR:Landroid/animation/TimeInterpolator;

    .line 87
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 88
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 75
    iget-object v0, p0, Lcom/android/launcher3/ClickShadowView;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 76
    iget-object v0, p0, Lcom/android/launcher3/ClickShadowView;->mPaint:Landroid/graphics/Paint;

    const/16 v1, 0x1e

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 77
    iget-object v0, p0, Lcom/android/launcher3/ClickShadowView;->mBitmap:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/android/launcher3/ClickShadowView;->mPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 78
    iget-object v0, p0, Lcom/android/launcher3/ClickShadowView;->mPaint:Landroid/graphics/Paint;

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 79
    iget-object v0, p0, Lcom/android/launcher3/ClickShadowView;->mBitmap:Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/android/launcher3/ClickShadowView;->uI:F

    iget-object v3, p0, Lcom/android/launcher3/ClickShadowView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method
