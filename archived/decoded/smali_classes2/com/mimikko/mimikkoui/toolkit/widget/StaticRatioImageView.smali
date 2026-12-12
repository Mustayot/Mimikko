.class public Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;
.super Landroid/support/v7/widget/AppCompatImageView;
.source "StaticRatioImageView.java"


# instance fields
.field private chI:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 19
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p3, 0x3f800000    # 1.0f

    .line 16
    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;->chI:F

    .line 32
    sget-object p3, Ldef/bfp$m;->StaticRatioImageView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 33
    sget p2, Ldef/bfp$m;->StaticRatioImageView_ratio:I

    iget p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;->chI:F

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;->chI:F

    .line 34
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 1

    .line 39
    invoke-super {p0, p1, p2}, Landroid/support/v7/widget/AppCompatImageView;->onMeasure(II)V

    .line 40
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    int-to-float p2, p1

    .line 41
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;->chI:F

    mul-float p2, p2, v0

    float-to-int p2, p2

    .line 42
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;->setMeasuredDimension(II)V

    return-void
.end method

.method public setRatio(F)V
    .locals 0

    .line 23
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;->chI:F

    return-void
.end method
