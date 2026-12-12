.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;
.super Landroid/support/v7/widget/RecyclerView;
.source "QuickMenuPoolView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView$a;
    }
.end annotation


# instance fields
.field public coX:I

.field private coY:I

.field private coZ:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView$a;

.field private offset:I

.field private paint:Landroid/graphics/Paint;

.field private path:Landroid/graphics/Path;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 35
    invoke-direct {p0, p1}, Landroid/support/v7/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 24
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->offset:I

    .line 26
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->coY:I

    .line 30
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->paint:Landroid/graphics/Paint;

    .line 32
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->path:Landroid/graphics/Path;

    .line 36
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 40
    invoke-direct {p0, p1, p2}, Landroid/support/v7/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 24
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->offset:I

    .line 26
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->coY:I

    .line 30
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->paint:Landroid/graphics/Paint;

    .line 32
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->path:Landroid/graphics/Path;

    .line 41
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 45
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 24
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->offset:I

    .line 26
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->coY:I

    .line 30
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->paint:Landroid/graphics/Paint;

    .line 32
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->path:Landroid/graphics/Path;

    .line 46
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->init()V

    return-void
.end method

.method private getMyLayoutManager()Landroid/support/v7/widget/LinearLayoutManager;
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/LinearLayoutManager;

    return-object v0
.end method

.method private init()V
    .locals 2

    .line 50
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->coX:I

    return-void
.end method


# virtual methods
.method public getListener()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView$a;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->coZ:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView$a;

    return-object v0
.end method

.method public getOffset()I
    .locals 1

    .line 58
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->offset:I

    return v0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 81
    invoke-super {p0, p1}, Landroid/support/v7/widget/RecyclerView;->onDraw(Landroid/graphics/Canvas;)V

    .line 82
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->coX:I

    .line 84
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 85
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 86
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v1, 0x0

    .line 88
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    .line 90
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 91
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->path:Landroid/graphics/Path;

    int-to-float v3, v0

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 92
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->path:Landroid/graphics/Path;

    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->offset:I

    add-int/2addr v4, v1

    iget v5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->coX:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 93
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->path:Landroid/graphics/Path;

    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->coX:I

    sub-int/2addr v0, v4

    int-to-float v0, v0

    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->offset:I

    add-int/2addr v4, v1

    int-to-float v4, v4

    invoke-virtual {v2, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->path:Landroid/graphics/Path;

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->offset:I

    add-int/2addr v2, v1

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->coX:I

    add-int/2addr v2, v1

    int-to-float v1, v2

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->path:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 96
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public onScrollStateChanged(I)V
    .locals 7

    .line 112
    invoke-super {p0, p1}, Landroid/support/v7/widget/RecyclerView;->onScrollStateChanged(I)V

    if-nez p1, :cond_2

    const/4 p1, 0x0

    .line 114
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/high16 v1, 0x4f000000

    move-object v2, v0

    const/4 v0, 0x0

    const/4 v3, 0x0

    .line 117
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->getChildCount()I

    move-result v4

    if-ge v0, v4, :cond_1

    .line 118
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 119
    invoke-virtual {v4}, Landroid/view/View;->getY()F

    move-result v5

    iget v6, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->offset:I

    int-to-float v6, v6

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    cmpg-float v6, v5, v1

    if-gez v6, :cond_0

    .line 123
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->getMyLayoutManager()Landroid/support/v7/widget/LinearLayoutManager;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/support/v7/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v1

    move v3, v1

    move-object v2, v4

    move v1, v5

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    cmpl-float v0, v1, v0

    if-lez v0, :cond_2

    if-eqz v2, :cond_2

    .line 127
    invoke-virtual {v2}, Landroid/view/View;->getY()F

    move-result v0

    float-to-int v0, v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->offset:I

    sub-int/2addr v0, v1

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->smoothScrollBy(II)V

    .line 128
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->coZ:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView$a;

    if-eqz p1, :cond_2

    .line 129
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->coZ:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView$a;

    invoke-interface {p1, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView$a;->lA(I)V

    :cond_2
    return-void
.end method

.method public onScrolled(II)V
    .locals 3

    .line 101
    invoke-super {p0, p1, p2}, Landroid/support/v7/widget/RecyclerView;->onScrolled(II)V

    const/4 p1, 0x0

    .line 102
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->getChildCount()I

    move-result p2

    if-ge p1, p2, :cond_1

    .line 103
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    .line 104
    invoke-virtual {p2}, Landroid/view/View;->getY()F

    move-result v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->offset:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v0, v0, v1

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    cmpl-float v2, v0, v1

    if-lez v2, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    :cond_0
    const v2, 0x3f4ccccd    # 0.8f

    mul-float v0, v0, v2

    sub-float/2addr v1, v0

    .line 106
    invoke-virtual {p2, v1}, Landroid/view/View;->setAlpha(F)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public scrollToPositionWithOffset(II)V
    .locals 1

    .line 66
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->offset:I

    .line 67
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->getMyLayoutManager()Landroid/support/v7/widget/LinearLayoutManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/support/v7/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V

    .line 68
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->getMyLayoutManager()Landroid/support/v7/widget/LinearLayoutManager;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v7/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result p2

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->coY:I

    return-void
.end method

.method public setListener(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView$a;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->coZ:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView$a;

    return-void
.end method

.method public setOffset(I)V
    .locals 0

    .line 62
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->offset:I

    return-void
.end method
