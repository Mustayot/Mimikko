.class public Lcom/mimikko/user/function/award/MyAwardAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "MyAwardAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/user/beans/AwardModel;",
        ">;"
    }
.end annotation


# instance fields
.field private dmm:Landroid/content/res/ColorStateList;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 31
    sget v0, Lcom/mimikko/user/b$l;->item_my_award:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 32
    iput-object p1, p0, Lcom/mimikko/user/function/award/MyAwardAdapter;->mContext:Landroid/content/Context;

    .line 33
    invoke-direct {p0}, Lcom/mimikko/user/function/award/MyAwardAdapter;->azx()Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/award/MyAwardAdapter;->dmm:Landroid/content/res/ColorStateList;

    return-void
.end method

.method private azx()Landroid/content/res/ColorStateList;
    .locals 9

    const/4 v0, 0x4

    .line 43
    new-array v1, v0, [[I

    const/4 v2, 0x2

    .line 44
    new-array v3, v2, [I

    fill-array-data v3, :array_0

    const/4 v4, 0x0

    aput-object v3, v1, v4

    .line 45
    new-array v3, v2, [I

    fill-array-data v3, :array_1

    const/4 v5, 0x1

    aput-object v3, v1, v5

    .line 46
    new-array v3, v2, [I

    fill-array-data v3, :array_2

    aput-object v3, v1, v2

    .line 47
    new-array v3, v2, [I

    fill-array-data v3, :array_3

    const/4 v6, 0x3

    aput-object v3, v1, v6

    .line 48
    sget v3, Lcom/mimikko/user/b$f;->textColorGrayDark:I

    invoke-direct {p0, v3}, Lcom/mimikko/user/function/award/MyAwardAdapter;->getColor(I)I

    move-result v3

    .line 49
    sget v7, Lcom/mimikko/user/b$f;->textColorGray:I

    invoke-direct {p0, v7}, Lcom/mimikko/user/function/award/MyAwardAdapter;->getColor(I)I

    move-result v7

    .line 50
    sget v8, Lcom/mimikko/user/b$f;->color_reward_progress_complete:I

    invoke-direct {p0, v8}, Lcom/mimikko/user/function/award/MyAwardAdapter;->getColor(I)I

    move-result v8

    .line 51
    new-array v0, v0, [I

    aput v3, v0, v4

    aput v7, v0, v5

    aput v7, v0, v2

    aput v8, v0, v6

    .line 52
    new-instance v2, Landroid/content/res/ColorStateList;

    invoke-direct {v2, v1, v0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object v2

    nop

    :array_0
    .array-data 4
        -0x101009e
        -0x10100a1
    .end array-data

    :array_1
    .array-data 4
        -0x101009e
        0x10100a1
    .end array-data

    :array_2
    .array-data 4
        0x101009e
        0x10100a1
    .end array-data

    :array_3
    .array-data 4
        0x101009e
        -0x10100a1
    .end array-data
.end method

.method private getColor(I)I
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation

    .line 39
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardAdapter;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    return p1
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/beans/AwardModel;)V
    .locals 8

    .line 57
    sget v0, Lcom/mimikko/user/b$i;->tv_reward_label:I

    iget-object v1, p2, Lcom/mimikko/user/beans/AwardModel;->name:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->tv_reward_summary:I

    iget-object v2, p2, Lcom/mimikko/user/beans/AwardModel;->summary:Ljava/lang/String;

    .line 58
    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->tv_reward_progress:I

    iget-object v2, p0, Lcom/mimikko/user/function/award/MyAwardAdapter;->mContext:Landroid/content/Context;

    sget v3, Lcom/mimikko/user/b$q;->my_award_progress_text:I

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    iget v5, p2, Lcom/mimikko/user/beans/AwardModel;->progress:I

    .line 60
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    iget v5, p2, Lcom/mimikko/user/beans/AwardModel;->max:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v4, v7

    .line 59
    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 62
    sget v0, Lcom/mimikko/user/b$i;->ctv_reward_status:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 63
    sget v0, Lcom/mimikko/user/b$i;->ctv_reward_status:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 64
    iget-object v1, p0, Lcom/mimikko/user/function/award/MyAwardAdapter;->dmm:Landroid/content/res/ColorStateList;

    invoke-static {v0, v1}, Ldef/bhs;->a(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    .line 65
    iget-boolean v1, p2, Lcom/mimikko/user/beans/AwardModel;->exchangeable:Z

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 66
    iget-boolean v1, p2, Lcom/mimikko/user/beans/AwardModel;->exchanged:Z

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 67
    iget-boolean v1, p2, Lcom/mimikko/user/beans/AwardModel;->exchangeable:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p2, Lcom/mimikko/user/beans/AwardModel;->exchanged:Z

    if-nez v1, :cond_0

    const/4 v6, 0x1

    :cond_0
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setClickable(Z)V

    .line 68
    iget-object v1, p0, Lcom/mimikko/user/function/award/MyAwardAdapter;->mContext:Landroid/content/Context;

    iget-boolean v2, p2, Lcom/mimikko/user/beans/AwardModel;->exchanged:Z

    if-eqz v2, :cond_1

    sget v2, Lcom/mimikko/user/b$q;->my_award_status_exchanged:I

    goto :goto_0

    :cond_1
    iget-boolean v2, p2, Lcom/mimikko/user/beans/AwardModel;->exchangeable:Z

    if-eqz v2, :cond_2

    sget v2, Lcom/mimikko/user/b$q;->my_award_status_exchangeable:I

    goto :goto_0

    :cond_2
    sget v2, Lcom/mimikko/user/b$q;->my_award_status_unexchangeable:I

    :goto_0
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    iget-object v0, p2, Lcom/mimikko/user/beans/AwardModel;->cover:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 72
    invoke-static {}, Ldef/bid;->auF()Ldef/bid;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/award/MyAwardAdapter;->mContext:Landroid/content/Context;

    iget-object p2, p2, Lcom/mimikko/user/beans/AwardModel;->cover:Ljava/lang/String;

    sget v2, Lcom/mimikko/user/b$i;->tv_reward_preview:I

    .line 73
    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 72
    invoke-virtual {v0, v1, p2, p1}, Ldef/bid;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    :cond_3
    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 24
    check-cast p2, Lcom/mimikko/user/beans/AwardModel;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/award/MyAwardAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/beans/AwardModel;)V

    return-void
.end method
