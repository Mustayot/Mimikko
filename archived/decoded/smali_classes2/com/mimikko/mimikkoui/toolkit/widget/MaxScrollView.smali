.class public Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;
.super Landroid/support/v4/widget/NestedScrollView;
.source "MaxScrollView.java"


# instance fields
.field private mMaxHeight:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 21
    invoke-direct {p0, p1}, Landroid/support/v4/widget/NestedScrollView;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 18
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->mMaxHeight:I

    const/4 p1, 0x0

    .line 22
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 26
    invoke-direct {p0, p1, p2}, Landroid/support/v4/widget/NestedScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, -0x1

    .line 18
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->mMaxHeight:I

    .line 27
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 31
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v4/widget/NestedScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, -0x1

    .line 18
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->mMaxHeight:I

    .line 32
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private init(Landroid/util/AttributeSet;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 39
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ldef/bfp$m;->MaxScrollView:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 40
    sget v0, Ldef/bfp$m;->MaxListView_maxHeight:I

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->mMaxHeight:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->mMaxHeight:I

    .line 41
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 2

    .line 46
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 47
    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->mMaxHeight:I

    if-lez v1, :cond_0

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->mMaxHeight:I

    if-le v0, v1, :cond_0

    .line 48
    iget p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->mMaxHeight:I

    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 50
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/support/v4/widget/NestedScrollView;->onMeasure(II)V

    return-void
.end method

.method public setMaxHeight(I)V
    .locals 0

    .line 55
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->mMaxHeight:I

    return-void
.end method
