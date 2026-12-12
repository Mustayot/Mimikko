.class public abstract Lcom/android/launcher3/BaseRecyclerView;
.super Landroid/support/v7/widget/RecyclerView;
.source "BaseRecyclerView.java"

# interfaces
.implements Landroid/support/v7/widget/RecyclerView$OnItemTouchListener;


# instance fields
.field protected rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 43
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/BaseRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 47
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/BaseRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private f(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 88
    invoke-virtual {p0}, Lcom/android/launcher3/BaseRecyclerView;->getLeft()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/BaseRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {v1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->getLeft()I

    move-result v1

    sub-int/2addr v0, v1

    .line 89
    invoke-virtual {p0}, Lcom/android/launcher3/BaseRecyclerView;->getTop()I

    move-result v1

    iget-object v2, p0, Lcom/android/launcher3/BaseRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {v2}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->getTop()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v2, v0

    int-to-float v3, v1

    .line 90
    invoke-virtual {p1, v2, v3}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 92
    :try_start_0
    iget-object v2, p0, Lcom/android/launcher3/BaseRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {v2, p1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->f(Landroid/view/MotionEvent;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    neg-int v0, v0

    int-to-float v0, v0

    neg-int v1, v1

    int-to-float v1, v1

    .line 94
    invoke-virtual {p1, v0, v1}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    return v2

    :catchall_0
    move-exception v2

    neg-int v0, v0

    int-to-float v0, v0

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 95
    throw v2
.end method


# virtual methods
.method public abstract M(I)V
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 1

    const/4 v0, 0x0

    .line 133
    invoke-virtual {p0, v0}, Lcom/android/launcher3/BaseRecyclerView;->M(I)V

    .line 134
    invoke-super {p0, p1}, Landroid/support/v7/widget/RecyclerView;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected getAvailableScrollBarHeight()I
    .locals 2

    .line 120
    invoke-virtual {p0}, Lcom/android/launcher3/BaseRecyclerView;->getScrollbarTrackHeight()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/BaseRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {v1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->getThumbHeight()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method protected abstract getAvailableScrollHeight()I
.end method

.method public abstract getCurrentScrollY()I
.end method

.method public getScrollBar()Lcom/android/launcher3/views/RecyclerViewFastScroller;
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/android/launcher3/BaseRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    return-object v0
.end method

.method public getScrollbarTrackHeight()I
    .locals 2

    .line 106
    invoke-virtual {p0}, Lcom/android/launcher3/BaseRecyclerView;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/BaseRecyclerView;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/launcher3/BaseRecyclerView;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method protected h(II)V
    .locals 0

    if-gtz p2, :cond_0

    .line 148
    iget-object p1, p0, Lcom/android/launcher3/BaseRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->setThumbOffsetY(I)V

    return-void

    :cond_0
    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    .line 156
    invoke-virtual {p0}, Lcom/android/launcher3/BaseRecyclerView;->getAvailableScrollBarHeight()I

    move-result p2

    int-to-float p2, p2

    mul-float p1, p1, p2

    float-to-int p1, p1

    .line 159
    iget-object p2, p0, Lcom/android/launcher3/BaseRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->setThumbOffsetY(I)V

    return-void
.end method

.method public ha()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public hb()V
    .locals 0

    return-void
.end method

.method public abstract m(F)Ljava/lang/String;
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 62
    invoke-super {p0}, Landroid/support/v7/widget/RecyclerView;->onAttachedToWindow()V

    .line 63
    invoke-virtual {p0}, Lcom/android/launcher3/BaseRecyclerView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 64
    sget v1, Lcom/android/launcher3/ba$j;->fast_scroller:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/views/RecyclerViewFastScroller;

    iput-object v1, p0, Lcom/android/launcher3/BaseRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    .line 65
    iget-object v1, p0, Lcom/android/launcher3/BaseRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    sget v2, Lcom/android/launcher3/ba$j;->fast_scroller_popup:I

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v1, p0, v0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->setRecyclerView(Lcom/android/launcher3/BaseRecyclerView;Landroid/widget/TextView;)V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 0

    .line 56
    invoke-super {p0}, Landroid/support/v7/widget/RecyclerView;->onFinishInflate()V

    .line 57
    invoke-virtual {p0, p0}, Lcom/android/launcher3/BaseRecyclerView;->addOnItemTouchListener(Landroid/support/v7/widget/RecyclerView$OnItemTouchListener;)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/support/v7/widget/RecyclerView;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 74
    invoke-direct {p0, p2}, Lcom/android/launcher3/BaseRecyclerView;->f(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onRequestDisallowInterceptTouchEvent(Z)V
    .locals 0

    return-void
.end method

.method public onTouchEvent(Landroid/support/v7/widget/RecyclerView;Landroid/view/MotionEvent;)V
    .locals 0

    .line 79
    invoke-direct {p0, p2}, Lcom/android/launcher3/BaseRecyclerView;->f(Landroid/view/MotionEvent;)Z

    return-void
.end method
