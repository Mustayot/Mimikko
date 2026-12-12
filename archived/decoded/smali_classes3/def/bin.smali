.class public Ldef/bin;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "DividerDecoration.java"


# instance fields
.field private mDivider:Landroid/graphics/drawable/Drawable;

.field private mDividerHeight:I

.field private mPadding:I

.field private mTempRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput v0, p0, Ldef/bin;->mPadding:I

    .line 17
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ldef/bin;->mTempRect:Landroid/graphics/Rect;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 22
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput v0, p0, Ldef/bin;->mPadding:I

    .line 17
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ldef/bin;->mTempRect:Landroid/graphics/Rect;

    .line 23
    iput p1, p0, Ldef/bin;->mPadding:I

    return-void
.end method

.method private a(Landroid/view/View;Landroid/support/v7/widget/RecyclerView;)Z
    .locals 3

    .line 62
    invoke-virtual {p2, p1}, Landroid/support/v7/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object v0

    check-cast v0, Ldef/bik;

    .line 63
    invoke-virtual {v0}, Ldef/bik;->auG()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 66
    :cond_0
    invoke-virtual {p2, p1}, Landroid/support/v7/widget/RecyclerView;->indexOfChild(Landroid/view/View;)I

    move-result p1

    const/4 v1, 0x1

    if-lez p1, :cond_2

    sub-int/2addr p1, v1

    .line 68
    invoke-virtual {p2, p1}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 69
    invoke-virtual {p2, p1}, Landroid/support/v7/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object p1

    check-cast p1, Ldef/bik;

    .line 70
    invoke-virtual {p1}, Ldef/bik;->auH()Z

    move-result p2

    if-nez p2, :cond_2

    invoke-virtual {p1}, Ldef/bik;->auG()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    :goto_1
    if-eqz p1, :cond_3

    .line 72
    invoke-virtual {v0}, Ldef/bik;->auG()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v0}, Ldef/bik;->getAdapterPosition()I

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_2
    return v1
.end method

.method private b(Landroid/view/View;Landroid/support/v7/widget/RecyclerView;)Z
    .locals 0

    .line 76
    invoke-virtual {p2, p1}, Landroid/support/v7/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object p1

    check-cast p1, Ldef/bik;

    .line 77
    invoke-virtual {p1}, Ldef/bik;->auH()Z

    move-result p1

    return p1
.end method


# virtual methods
.method public onDrawOver(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 10

    .line 28
    iget-object p3, p0, Ldef/bin;->mDivider:Landroid/graphics/drawable/Drawable;

    if-eqz p3, :cond_3

    .line 29
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result p3

    .line 30
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getWidth()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p3, :cond_3

    .line 33
    invoke-virtual {p2, v2}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 34
    invoke-virtual {p2, v3}, Landroid/support/v7/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object v4

    check-cast v4, Ldef/bik;

    .line 35
    sget v5, Ldef/bic$i;->title:I

    invoke-virtual {v4, v5}, Ldef/bik;->getView(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 39
    iget-object v5, p0, Ldef/bin;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v4, v5}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 40
    iget-object v4, p0, Ldef/bin;->mTempRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    .line 42
    :goto_1
    invoke-direct {p0, v3, p2}, Ldef/bin;->a(Landroid/view/View;Landroid/support/v7/widget/RecyclerView;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 43
    invoke-static {v3}, Landroid/support/v4/view/ViewCompat;->getY(Landroid/view/View;)F

    move-result v5

    float-to-int v5, v5

    .line 44
    iget-object v6, p0, Ldef/bin;->mDivider:Landroid/graphics/drawable/Drawable;

    iget v7, p0, Ldef/bin;->mPadding:I

    add-int/2addr v7, v4

    iget v8, p0, Ldef/bin;->mPadding:I

    sub-int v8, v0, v8

    iget v9, p0, Ldef/bin;->mDividerHeight:I

    add-int/2addr v9, v5

    invoke-virtual {v6, v7, v5, v8, v9}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 46
    iget-object v5, p0, Ldef/bin;->mDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 50
    :cond_1
    invoke-direct {p0, v3, p2}, Ldef/bin;->b(Landroid/view/View;Landroid/support/v7/widget/RecyclerView;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 51
    invoke-static {v3}, Landroid/support/v4/view/ViewCompat;->getY(Landroid/view/View;)F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    add-int/2addr v5, v3

    .line 52
    iget-object v3, p0, Ldef/bin;->mDivider:Landroid/graphics/drawable/Drawable;

    iget v6, p0, Ldef/bin;->mPadding:I

    add-int/2addr v6, v4

    iget v4, p0, Ldef/bin;->mPadding:I

    sub-int v4, v0, v4

    iget v7, p0, Ldef/bin;->mDividerHeight:I

    add-int/2addr v7, v5

    invoke-virtual {v3, v6, v5, v4, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 54
    iget-object v3, p0, Ldef/bin;->mDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public setDivider(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 82
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iput v0, p0, Ldef/bin;->mDividerHeight:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 84
    iput v0, p0, Ldef/bin;->mDividerHeight:I

    .line 87
    :goto_0
    iput-object p1, p0, Ldef/bin;->mDivider:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setDividerHeight(I)V
    .locals 0

    .line 92
    iput p1, p0, Ldef/bin;->mDividerHeight:I

    return-void
.end method
