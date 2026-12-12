.class public Lcom/android/launcher3/widget/WidgetsRecyclerView;
.super Lcom/android/launcher3/BaseRecyclerView;
.source "WidgetsRecyclerView.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "WidgetsRecyclerView"


# instance fields
.field private apo:Lcom/android/launcher3/widget/h;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/BaseRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/widget/WidgetsRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private tD()Z
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsRecyclerView;->apo:Lcom/android/launcher3/widget/h;

    invoke-virtual {v0}, Lcom/android/launcher3/widget/h;->getItemCount()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public M(I)V
    .locals 1

    .line 97
    invoke-direct {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->tD()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 102
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->getCurrentScrollY()I

    move-result p1

    if-gez p1, :cond_1

    .line 104
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->setThumbOffsetY(I)V

    return-void

    .line 108
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->getAvailableScrollHeight()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->h(II)V

    return-void
.end method

.method protected getAvailableScrollHeight()I
    .locals 2

    const/4 v0, 0x0

    .line 132
    invoke-virtual {p0, v0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 133
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/widget/WidgetsRecyclerView;->apo:Lcom/android/launcher3/widget/h;

    invoke-virtual {v1}, Lcom/android/launcher3/widget/h;->getItemCount()I

    move-result v1

    mul-int v0, v0, v1

    .line 134
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->getPaddingTop()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->getPaddingBottom()I

    move-result v0

    add-int/2addr v1, v0

    .line 135
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->getScrollbarTrackHeight()I

    move-result v0

    sub-int/2addr v1, v0

    return v1
.end method

.method public getCurrentScrollY()I
    .locals 3

    .line 114
    invoke-direct {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->tD()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 118
    invoke-virtual {p0, v0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 119
    invoke-virtual {p0, v0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->getChildPosition(Landroid/view/View;)I

    move-result v1

    .line 120
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    mul-int v2, v2, v1

    .line 121
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/RecyclerView$LayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v0

    .line 123
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->getPaddingTop()I

    move-result v1

    add-int/2addr v1, v2

    sub-int/2addr v1, v0

    return v1

    :cond_1
    :goto_0
    const/4 v0, -0x1

    return v0
.end method

.method public m(F)Ljava/lang/String;
    .locals 4

    .line 74
    invoke-direct {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->tD()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, ""

    return-object p1

    .line 79
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->stopScroll()V

    .line 81
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsRecyclerView;->apo:Lcom/android/launcher3/widget/h;

    invoke-virtual {v0}, Lcom/android/launcher3/widget/h;->getItemCount()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, p1

    .line 83
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->getAvailableScrollHeight()I

    move-result v1

    .line 84
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v2

    check-cast v2, Landroid/support/v7/widget/LinearLayoutManager;

    const/4 v3, 0x0

    int-to-float v1, v1

    mul-float v1, v1, p1

    neg-float v1, v1

    float-to-int v1, v1

    .line 85
    invoke-virtual {v2, v3, v1}, Landroid/support/v7/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v1

    if-nez p1, :cond_1

    sub-float/2addr v0, v1

    :cond_1
    float-to-int p1, v0

    .line 88
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsRecyclerView;->apo:Lcom/android/launcher3/widget/h;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/widget/h;->bN(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected onFinishInflate()V
    .locals 2

    .line 55
    invoke-super {p0}, Lcom/android/launcher3/BaseRecyclerView;->onFinishInflate()V

    .line 56
    invoke-virtual {p0, p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->addOnItemTouchListener(Landroid/support/v7/widget/RecyclerView$OnItemTouchListener;)V

    .line 59
    new-instance v0, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    return-void
.end method

.method public setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V
    .locals 0

    .line 64
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseRecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 65
    check-cast p1, Lcom/android/launcher3/widget/h;

    iput-object p1, p0, Lcom/android/launcher3/widget/WidgetsRecyclerView;->apo:Lcom/android/launcher3/widget/h;

    return-void
.end method
