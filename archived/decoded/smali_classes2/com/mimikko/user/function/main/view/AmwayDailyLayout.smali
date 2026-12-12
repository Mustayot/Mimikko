.class public Lcom/mimikko/user/function/main/view/AmwayDailyLayout;
.super Landroid/support/constraint/ConstraintLayout;
.source "AmwayDailyLayout.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private cnK:Lskin/support/widget/a;

.field private drM:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

.field private drN:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

.field private drO:Landroid/support/v7/widget/AppCompatImageView;

.field private drP:Landroid/widget/TextView;

.field private drQ:Landroid/widget/TextView;

.field private drR:Landroid/widget/TextView;

.field private drS:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 39
    invoke-direct {p0, p1, v0}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 43
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 47
    invoke-direct {p0, p1, p2, p3}, Landroid/support/constraint/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 48
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->cnK:Lskin/support/widget/a;

    .line 49
    iget-object p1, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->cnK:Lskin/support/widget/a;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public a(Ldef/blk;)V
    .locals 4

    .line 90
    invoke-static {}, Ldef/bid;->auF()Ldef/bid;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Ldef/blk;->getPictureUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drO:Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {v0, v1, v2, v3}, Ldef/bid;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 91
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drQ:Landroid/widget/TextView;

    invoke-virtual {p1}, Ldef/blk;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    invoke-virtual {p1}, Ldef/blk;->getTags()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 93
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 94
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drR:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drS:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public aeq()V
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 102
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    :cond_0
    return-void
.end method

.method public fz(Z)V
    .locals 4

    .line 69
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drN:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_0

    const/16 v3, 0x8

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setVisibility(I)V

    .line 70
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drM:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setVisibility(I)V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 2

    .line 55
    invoke-super {p0}, Landroid/support/constraint/ConstraintLayout;->onFinishInflate()V

    .line 56
    sget v0, Lcom/mimikko/user/b$i;->tv_amway_daily_history:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drM:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 57
    sget v0, Lcom/mimikko/user/b$i;->iv_amway_daily_preview:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/AppCompatImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drO:Landroid/support/v7/widget/AppCompatImageView;

    .line 58
    sget v0, Lcom/mimikko/user/b$i;->tv_amway_daily_name:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drP:Landroid/widget/TextView;

    .line 59
    sget v0, Lcom/mimikko/user/b$i;->tv_amway_daily_summary:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drQ:Landroid/widget/TextView;

    .line 60
    sget v0, Lcom/mimikko/user/b$i;->tv_amway_daily_tag:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drR:Landroid/widget/TextView;

    .line 61
    sget v0, Lcom/mimikko/user/b$i;->tv_amway_daily_type:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drS:Landroid/widget/TextView;

    .line 62
    sget v0, Lcom/mimikko/user/b$i;->tv_amway_daily_vip_exclusive:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drN:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 64
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drN:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setVisibility(I)V

    .line 65
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drM:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setVisibility(I)V

    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1

    .line 83
    invoke-super {p0, p1}, Landroid/support/constraint/ConstraintLayout;->setBackgroundResource(I)V

    .line 84
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0, p1}, Lskin/support/widget/a;->onSetBackgroundResource(I)V

    :cond_0
    return-void
.end method

.method public setOnClickHistoryAmwayListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drM:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnClickTodayAmwayListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->drO:Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/AppCompatImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
