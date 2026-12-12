.class public Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioRoundImageView;
.super Lcom/makeramen/roundedimageview/RoundedImageView;
.source "StaticRatioRoundImageView.java"


# instance fields
.field private chI:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioRoundImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioRoundImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3}, Lcom/makeramen/roundedimageview/RoundedImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p3, 0x3f800000    # 1.0f

    .line 19
    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioRoundImageView;->chI:F

    .line 31
    sget-object p3, Ldef/bfp$m;->StaticRatioRoundImageView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 32
    sget p2, Ldef/bfp$m;->StaticRatioImageView_ratio:I

    iget p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioRoundImageView;->chI:F

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioRoundImageView;->chI:F

    .line 33
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .locals 0

    .line 45
    invoke-super {p0}, Lcom/makeramen/roundedimageview/RoundedImageView;->onDetachedFromWindow()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 38
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    int-to-float p2, p1

    .line 39
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioRoundImageView;->chI:F

    mul-float p2, p2, v0

    float-to-int p2, p2

    .line 40
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioRoundImageView;->setMeasuredDimension(II)V

    return-void
.end method
