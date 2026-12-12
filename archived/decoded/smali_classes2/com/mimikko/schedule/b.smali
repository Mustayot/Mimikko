.class public Lcom/mimikko/schedule/b;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "NewTaskItemDecoration.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 2

    .line 22
    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-static {p4}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result p4

    .line 23
    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x42d60000    # 107.0f

    invoke-static {v0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    sub-int/2addr p4, v0

    .line 24
    div-int/lit8 p4, p4, 0x4

    .line 27
    invoke-virtual {p3, p2}, Landroid/support/v7/widget/RecyclerView;->getChildLayoutPosition(Landroid/view/View;)I

    move-result p2

    .line 28
    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView;->getAdapter()Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object p3

    check-cast p3, Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;

    invoke-virtual {p3}, Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;->getData()Ljava/util/List;

    move-result-object p3

    .line 29
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-nez p3, :cond_0

    return-void

    .line 32
    :cond_0
    rem-int/lit8 p2, p2, 0x3

    const/4 p3, 0x0

    if-nez p2, :cond_1

    .line 33
    div-int/lit8 p2, p4, 0x3

    invoke-virtual {p1, p4, p3, p2, p4}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    if-ne p2, v0, :cond_2

    mul-int/lit8 p2, p4, 0x2

    .line 35
    div-int/lit8 p2, p2, 0x3

    invoke-virtual {p1, p2, p3, p2, p4}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 37
    :cond_2
    div-int/lit8 p2, p4, 0x3

    invoke-virtual {p1, p2, p3, p4, p4}, Landroid/graphics/Rect;->set(IIII)V

    :goto_0
    return-void
.end method
