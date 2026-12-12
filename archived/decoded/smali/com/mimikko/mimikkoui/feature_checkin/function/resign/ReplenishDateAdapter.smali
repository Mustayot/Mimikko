.class public Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "ReplenishDateAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;",
            ">;)V"
        }
    .end annotation

    .line 25
    sget v0, Ldef/auu$l;->item_replenish_date:I

    invoke-direct {p0, v0, p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;)V
    .locals 4

    .line 30
    sget v0, Ldef/auu$i;->tv_week:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 31
    sget v1, Ldef/auu$i;->tv_date:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 32
    sget v2, Ldef/auu$i;->iv_replenish_status:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 33
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->getSignWeek()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 34
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->getSignDay()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 36
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    const/4 v2, 0x4

    .line 38
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 v2, 0x0

    .line 39
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 40
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->avd()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;->mContext:Landroid/content/Context;

    .line 41
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Ldef/auu$f;->textColorGray_custom:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;->mContext:Landroid/content/Context;

    .line 42
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Ldef/auu$f;->textColorGray:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    .line 43
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 44
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->isReplenishDate()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->isSign()Z

    move-result v2

    if-nez v2, :cond_1

    .line 45
    sget p1, Ldef/auu$h;->replenish_item_bg:I

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 46
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Ldef/auu$f;->textColorWhite:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 47
    invoke-virtual {v1}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    sget-object p2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v0, p2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_2

    :cond_1
    const/4 v1, 0x0

    .line 49
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 50
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->isSign()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 51
    sget p2, Ldef/auu$h;->ic_right_8dp:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 53
    :cond_2
    sget p2, Ldef/auu$h;->ic_wrong_8dp:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 55
    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    :goto_2
    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 21
    check-cast p2, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;)V

    return-void
.end method
