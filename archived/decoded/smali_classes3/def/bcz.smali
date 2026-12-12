.class public Ldef/bcz;
.super Ldef/bda;
.source "Api21ItemDivider.java"


# instance fields
.field private mDivider:Landroid/graphics/drawable/Drawable;

.field private mDividerHeight:I

.field private mDividerWidth:I


# direct methods
.method public constructor <init>(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    const/4 v0, 0x4

    .line 40
    invoke-direct {p0, p1, v0, v0}, Ldef/bcz;-><init>(III)V

    return-void
.end method

.method public constructor <init>(III)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 48
    invoke-direct {p0}, Ldef/bda;-><init>()V

    .line 49
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, p1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object v0, p0, Ldef/bcz;->mDivider:Landroid/graphics/drawable/Drawable;

    .line 50
    iput p2, p0, Ldef/bcz;->mDividerWidth:I

    .line 51
    iput p3, p0, Ldef/bcz;->mDividerHeight:I

    return-void
.end method

.method private getSpanCount(Landroid/support/v7/widget/RecyclerView;)I
    .locals 1

    .line 97
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object p1

    .line 98
    instance-of v0, p1, Landroid/support/v7/widget/GridLayoutManager;

    if-eqz v0, :cond_0

    .line 99
    check-cast p1, Landroid/support/v7/widget/GridLayoutManager;

    invoke-virtual {p1}, Landroid/support/v7/widget/GridLayoutManager;->getSpanCount()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method private isFirstColumn(II)Z
    .locals 1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    return v0

    .line 129
    :cond_0
    rem-int/2addr p1, p2

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isFirstRaw(II)Z
    .locals 0

    if-ge p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isLastColumn(II)Z
    .locals 1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    return v0

    :cond_0
    add-int/2addr p1, v0

    .line 135
    rem-int/2addr p1, p2

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isLastRaw(III)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p2, v1, :cond_1

    add-int/2addr p1, v1

    if-ne p1, p3, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 112
    :cond_1
    rem-int v2, p3, p2

    sub-int/2addr p3, v2

    .line 113
    div-int/2addr p3, p2

    if-lez v2, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    add-int/2addr p3, v2

    add-int/2addr p1, v1

    .line 115
    rem-int v2, p1, p2

    if-nez v2, :cond_4

    .line 117
    div-int/2addr p1, p2

    if-ne p3, p1, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0

    :cond_4
    sub-int/2addr p1, v2

    .line 120
    div-int/2addr p1, p2

    add-int/2addr p1, v1

    if-ne p3, p1, :cond_5

    const/4 v0, 0x1

    :cond_5
    return v0
.end method


# virtual methods
.method public drawHorizontal(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;)V
    .locals 7

    .line 145
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 146
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 148
    invoke-virtual {p2, v1}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 149
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v3

    .line 150
    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v4

    .line 151
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v2

    .line 152
    iget v5, p0, Ldef/bcz;->mDividerHeight:I

    add-int/2addr v5, v4

    .line 153
    iget-object v6, p0, Ldef/bcz;->mDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6, v3, v4, v2, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 154
    iget-object v2, p0, Ldef/bcz;->mDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 156
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public drawVertical(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;)V
    .locals 7

    .line 160
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 161
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 163
    invoke-virtual {p2, v1}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 164
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v3

    .line 165
    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v4

    .line 166
    iget v5, p0, Ldef/bcz;->mDividerWidth:I

    add-int/2addr v5, v3

    .line 167
    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v2

    .line 169
    iget-object v6, p0, Ldef/bcz;->mDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6, v3, v4, v5, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 170
    iget-object v2, p0, Ldef/bcz;->mDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 172
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public getHeight()I
    .locals 1

    .line 177
    iget v0, p0, Ldef/bcz;->mDividerHeight:I

    return v0
.end method

.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 3

    .line 56
    invoke-virtual {p3, p2}, Landroid/support/v7/widget/RecyclerView;->getChildLayoutPosition(Landroid/view/View;)I

    move-result p2

    .line 57
    invoke-direct {p0, p3}, Ldef/bcz;->getSpanCount(Landroid/support/v7/widget/RecyclerView;)I

    move-result p4

    .line 58
    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView;->getAdapter()Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object p3

    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView$Adapter;->getItemCount()I

    move-result p3

    .line 60
    invoke-direct {p0, p2, p4}, Ldef/bcz;->isFirstRaw(II)Z

    move-result v0

    .line 61
    invoke-direct {p0, p2, p4, p3}, Ldef/bcz;->isLastRaw(III)Z

    move-result p3

    .line 62
    invoke-direct {p0, p2, p4}, Ldef/bcz;->isFirstColumn(II)Z

    move-result v1

    .line 63
    invoke-direct {p0, p2, p4}, Ldef/bcz;->isLastColumn(II)Z

    move-result p2

    const/4 v2, 0x1

    if-ne p4, v2, :cond_2

    if-eqz v0, :cond_0

    .line 67
    iget p2, p0, Ldef/bcz;->mDividerWidth:I

    iget p3, p0, Ldef/bcz;->mDividerHeight:I

    iget p4, p0, Ldef/bcz;->mDividerWidth:I

    iget v0, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto/16 :goto_0

    :cond_0
    if-eqz p3, :cond_1

    .line 69
    iget p2, p0, Ldef/bcz;->mDividerWidth:I

    iget p3, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 p3, p3, 0x2

    iget p4, p0, Ldef/bcz;->mDividerWidth:I

    iget v0, p0, Ldef/bcz;->mDividerHeight:I

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto/16 :goto_0

    .line 71
    :cond_1
    iget p2, p0, Ldef/bcz;->mDividerWidth:I

    iget p3, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 p3, p3, 0x2

    iget p4, p0, Ldef/bcz;->mDividerWidth:I

    iget v0, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto/16 :goto_0

    :cond_2
    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    .line 75
    iget p2, p0, Ldef/bcz;->mDividerWidth:I

    iget p3, p0, Ldef/bcz;->mDividerHeight:I

    iget p4, p0, Ldef/bcz;->mDividerWidth:I

    div-int/lit8 p4, p4, 0x2

    iget v0, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto/16 :goto_0

    :cond_3
    if-eqz v0, :cond_4

    if-eqz p2, :cond_4

    .line 77
    iget p2, p0, Ldef/bcz;->mDividerWidth:I

    div-int/lit8 p2, p2, 0x2

    iget p3, p0, Ldef/bcz;->mDividerHeight:I

    iget p4, p0, Ldef/bcz;->mDividerWidth:I

    iget v0, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto/16 :goto_0

    :cond_4
    if-eqz v0, :cond_5

    .line 79
    iget p2, p0, Ldef/bcz;->mDividerWidth:I

    div-int/lit8 p2, p2, 0x2

    iget p3, p0, Ldef/bcz;->mDividerHeight:I

    iget p4, p0, Ldef/bcz;->mDividerWidth:I

    div-int/lit8 p4, p4, 0x2

    iget v0, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto/16 :goto_0

    :cond_5
    if-eqz p3, :cond_6

    if-eqz v1, :cond_6

    .line 81
    iget p2, p0, Ldef/bcz;->mDividerWidth:I

    iget p3, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 p3, p3, 0x2

    iget p4, p0, Ldef/bcz;->mDividerWidth:I

    div-int/lit8 p4, p4, 0x2

    iget v0, p0, Ldef/bcz;->mDividerHeight:I

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    :cond_6
    if-eqz p3, :cond_7

    if-eqz p2, :cond_7

    .line 83
    iget p2, p0, Ldef/bcz;->mDividerWidth:I

    div-int/lit8 p2, p2, 0x2

    iget p3, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 p3, p3, 0x2

    iget p4, p0, Ldef/bcz;->mDividerWidth:I

    iget v0, p0, Ldef/bcz;->mDividerHeight:I

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    :cond_7
    if-eqz p3, :cond_8

    .line 85
    iget p2, p0, Ldef/bcz;->mDividerWidth:I

    div-int/lit8 p2, p2, 0x2

    iget p3, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 p3, p3, 0x2

    iget p4, p0, Ldef/bcz;->mDividerWidth:I

    div-int/lit8 p4, p4, 0x2

    iget v0, p0, Ldef/bcz;->mDividerHeight:I

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    :cond_8
    if-eqz v1, :cond_9

    .line 87
    iget p2, p0, Ldef/bcz;->mDividerWidth:I

    iget p3, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 p3, p3, 0x2

    iget p4, p0, Ldef/bcz;->mDividerWidth:I

    div-int/lit8 p4, p4, 0x2

    iget v0, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    :cond_9
    if-eqz p2, :cond_a

    .line 89
    iget p2, p0, Ldef/bcz;->mDividerWidth:I

    div-int/lit8 p2, p2, 0x2

    iget p3, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 p3, p3, 0x2

    iget p4, p0, Ldef/bcz;->mDividerWidth:I

    iget v0, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 91
    :cond_a
    iget p2, p0, Ldef/bcz;->mDividerWidth:I

    div-int/lit8 p2, p2, 0x2

    iget p3, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 p3, p3, 0x2

    iget p4, p0, Ldef/bcz;->mDividerWidth:I

    div-int/lit8 p4, p4, 0x2

    iget v0, p0, Ldef/bcz;->mDividerHeight:I

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    :goto_0
    return-void
.end method

.method public getWidth()I
    .locals 1

    .line 182
    iget v0, p0, Ldef/bcz;->mDividerWidth:I

    return v0
.end method

.method public onDraw(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 0

    .line 140
    invoke-virtual {p0, p1, p2}, Ldef/bcz;->drawHorizontal(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;)V

    .line 141
    invoke-virtual {p0, p1, p2}, Ldef/bcz;->drawVertical(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;)V

    return-void
.end method
