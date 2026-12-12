.class public Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;
.super Landroid/widget/ListView;
.source "MaxListView.java"


# instance fields
.field private maxHeight:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 16
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->maxHeight:I

    const/4 p1, 0x0

    .line 20
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, -0x1

    .line 16
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->maxHeight:I

    .line 25
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, -0x1

    .line 16
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->maxHeight:I

    .line 30
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private init(Landroid/util/AttributeSet;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 37
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ldef/bfp$m;->MaxListView:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 38
    sget v0, Ldef/bfp$m;->MaxListView_maxHeight:I

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->maxHeight:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->maxHeight:I

    .line 39
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 2

    .line 44
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 45
    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->maxHeight:I

    if-lez v1, :cond_0

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->maxHeight:I

    if-le v0, v1, :cond_0

    .line 46
    iget p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->maxHeight:I

    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 48
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/ListView;->onMeasure(II)V

    return-void
.end method

.method public setMaxHeight(I)V
    .locals 0

    .line 53
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->maxHeight:I

    return-void
.end method
