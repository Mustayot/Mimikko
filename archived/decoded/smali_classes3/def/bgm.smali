.class public Ldef/bgm;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "CommonSpaceItemDecoration.java"


# instance fields
.field private cSM:I

.field private cSN:I

.field private cSO:Z

.field private cSP:Z


# direct methods
.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 21
    invoke-direct {p0, p1, p1, v0, v0}, Ldef/bgm;-><init>(IIZZ)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    const/4 v0, 0x0

    .line 25
    invoke-direct {p0, p1, p2, v0, v0}, Ldef/bgm;-><init>(IIZZ)V

    return-void
.end method

.method public constructor <init>(IIZZ)V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput v0, p0, Ldef/bgm;->cSM:I

    .line 16
    iput v0, p0, Ldef/bgm;->cSN:I

    .line 17
    iput-boolean v0, p0, Ldef/bgm;->cSO:Z

    .line 18
    iput-boolean v0, p0, Ldef/bgm;->cSP:Z

    .line 30
    iput p1, p0, Ldef/bgm;->cSM:I

    .line 31
    iput p2, p0, Ldef/bgm;->cSN:I

    .line 32
    iput-boolean p3, p0, Ldef/bgm;->cSO:Z

    .line 33
    iput-boolean p4, p0, Ldef/bgm;->cSP:Z

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 2

    .line 39
    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object p4

    instance-of p4, p4, Landroid/support/v7/widget/GridLayoutManager;

    const/4 v0, 0x1

    if-eqz p4, :cond_0

    .line 40
    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object p4

    check-cast p4, Landroid/support/v7/widget/GridLayoutManager;

    .line 41
    invoke-virtual {p4}, Landroid/support/v7/widget/GridLayoutManager;->getSpanCount()I

    move-result p4

    goto :goto_0

    .line 42
    :cond_0
    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object p4

    instance-of p4, p4, Landroid/support/v7/widget/LinearLayoutManager;

    if-nez p4, :cond_1

    return-void

    :cond_1
    const/4 p4, 0x1

    .line 45
    :goto_0
    invoke-virtual {p3, p2}, Landroid/support/v7/widget/RecyclerView;->getChildLayoutPosition(Landroid/view/View;)I

    move-result p2

    .line 46
    iget p3, p0, Ldef/bgm;->cSM:I

    iget-boolean v1, p0, Ldef/bgm;->cSP:Z

    if-eqz v1, :cond_2

    if-le p4, v0, :cond_2

    add-int/lit8 v1, p4, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v1, p4, -0x1

    :goto_1
    mul-int p3, p3, v1

    div-int/2addr p3, p4

    .line 47
    div-int v1, p2, p4

    .line 48
    rem-int/2addr p2, p4

    if-gtz v1, :cond_3

    .line 49
    iget-boolean v1, p0, Ldef/bgm;->cSO:Z

    if-eqz v1, :cond_4

    .line 50
    :cond_3
    iget v1, p0, Ldef/bgm;->cSN:I

    iput v1, p1, Landroid/graphics/Rect;->top:I

    :cond_4
    const/4 v1, 0x0

    if-nez p2, :cond_6

    .line 53
    iget-boolean p2, p0, Ldef/bgm;->cSP:Z

    if-eqz p2, :cond_5

    iget v1, p0, Ldef/bgm;->cSM:I

    :cond_5
    iput v1, p1, Landroid/graphics/Rect;->left:I

    .line 54
    iget p2, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr p3, p2

    iput p3, p1, Landroid/graphics/Rect;->right:I

    goto :goto_2

    :cond_6
    sub-int/2addr p4, v0

    if-ne p2, p4, :cond_8

    .line 56
    iget-boolean p2, p0, Ldef/bgm;->cSP:Z

    if-eqz p2, :cond_7

    iget v1, p0, Ldef/bgm;->cSM:I

    :cond_7
    iput v1, p1, Landroid/graphics/Rect;->right:I

    .line 57
    iget p2, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr p3, p2

    iput p3, p1, Landroid/graphics/Rect;->left:I

    goto :goto_2

    .line 59
    :cond_8
    div-int/lit8 p3, p3, 0x2

    iput p3, p1, Landroid/graphics/Rect;->left:I

    .line 60
    iput p3, p1, Landroid/graphics/Rect;->right:I

    :goto_2
    return-void
.end method
