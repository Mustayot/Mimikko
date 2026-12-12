.class Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;
.super Landroid/widget/LinearLayout;
.source "MTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "e"
.end annotation


# instance fields
.field private abj:Landroid/graphics/RectF;

.field private final cUA:Landroid/graphics/Paint;

.field cUB:I

.field cUC:F

.field private cUD:I

.field private cUE:I

.field private cUF:Landroid/animation/ValueAnimator;

.field final synthetic cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

.field private cUz:I

.field private mLayoutDirection:I


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;Landroid/content/Context;)V
    .locals 0

    .line 1812
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    .line 1813
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1800
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->abj:Landroid/graphics/RectF;

    const/4 p1, -0x1

    .line 1802
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUB:I

    .line 1805
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->mLayoutDirection:I

    .line 1807
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUD:I

    .line 1808
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUE:I

    const/4 p1, 0x0

    .line 1814
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->setWillNotDraw(Z)V

    .line 1815
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUA:Landroid/graphics/Paint;

    .line 1816
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUA:Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method

.method private updateIndicatorPosition()V
    .locals 6

    .line 1947
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUB:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1950
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_0

    .line 1951
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    .line 1952
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    .line 1954
    iget v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUC:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    iget v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUB:I

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_1

    .line 1956
    iget v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUB:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1957
    iget v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUC:F

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v4

    int-to-float v4, v4

    mul-float v3, v3, v4

    iget v4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUC:F

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v4, v5, v4

    int-to-float v1, v1

    mul-float v4, v4, v1

    add-float/2addr v3, v4

    float-to-int v1, v3

    .line 1959
    iget v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUC:F

    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v2

    int-to-float v2, v2

    mul-float v3, v3, v2

    iget v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUC:F

    sub-float/2addr v5, v2

    int-to-float v0, v0

    mul-float v5, v5, v0

    add-float/2addr v3, v5

    float-to-int v0, v3

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    const/4 v0, -0x1

    .line 1966
    :cond_1
    :goto_0
    invoke-virtual {p0, v1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->setIndicatorPosition(II)V

    return-void
.end method


# virtual methods
.method animateIndicatorToPosition(II)V
    .locals 9

    .line 1979
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUF:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUF:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1980
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUF:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1983
    :cond_0
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1986
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_2

    .line 1989
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->updateIndicatorPosition()V

    return-void

    .line 1993
    :cond_2
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v6

    .line 1994
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v8

    .line 1998
    iget v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUB:I

    sub-int v2, p1, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-gt v2, v1, :cond_3

    .line 2000
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUD:I

    .line 2001
    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUE:I

    move v5, v0

    move v7, v1

    goto :goto_4

    .line 2004
    :cond_3
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    const/16 v2, 0x18

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->dpToPx(I)I

    move-result v1

    .line 2005
    iget v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUB:I

    if-ge p1, v2, :cond_5

    if-eqz v0, :cond_4

    sub-int v0, v6, v1

    :goto_1
    move v5, v0

    :goto_2
    move v7, v5

    goto :goto_4

    :cond_4
    add-int/2addr v1, v8

    :goto_3
    move v5, v1

    goto :goto_2

    :cond_5
    if-eqz v0, :cond_6

    add-int/2addr v1, v8

    goto :goto_3

    :cond_6
    sub-int v0, v6, v1

    goto :goto_1

    :goto_4
    if-ne v5, v6, :cond_7

    if-eq v7, v8, :cond_8

    .line 2023
    :cond_7
    new-instance v0, Landroid/animation/ValueAnimator;

    invoke-direct {v0}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUF:Landroid/animation/ValueAnimator;

    .line 2024
    sget-object v1, Ldef/bgn;->cSQ:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-long v1, p2

    .line 2025
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    const/4 p2, 0x2

    .line 2026
    new-array p2, p2, [F

    fill-array-data p2, :array_0

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 2027
    new-instance p2, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$1;

    move-object v3, p2

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$1;-><init>(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;IIII)V

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2036
    new-instance p2, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$2;

    invoke-direct {p2, p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$2;-><init>(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;I)V

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 2043
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_8
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method childrenNeedLayout()Z
    .locals 4

    .line 1834
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 1835
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 1836
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    if-gtz v3, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 2049
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->draw(Landroid/graphics/Canvas;)V

    .line 2052
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUD:I

    if-ltz v0, :cond_1

    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUE:I

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUD:I

    if-le v0, v1, :cond_1

    .line 2053
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;)I

    move-result v0

    .line 2054
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->b(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;)I

    move-result v1

    if-lez v1, :cond_0

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUE:I

    iget v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUD:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->b(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;)I

    move-result v2

    if-le v1, v2, :cond_0

    .line 2055
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUE:I

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUD:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->b(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;)I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    .line 2057
    :cond_0
    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUz:I

    div-int/lit8 v1, v1, 0x2

    .line 2058
    iget-object v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->abj:Landroid/graphics/RectF;

    iget v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUD:I

    add-int/2addr v3, v0

    int-to-float v3, v3

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getHeight()I

    move-result v4

    iget v5, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUz:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    iget v5, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUE:I

    sub-int/2addr v5, v0

    int-to-float v0, v5

    .line 2059
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getHeight()I

    move-result v5

    int-to-float v5, v5

    .line 2058
    invoke-virtual {v2, v3, v4, v0, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2060
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->abj:Landroid/graphics/RectF;

    int-to-float v1, v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUA:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method getIndicatorPosition()F
    .locals 2

    .line 1854
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUB:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUC:F

    add-float/2addr v0, v1

    return v0
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 1931
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 1933
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUF:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUF:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1936
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUF:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1937
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUF:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide p1

    .line 1938
    iget p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUB:I

    const/high16 p4, 0x3f800000    # 1.0f

    iget-object p5, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUF:Landroid/animation/ValueAnimator;

    .line 1939
    invoke-virtual {p5}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p5

    sub-float/2addr p4, p5

    long-to-float p1, p1

    mul-float p4, p4, p1

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 1938
    invoke-virtual {p0, p3, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->animateIndicatorToPosition(II)V

    goto :goto_0

    .line 1942
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->updateIndicatorPosition()V

    :goto_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 8

    .line 1874
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 1876
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    if-eq v0, v1, :cond_0

    return-void

    .line 1882
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    iget v0, v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    iget v0, v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUl:I

    if-ne v0, v1, :cond_8

    .line 1883
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildCount()I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v3, v0, :cond_2

    .line 1888
    invoke-virtual {p0, v3}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 1889
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_1

    .line 1890
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-gtz v4, :cond_3

    return-void

    .line 1899
    :cond_3
    iget-object v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->dpToPx(I)I

    move-result v3

    mul-int v5, v4, v0

    .line 1902
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getMeasuredWidth()I

    move-result v6

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v6, v3

    if-gt v5, v6, :cond_7

    const/4 v3, 0x0

    :goto_1
    if-ge v2, v0, :cond_6

    .line 1907
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 1908
    iget v6, v5, Landroid/widget/LinearLayout$LayoutParams;->width:I

    const/4 v7, 0x0

    if-ne v6, v4, :cond_4

    iget v6, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    cmpl-float v6, v6, v7

    if-eqz v6, :cond_5

    .line 1909
    :cond_4
    iput v4, v5, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 1910
    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/4 v3, 0x1

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    move v1, v3

    goto :goto_2

    .line 1917
    :cond_7
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    iput v2, v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUl:I

    .line 1918
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->updateTabViews(Z)V

    :goto_2
    if-eqz v1, :cond_8

    .line 1924
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    :cond_8
    return-void
.end method

.method public onRtlPropertiesChanged(I)V
    .locals 2

    .line 1859
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onRtlPropertiesChanged(I)V

    .line 1863
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    .line 1865
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->mLayoutDirection:I

    if-eq v0, p1, :cond_0

    .line 1866
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->requestLayout()V

    .line 1867
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->mLayoutDirection:I

    :cond_0
    return-void
.end method

.method setIndicatorPosition(II)V
    .locals 1

    .line 1970
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUD:I

    if-ne p1, v0, :cond_0

    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUE:I

    if-eq p2, v0, :cond_1

    .line 1972
    :cond_0
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUD:I

    .line 1973
    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUE:I

    .line 1974
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method setIndicatorPositionFromTabPosition(IF)V
    .locals 1

    .line 1844
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUF:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUF:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1845
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUF:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1848
    :cond_0
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUB:I

    .line 1849
    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUC:F

    .line 1850
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->updateIndicatorPosition()V

    return-void
.end method

.method setSelectedIndicatorColor(I)V
    .locals 1

    .line 1820
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUA:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    if-eq v0, p1, :cond_0

    .line 1821
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUA:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1822
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method setSelectedIndicatorHeight(I)V
    .locals 1

    .line 1827
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUz:I

    if-eq v0, p1, :cond_0

    .line 1828
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUz:I

    .line 1829
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_0
    return-void
.end method
