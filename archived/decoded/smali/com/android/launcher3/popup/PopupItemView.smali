.class public abstract Lcom/android/launcher3/popup/PopupItemView;
.super Landroid/widget/FrameLayout;
.source "PopupItemView.java"


# instance fields
.field protected Rq:I

.field protected final ahP:Landroid/graphics/Rect;

.field protected ahQ:Landroid/view/View;

.field private final ahR:Landroid/graphics/Paint;

.field private ahS:Landroid/graphics/Bitmap;

.field protected final mIsRtl:Z

.field private final mMatrix:Landroid/graphics/Matrix;

.field private final mTempRectF:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 57
    invoke-direct {p0, p1, v0, v1}, Lcom/android/launcher3/popup/PopupItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 61
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/popup/PopupItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 6

    .line 65
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 51
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x5

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/launcher3/popup/PopupItemView;->ahR:Landroid/graphics/Paint;

    .line 52
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/popup/PopupItemView;->mMatrix:Landroid/graphics/Matrix;

    .line 54
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/popup/PopupItemView;->mTempRectF:Landroid/graphics/RectF;

    .line 67
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/popup/PopupItemView;->ahP:Landroid/graphics/Rect;

    .line 70
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupItemView;->getBackgroundRadius()F

    move-result p1

    float-to-int p1, p1

    .line 71
    sget-object p2, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p1, p2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/popup/PopupItemView;->ahS:Landroid/graphics/Bitmap;

    .line 72
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    .line 73
    iget-object p2, p0, Lcom/android/launcher3/popup/PopupItemView;->ahS:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 74
    new-instance v1, Landroid/graphics/RectF;

    mul-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    const/4 p2, 0x0

    invoke-direct {v1, p2, p2, p1, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 75
    iget-object v5, p0, Lcom/android/launcher3/popup/PopupItemView;->ahR:Landroid/graphics/Paint;

    const/high16 v2, 0x43340000    # 180.0f

    const/high16 v3, 0x42b40000    # 90.0f

    const/4 v4, 0x1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 76
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupItemView;->ahR:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffXfermode;

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 78
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupItemView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/launcher3/popup/PopupItemView;->mIsRtl:Z

    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 95
    iget v0, p0, Lcom/android/launcher3/popup/PopupItemView;->Rq:I

    if-nez v0, :cond_0

    .line 96
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void

    .line 100
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupItemView;->mTempRectF:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupItemView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupItemView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 101
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupItemView;->mTempRectF:Landroid/graphics/RectF;

    const/4 v1, 0x0

    const/16 v2, 0x1f

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;I)I

    move-result v0

    .line 102
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 105
    iget-object v1, p0, Lcom/android/launcher3/popup/PopupItemView;->ahS:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 106
    iget-object v2, p0, Lcom/android/launcher3/popup/PopupItemView;->ahS:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v4, v1

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    .line 107
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-float v6, v2

    div-float/2addr v6, v5

    .line 108
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 109
    iget v6, p0, Lcom/android/launcher3/popup/PopupItemView;->Rq:I

    and-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_1

    .line 111
    iget-object v6, p0, Lcom/android/launcher3/popup/PopupItemView;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v6}, Landroid/graphics/Matrix;->reset()V

    .line 112
    iget-object v6, p0, Lcom/android/launcher3/popup/PopupItemView;->ahS:Landroid/graphics/Bitmap;

    iget-object v7, p0, Lcom/android/launcher3/popup/PopupItemView;->mMatrix:Landroid/graphics/Matrix;

    iget-object v8, p0, Lcom/android/launcher3/popup/PopupItemView;->ahR:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 114
    iget-object v6, p0, Lcom/android/launcher3/popup/PopupItemView;->mMatrix:Landroid/graphics/Matrix;

    const/high16 v7, 0x42b40000    # 90.0f

    int-to-float v8, v4

    int-to-float v9, v5

    invoke-virtual {v6, v7, v8, v9}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 115
    iget-object v6, p0, Lcom/android/launcher3/popup/PopupItemView;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v7

    sub-int/2addr v7, v1

    int-to-float v7, v7

    invoke-virtual {v6, v7, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 116
    iget-object v6, p0, Lcom/android/launcher3/popup/PopupItemView;->ahS:Landroid/graphics/Bitmap;

    iget-object v7, p0, Lcom/android/launcher3/popup/PopupItemView;->mMatrix:Landroid/graphics/Matrix;

    iget-object v8, p0, Lcom/android/launcher3/popup/PopupItemView;->ahR:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 118
    :cond_1
    iget v6, p0, Lcom/android/launcher3/popup/PopupItemView;->Rq:I

    and-int/lit8 v6, v6, 0x2

    if-eqz v6, :cond_2

    .line 120
    iget-object v6, p0, Lcom/android/launcher3/popup/PopupItemView;->mMatrix:Landroid/graphics/Matrix;

    const/high16 v7, 0x43340000    # 180.0f

    int-to-float v4, v4

    int-to-float v5, v5

    invoke-virtual {v6, v7, v4, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 121
    iget-object v6, p0, Lcom/android/launcher3/popup/PopupItemView;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v7

    sub-int/2addr v7, v1

    int-to-float v1, v7

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v7

    sub-int/2addr v7, v2

    int-to-float v7, v7

    invoke-virtual {v6, v1, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 122
    iget-object v1, p0, Lcom/android/launcher3/popup/PopupItemView;->ahS:Landroid/graphics/Bitmap;

    iget-object v6, p0, Lcom/android/launcher3/popup/PopupItemView;->mMatrix:Landroid/graphics/Matrix;

    iget-object v7, p0, Lcom/android/launcher3/popup/PopupItemView;->ahR:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v6, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 124
    iget-object v1, p0, Lcom/android/launcher3/popup/PopupItemView;->mMatrix:Landroid/graphics/Matrix;

    const/high16 v6, 0x43870000    # 270.0f

    invoke-virtual {v1, v6, v4, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 125
    iget-object v1, p0, Lcom/android/launcher3/popup/PopupItemView;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v4

    sub-int/2addr v4, v2

    int-to-float v2, v4

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 126
    iget-object v1, p0, Lcom/android/launcher3/popup/PopupItemView;->ahS:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/android/launcher3/popup/PopupItemView;->mMatrix:Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/android/launcher3/popup/PopupItemView;->ahR:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 129
    :cond_2
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method protected getBackgroundRadius()F
    .locals 2

    .line 147
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupItemView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$g;->bg_round_rect_radius:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 83
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 84
    sget v0, Lcom/android/launcher3/ba$j;->popup_item_icon:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/popup/PopupItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/popup/PopupItemView;->ahQ:Landroid/view/View;

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 89
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 90
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupItemView;->ahP:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupItemView;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupItemView;->getMeasuredHeight()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, p2, v0}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method public setBackgroundWithCorners(II)V
    .locals 4

    .line 137
    iput p2, p0, Lcom/android/launcher3/popup/PopupItemView;->Rq:I

    and-int/lit8 v0, p2, 0x1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 138
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupItemView;->getBackgroundRadius()F

    move-result v0

    :goto_0
    const/4 v2, 0x2

    and-int/2addr p2, v2

    if-nez p2, :cond_1

    goto :goto_1

    .line 139
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupItemView;->getBackgroundRadius()F

    move-result v1

    :goto_1
    const/16 p2, 0x8

    .line 140
    new-array p2, p2, [F

    const/4 v3, 0x0

    aput v0, p2, v3

    const/4 v3, 0x1

    aput v0, p2, v3

    aput v0, p2, v2

    const/4 v2, 0x3

    aput v0, p2, v2

    const/4 v0, 0x4

    aput v1, p2, v0

    const/4 v0, 0x5

    aput v1, p2, v0

    const/4 v0, 0x6

    aput v1, p2, v0

    const/4 v0, 0x7

    aput v1, p2, v0

    .line 141
    new-instance v0, Landroid/graphics/drawable/ShapeDrawable;

    new-instance v1, Landroid/graphics/drawable/shapes/RoundRectShape;

    const/4 v2, 0x0

    invoke-direct {v1, p2, v2, v2}, Landroid/graphics/drawable/shapes/RoundRectShape;-><init>([FLandroid/graphics/RectF;[F)V

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ShapeDrawable;-><init>(Landroid/graphics/drawable/shapes/Shape;)V

    .line 142
    invoke-virtual {v0}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    invoke-virtual {p0, v0}, Lcom/android/launcher3/popup/PopupItemView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
