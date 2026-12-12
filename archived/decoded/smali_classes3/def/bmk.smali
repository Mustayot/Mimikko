.class public Ldef/bmk;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "GridSpaceItemDecoration.java"


# instance fields
.field cSM:I

.field cSN:I

.field dxN:Z

.field dxO:Z


# direct methods
.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 19
    invoke-direct {p0, p1, p1, v0}, Ldef/bmk;-><init>(IIZ)V

    return-void
.end method

.method public constructor <init>(IIZ)V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Ldef/bmk;->cSM:I

    .line 14
    iput v0, p0, Ldef/bmk;->cSN:I

    const/4 v0, 0x1

    .line 15
    iput-boolean v0, p0, Ldef/bmk;->dxN:Z

    .line 16
    iput-boolean v0, p0, Ldef/bmk;->dxO:Z

    .line 24
    iput p1, p0, Ldef/bmk;->cSM:I

    .line 25
    iput p2, p0, Ldef/bmk;->cSN:I

    .line 26
    iput-boolean p3, p0, Ldef/bmk;->dxN:Z

    return-void
.end method


# virtual methods
.method public fI(Z)Ldef/bmk;
    .locals 0

    .line 30
    iput-boolean p1, p0, Ldef/bmk;->dxO:Z

    return-object p0
.end method

.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 2

    .line 36
    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object p4

    instance-of p4, p4, Landroid/support/v7/widget/GridLayoutManager;

    if-nez p4, :cond_0

    return-void

    .line 39
    :cond_0
    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object p4

    check-cast p4, Landroid/support/v7/widget/GridLayoutManager;

    .line 40
    invoke-virtual {p3, p2}, Landroid/support/v7/widget/RecyclerView;->getChildLayoutPosition(Landroid/view/View;)I

    move-result p2

    .line 41
    invoke-virtual {p4}, Landroid/support/v7/widget/GridLayoutManager;->getSpanCount()I

    move-result p3

    .line 42
    iget p4, p0, Ldef/bmk;->cSM:I

    iget-boolean v0, p0, Ldef/bmk;->dxO:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-le p3, v1, :cond_1

    add-int/lit8 v0, p3, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v0, p3, -0x1

    :goto_0
    mul-int p4, p4, v0

    div-int/2addr p4, p3

    .line 43
    div-int v0, p2, p3

    .line 44
    rem-int/2addr p2, p3

    if-gtz v0, :cond_2

    .line 45
    iget-boolean v0, p0, Ldef/bmk;->dxN:Z

    if-eqz v0, :cond_3

    .line 46
    :cond_2
    iget v0, p0, Ldef/bmk;->cSN:I

    iput v0, p1, Landroid/graphics/Rect;->top:I

    :cond_3
    const/4 v0, 0x0

    if-nez p2, :cond_5

    .line 49
    iget-boolean p2, p0, Ldef/bmk;->dxO:Z

    if-eqz p2, :cond_4

    iget v0, p0, Ldef/bmk;->cSM:I

    :cond_4
    iput v0, p1, Landroid/graphics/Rect;->left:I

    .line 50
    iget p2, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr p4, p2

    iput p4, p1, Landroid/graphics/Rect;->right:I

    goto :goto_1

    :cond_5
    sub-int/2addr p3, v1

    if-ne p2, p3, :cond_7

    .line 52
    iget-boolean p2, p0, Ldef/bmk;->dxO:Z

    if-eqz p2, :cond_6

    iget v0, p0, Ldef/bmk;->cSM:I

    :cond_6
    iput v0, p1, Landroid/graphics/Rect;->right:I

    .line 53
    iget p2, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr p4, p2

    iput p4, p1, Landroid/graphics/Rect;->left:I

    goto :goto_1

    .line 55
    :cond_7
    div-int/lit8 p4, p4, 0x2

    iput p4, p1, Landroid/graphics/Rect;->left:I

    .line 56
    iput p4, p1, Landroid/graphics/Rect;->right:I

    :goto_1
    return-void
.end method
