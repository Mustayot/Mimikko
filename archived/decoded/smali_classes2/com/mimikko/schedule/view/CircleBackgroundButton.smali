.class public Lcom/mimikko/schedule/view/CircleBackgroundButton;
.super Landroid/support/v7/widget/AppCompatTextView;
.source "CircleBackgroundButton.java"


# instance fields
.field private bgColor:I

.field private paint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 19
    invoke-direct {p0, p1}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V

    .line 15
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/mimikko/schedule/view/CircleBackgroundButton;->paint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 16
    iput p1, p0, Lcom/mimikko/schedule/view/CircleBackgroundButton;->bgColor:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 15
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/mimikko/schedule/view/CircleBackgroundButton;->paint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 16
    iput p1, p0, Lcom/mimikko/schedule/view/CircleBackgroundButton;->bgColor:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 33
    iget-object v0, p0, Lcom/mimikko/schedule/view/CircleBackgroundButton;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimikko/schedule/view/CircleBackgroundButton;->bgColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 34
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/CircleBackgroundButton;->getMeasuredWidth()I

    move-result v0

    .line 35
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/CircleBackgroundButton;->getMeasuredHeight()I

    move-result v1

    .line 36
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    int-to-float v0, v0

    div-float/2addr v0, v3

    int-to-float v1, v1

    div-float/2addr v1, v3

    .line 37
    iget-object v3, p0, Lcom/mimikko/schedule/view/CircleBackgroundButton;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 38
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatTextView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public setBgColor(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 27
    iput p1, p0, Lcom/mimikko/schedule/view/CircleBackgroundButton;->bgColor:I

    .line 28
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/CircleBackgroundButton;->postInvalidate()V

    return-void
.end method
