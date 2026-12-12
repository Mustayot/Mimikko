.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "HelpListDividerDecoration.java"


# instance fields
.field private caB:I

.field private mDivider:Landroid/graphics/drawable/Drawable;

.field private mDividerHeight:I

.field private mPadding:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Lio/reactivex/annotations/NonNull;
        .end annotation
    .end param

    .line 27
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->mPadding:I

    .line 28
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->preference_divider:I

    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->mDivider:Landroid/graphics/drawable/Drawable;

    .line 30
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->mDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->mDividerHeight:I

    .line 31
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$g;->preference_divider_padding:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->mPadding:I

    const/high16 v0, 0x41200000    # 10.0f

    .line 33
    invoke-static {p1, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->caB:I

    return-void
.end method

.method private a(Landroid/view/View;Landroid/support/v7/widget/RecyclerView;)Z
    .locals 2

    .line 58
    invoke-virtual {p2, p1}, Landroid/support/v7/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object v0

    .line 60
    invoke-virtual {p2, p1}, Landroid/support/v7/widget/RecyclerView;->indexOfChild(Landroid/view/View;)I

    move-result p1

    const/4 v1, 0x1

    if-lez p1, :cond_0

    sub-int/2addr p1, v1

    .line 62
    invoke-virtual {p2, p1}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 63
    invoke-virtual {p2, p1}, Landroid/support/v7/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object p1

    check-cast p1, Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 64
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getItemViewType()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->ko(I)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    if-eqz p1, :cond_1

    .line 66
    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getItemViewType()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->ko(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 67
    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method private ko(I)Z
    .locals 2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 0

    .line 77
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;->getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V

    .line 78
    invoke-virtual {p3, p2}, Landroid/support/v7/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object p2

    .line 79
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p3

    if-eqz p3, :cond_0

    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getItemViewType()I

    move-result p2

    const/4 p3, 0x3

    if-ne p2, p3, :cond_0

    .line 81
    iget p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->caB:I

    iput p2, p1, Landroid/graphics/Rect;->top:I

    :cond_0
    return-void
.end method

.method public onDrawOver(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 7
    .annotation build Lio/reactivex/annotations/NonNull;
    .end annotation

    .line 39
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->mDivider:Landroid/graphics/drawable/Drawable;

    if-eqz p3, :cond_1

    .line 40
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result p3

    .line 41
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getWidth()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p3, :cond_1

    .line 44
    invoke-virtual {p2, v1}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 46
    invoke-direct {p0, v2, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->a(Landroid/view/View;Landroid/support/v7/widget/RecyclerView;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 47
    invoke-static {v2}, Landroid/support/v4/view/ViewCompat;->getY(Landroid/view/View;)F

    move-result v2

    float-to-int v2, v2

    .line 48
    iget-object v3, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->mDivider:Landroid/graphics/drawable/Drawable;

    iget v4, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->mPadding:I

    iget v5, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->mPadding:I

    sub-int v5, v0, v5

    iget v6, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->mDividerHeight:I

    add-int/2addr v6, v2

    invoke-virtual {v3, v4, v2, v5, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 50
    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;->mDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
