.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;
.super Landroid/support/v7/widget/AppCompatTextView;
.source "FadeyTextView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView$a;
    }
.end annotation


# instance fields
.field private cYP:Z

.field private cYU:J

.field private cYV:J

.field private cYW:Landroid/text/SpannableString;

.field private cYX:F

.field private cYY:I

.field private cYZ:I

.field private mAnimating:Z

.field private mText:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 36
    invoke-direct {p0, p1}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x0

    .line 23
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYU:J

    const-wide/16 v0, 0x64

    .line 24
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYV:J

    const/4 p1, 0x0

    .line 25
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->mAnimating:Z

    .line 27
    new-instance p1, Landroid/text/SpannableString;

    const-string v0, ""

    invoke-direct {p1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    const-string p1, ""

    .line 28
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->mText:Ljava/lang/CharSequence;

    const p1, 0x3e4ccccd    # 0.2f

    .line 30
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYX:F

    const/16 p1, 0x28

    .line 31
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYY:I

    .line 32
    iget p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYY:I

    mul-int/lit8 p1, p1, 0x5

    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYZ:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-wide/16 p1, 0x0

    .line 23
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYU:J

    const-wide/16 p1, 0x64

    .line 24
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYV:J

    const/4 p1, 0x0

    .line 25
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->mAnimating:Z

    .line 27
    new-instance p1, Landroid/text/SpannableString;

    const-string p2, ""

    invoke-direct {p1, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    const-string p1, ""

    .line 28
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->mText:Ljava/lang/CharSequence;

    const p1, 0x3e4ccccd    # 0.2f

    .line 30
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYX:F

    const/16 p1, 0x28

    .line 31
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYY:I

    .line 32
    iget p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYY:I

    mul-int/lit8 p1, p1, 0x5

    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYZ:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-wide/16 p1, 0x0

    .line 23
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYU:J

    const-wide/16 p1, 0x64

    .line 24
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYV:J

    const/4 p1, 0x0

    .line 25
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->mAnimating:Z

    .line 27
    new-instance p1, Landroid/text/SpannableString;

    const-string p2, ""

    invoke-direct {p1, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    const-string p1, ""

    .line 28
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->mText:Ljava/lang/CharSequence;

    const p1, 0x3e4ccccd    # 0.2f

    .line 30
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYX:F

    const/16 p1, 0x28

    .line 31
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYY:I

    .line 32
    iget p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYY:I

    mul-int/lit8 p1, p1, 0x5

    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYZ:I

    return-void
.end method

.method private l(JI)F
    .locals 6

    .line 122
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYP:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_0

    return v1

    :cond_0
    int-to-long v2, p3

    .line 125
    iget-wide v4, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYV:J

    mul-long v2, v2, v4

    sub-long/2addr p1, v2

    iget p3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYZ:I

    int-to-long v2, p3

    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    const-wide/16 v2, 0x0

    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    .line 126
    iget p3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYY:I

    int-to-long v2, p3

    div-long/2addr p1, v2

    long-to-float p1, p1

    iget p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYX:F

    mul-float p1, p1, p2

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method


# virtual methods
.method public getText()Ljava/lang/CharSequence;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->mText:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public isAnimating()Z
    .locals 1

    .line 57
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->mAnimating:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 90
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->mAnimating:Z

    if-eqz v0, :cond_5

    .line 91
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYU:J

    sub-long/2addr v0, v2

    .line 93
    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v3

    const-class v4, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView$a;

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v3, v4}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView$a;

    .line 95
    iget-object v3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    iget-object v4, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    invoke-virtual {v4}, Landroid/text/SpannableString;->length()I

    move-result v4

    const/4 v6, 0x1

    sub-int/2addr v4, v6

    iget-object v7, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    invoke-virtual {v7}, Landroid/text/SpannableString;->length()I

    move-result v7

    const-class v8, Landroid/text/style/ImageSpan;

    invoke-virtual {v3, v4, v7, v8}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/text/style/ImageSpan;

    .line 96
    array-length v4, v3

    if-nez v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_1

    .line 97
    array-length v6, v2

    goto :goto_1

    :cond_1
    array-length v7, v2

    add-int/2addr v6, v7

    :goto_1
    const/4 v7, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_2
    if-ge v7, v6, :cond_3

    .line 101
    invoke-direct {p0, v0, v1, v7}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->l(JI)F

    move-result v9

    if-nez v4, :cond_2

    add-int/lit8 v10, v6, -0x1

    if-ne v7, v10, :cond_2

    .line 103
    aget-object v2, v3, v5

    invoke-virtual {v2}, Landroid/text/style/ImageSpan;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float v9, v9, v3

    float-to-int v3, v9

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    goto :goto_3

    .line 106
    :cond_2
    aget-object v8, v2, v7

    .line 107
    invoke-virtual {v8, v9}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView$a;->setAlpha(F)V

    add-int/lit8 v7, v7, 0x1

    move v8, v9

    goto :goto_2

    .line 110
    :cond_3
    :goto_3
    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYZ:I

    mul-int v2, v2, v6

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-gez v4, :cond_4

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, v8, v0

    if-eqz v0, :cond_4

    .line 111
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    goto :goto_4

    .line 113
    :cond_4
    iput-boolean v5, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->mAnimating:Z

    .line 114
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->postInvalidate()V

    .line 118
    :cond_5
    :goto_4
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatTextView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public setDurationPerLetter(J)V
    .locals 0

    .line 48
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYV:J

    return-void
.end method

.method public setForceToShow(Z)V
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYP:Z

    .line 53
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->invalidate()V

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V
    .locals 4

    .line 67
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->mText:Ljava/lang/CharSequence;

    const/4 p2, 0x0

    .line 69
    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYP:Z

    .line 71
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    .line 73
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    invoke-virtual {v0}, Landroid/text/SpannableString;->length()I

    move-result v0

    const-class v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView$a;

    invoke-virtual {p1, p2, v0, v1}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView$a;

    .line 74
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 75
    iget-object v3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    invoke-virtual {v3, v2}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 78
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    invoke-virtual {p1}, Landroid/text/SpannableString;->length()I

    move-result p1

    :goto_1
    if-ge p2, p1, :cond_1

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView$a;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView$a;-><init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView$1;)V

    add-int/lit8 v2, p2, 0x1

    const/16 v3, 0x11

    invoke-virtual {v0, v1, p2, v2, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    move p2, v2

    goto :goto_1

    .line 82
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYW:Landroid/text/SpannableString;

    sget-object p2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-super {p0, p1, p2}, Landroid/support/v7/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    const/4 p1, 0x1

    .line 83
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->mAnimating:Z

    .line 84
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeyTextView;->cYU:J

    .line 85
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    return-void
.end method
