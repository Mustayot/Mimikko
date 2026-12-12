.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;
.super Landroid/support/v7/widget/AppCompatTextView;
.source "FadeTextView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FadeTextView"

.field private static final cYR:I = 0x64

.field private static final cYS:I = 0xc8

.field private static final cYT:F = 2.0f


# instance fields
.field private cYP:Z

.field private cYQ:Landroid/text/SpannableString;

.field private mText:Ljava/lang/CharSequence;

.field private mValueAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 34
    invoke-direct {p0, p1}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V

    const-string p1, ""

    .line 23
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mText:Ljava/lang/CharSequence;

    .line 24
    new-instance p1, Landroid/text/SpannableString;

    const-string v0, ""

    invoke-direct {p1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->cYQ:Landroid/text/SpannableString;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, ""

    .line 23
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mText:Ljava/lang/CharSequence;

    .line 24
    new-instance p1, Landroid/text/SpannableString;

    const-string p2, ""

    invoke-direct {p1, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->cYQ:Landroid/text/SpannableString;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p1, ""

    .line 23
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mText:Ljava/lang/CharSequence;

    .line 24
    new-instance p1, Landroid/text/SpannableString;

    const-string p2, ""

    invoke-direct {p1, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->cYQ:Landroid/text/SpannableString;

    return-void
.end method

.method private synthetic a(I[Ldef/bjj;Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 101
    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Float;

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 103
    invoke-direct {p0, p3, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->k(FI)F

    move-result v1

    .line 104
    aget-object v2, p2, v0

    invoke-interface {v2, v1}, Ldef/bjj;->setAlpha(F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 106
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->invalidate()V

    return-void
.end method

.method private avx()V
    .locals 8

    .line 83
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mValueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->cYQ:Landroid/text/SpannableString;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->cYQ:Landroid/text/SpannableString;

    invoke-virtual {v1}, Landroid/text/SpannableString;->length()I

    move-result v1

    const-class v2, Ldef/bjj;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ldef/bjj;

    .line 87
    array-length v1, v0

    if-nez v1, :cond_1

    return-void

    :cond_1
    add-int/lit8 v2, v1, -0x1

    mul-int/lit8 v4, v2, 0x64

    add-int/lit16 v4, v4, 0xc8

    .line 95
    new-instance v5, Landroid/animation/ValueAnimator;

    invoke-direct {v5}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object v5, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mValueAnimator:Landroid/animation/ValueAnimator;

    .line 96
    iget-object v5, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v6, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v6}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v5, v6}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 97
    iget-object v5, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mValueAnimator:Landroid/animation/ValueAnimator;

    int-to-long v6, v4

    invoke-virtual {v5, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 99
    iget-object v4, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mValueAnimator:Landroid/animation/ValueAnimator;

    const/4 v5, 0x2

    new-array v5, v5, [F

    const/4 v6, 0x0

    aput v6, v5, v3

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    add-float/2addr v2, v3

    const/4 v3, 0x1

    aput v2, v5, v3

    invoke-virtual {v4, v5}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 100
    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v3, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$FadeTextView$ibGYB8Npuretj7P1PgGPii5Skag;

    invoke-direct {v3, p0, v1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$FadeTextView$ibGYB8Npuretj7P1PgGPii5Skag;-><init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;I[Ldef/bjj;)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private k(FI)F
    .locals 2

    .line 112
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->cYP:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_0

    return v1

    :cond_0
    int-to-float p2, p2

    sub-float/2addr p1, p2

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    .line 116
    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method public static synthetic lambda$ibGYB8Npuretj7P1PgGPii5Skag(Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;I[Ldef/bjj;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->a(I[Ldef/bjj;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method private t(Ljava/lang/CharSequence;)Landroid/text/SpannableString;
    .locals 6
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 66
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 67
    new-instance p1, Landroid/text/SpannableString;

    const-string v0, ""

    invoke-direct {p1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    .line 69
    :cond_0
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    const/4 v1, 0x0

    .line 70
    :goto_0
    invoke-virtual {v0}, Landroid/text/SpannableString;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    add-int/lit8 v2, v1, 0x1

    .line 71
    const-class v3, Ldef/bjj;

    invoke-virtual {v0, v1, v2, v3}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ldef/bjj;

    const/16 v4, 0x11

    if-eqz v3, :cond_1

    .line 72
    array-length v5, v3

    if-lez v5, :cond_1

    .line 73
    aget-object v5, v3, p1

    invoke-virtual {v0, v5}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    .line 74
    aget-object v3, v3, p1

    invoke-virtual {v0, v3, v1, v2, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_1

    .line 76
    :cond_1
    new-instance v3, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView$a;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView$a;-><init>()V

    invoke-virtual {v0, v3, v1, v2, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :goto_1
    move v1, v2

    goto :goto_0

    :cond_2
    return-object v0
.end method


# virtual methods
.method public getText()Ljava/lang/CharSequence;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mText:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public isAnimating()Z
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mValueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setForceToShow(Z)V
    .locals 0

    .line 46
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->cYP:Z

    .line 47
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->invalidate()V

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->mText:Ljava/lang/CharSequence;

    const/4 p2, 0x0

    .line 58
    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->cYP:Z

    .line 59
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->t(Ljava/lang/CharSequence;)Landroid/text/SpannableString;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->cYQ:Landroid/text/SpannableString;

    .line 60
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->cYQ:Landroid/text/SpannableString;

    sget-object p2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-super {p0, p1, p2}, Landroid/support/v7/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 61
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->avx()V

    return-void
.end method
