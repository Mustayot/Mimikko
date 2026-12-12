.class public Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;
.super Landroid/widget/FrameLayout;
.source "PlainCellLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout$LayoutParams;
    }
.end annotation


# static fields
.field private static final DEFAULT_ROW:I = 0x4

.field private static final cmt:I = -0x1


# instance fields
.field private cmu:I

.field private cmv:I

.field private column:I

.field private row:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 35
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 40
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->b(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method protected ajB()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout$LayoutParams;
    .locals 2

    .line 140
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method protected b(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    const/4 p1, 0x4

    .line 49
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->row:I

    const/4 p1, -0x1

    .line 50
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->column:I

    return-void
.end method

.method public e(Landroid/util/AttributeSet;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout$LayoutParams;
    .locals 2

    .line 135
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method protected synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 18
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->ajB()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method protected synthetic generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;
    .locals 1

    .line 18
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->ajB()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    .line 18
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->e(Landroid/util/AttributeSet;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;
    .locals 0

    .line 18
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->e(Landroid/util/AttributeSet;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected onLayout(ZIIII)V
    .locals 5

    .line 106
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getChildCount()I

    move-result p1

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_4

    .line 110
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    .line 111
    iget p4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->row:I

    rem-int p4, p2, p4

    iget p5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->cmu:I

    mul-int p4, p4, p5

    .line 112
    iget p5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->row:I

    div-int p5, p2, p5

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->cmv:I

    mul-int p5, p5, v0

    .line 113
    invoke-virtual {p3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    .line 114
    invoke-virtual {p3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    .line 115
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    iget v2, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v3, 0x11

    if-eq v2, v3, :cond_0

    and-int/lit8 v4, v2, 0x1

    if-eqz v4, :cond_1

    .line 117
    :cond_0
    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->cmu:I

    sub-int/2addr v4, v0

    div-int/lit8 v4, v4, 0x2

    add-int/2addr p4, v4

    :cond_1
    if-eq v2, v3, :cond_2

    and-int/lit8 v2, v2, 0x10

    if-eqz v2, :cond_3

    .line 120
    :cond_2
    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->cmv:I

    sub-int/2addr v2, v1

    div-int/lit8 v2, v2, 0x2

    add-int/2addr p5, v2

    .line 122
    :cond_3
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getPaddingLeft()I

    move-result v2

    add-int/2addr p4, v2

    .line 123
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getPaddingTop()I

    move-result v2

    add-int/2addr p5, v2

    add-int/2addr v0, p4

    add-int/2addr v1, p5

    .line 124
    invoke-virtual {p3, p4, p5, v0, v1}, Landroid/view/View;->layout(IIII)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method protected onMeasure(II)V
    .locals 10

    .line 55
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 56
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getChildCount()I

    move-result v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->row:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->column:I

    .line 57
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->column:I

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getChildCount()I

    move-result v1

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->row:I

    rem-int/2addr v1, v2

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    add-int/2addr v0, v1

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->column:I

    .line 59
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 60
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 61
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 62
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 63
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getPaddingLeft()I

    move-result v3

    sub-int v3, p1, v3

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getPaddingRight()I

    move-result v4

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->row:I

    div-int/2addr v3, v4

    .line 64
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getPaddingTop()I

    move-result v4

    sub-int v4, p2, v4

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getPaddingBottom()I

    move-result v5

    sub-int/2addr v4, v5

    iget v5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->column:I

    div-int/2addr v4, v5

    .line 68
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getChildCount()I

    move-result v5

    :goto_1
    const/high16 v6, -0x80000000

    if-ge v2, v5, :cond_3

    .line 70
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 71
    invoke-static {v3, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    .line 72
    invoke-static {v4, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    .line 73
    invoke-virtual {p0, v7, v8, v9}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->measureChild(Landroid/view/View;II)V

    .line 75
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v8

    if-ge v6, v8, :cond_1

    .line 76
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v8

    iput v8, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->cmu:I

    .line 79
    :cond_1
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredHeight()I

    move-result v8

    if-ge v6, v8, :cond_2

    .line 80
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    iput v6, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->cmv:I

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    if-ne v0, v6, :cond_4

    .line 85
    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->cmu:I

    iget v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->row:I

    mul-int v2, v2, v3

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getPaddingLeft()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getPaddingRight()I

    move-result v3

    add-int/2addr v2, v3

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_2

    :cond_4
    if-nez v0, :cond_5

    .line 87
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->cmu:I

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->row:I

    mul-int p1, p1, v2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getPaddingLeft()I

    move-result v2

    add-int/2addr p1, v2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getPaddingRight()I

    move-result v2

    add-int/2addr p1, v2

    goto :goto_2

    .line 89
    :cond_5
    iput v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->cmu:I

    :goto_2
    if-ne v1, v6, :cond_6

    .line 92
    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->cmv:I

    iget v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->column:I

    mul-int v2, v2, v3

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getPaddingTop()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getPaddingBottom()I

    move-result v3

    add-int/2addr v2, v3

    invoke-static {p2, v2}, Ljava/lang/Math;->min(II)I

    move-result p2

    goto :goto_3

    :cond_6
    if-nez v1, :cond_7

    .line 94
    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->cmv:I

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->column:I

    mul-int p2, p2, v2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getPaddingTop()I

    move-result v2

    add-int/2addr p2, v2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getPaddingBottom()I

    move-result v2

    add-int/2addr p2, v2

    goto :goto_3

    .line 96
    :cond_7
    iput v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->cmv:I

    .line 99
    :goto_3
    invoke-static {p1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 100
    invoke-static {p2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 99
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->setMeasuredDimension(II)V

    return-void
.end method

.method public reset()V
    .locals 1

    const/4 v0, -0x1

    .line 158
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->column:I

    .line 159
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->requestLayout()V

    return-void
.end method

.method public setColumnPerRow(I)V
    .locals 1

    .line 147
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->row:I

    if-ne v0, p1, :cond_0

    return-void

    .line 151
    :cond_0
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->row:I

    return-void
.end method
