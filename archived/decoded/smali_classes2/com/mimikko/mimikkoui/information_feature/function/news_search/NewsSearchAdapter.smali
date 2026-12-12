.class public Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "NewsSearchAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;",
        ">;"
    }
.end annotation


# instance fields
.field private ciU:I

.field private ciV:I

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 29
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$l;->item_news_model:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;)V
    .locals 5

    .line 36
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$i;->title:I

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$i;->date:I

    .line 37
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->getPublisDate()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldef/bgs;->ib(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 38
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->ciU:I

    if-eqz v0, :cond_0

    .line 39
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$i;->title:I

    iget v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->ciU:I

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setTextColor(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$i;->date:I

    iget v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->ciV:I

    .line 40
    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setTextColor(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 42
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->mContext:Landroid/content/Context;

    const/high16 v1, 0x42f00000    # 120.0f

    invoke-static {v0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    .line 43
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->getCoverUrl()Ljava/lang/String;

    move-result-object p2

    int-to-double v1, v0

    const-wide/high16 v3, 0x3ff8000000000000L    # 1.5

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    double-to-int v1, v1

    const/16 v2, 0x50

    invoke-static {p2, v0, v1, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/c;->e(Ljava/lang/String;III)Ljava/lang/String;

    move-result-object p2

    .line 44
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p1, Lcom/chad/library/adapter/base/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/information_feature/c$i;->cover:I

    .line 45
    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 44
    invoke-virtual {v0, v1, p2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method public co(Landroid/content/Context;)V
    .locals 2

    .line 50
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->co(Landroid/content/Context;)V

    .line 51
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 52
    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$f;->news_title_color:I

    goto :goto_0

    :cond_0
    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$f;->news_title_color_custom:I

    :goto_0
    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->ciU:I

    .line 53
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$f;->news_title_color_custom:I

    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->ciV:I

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 22
    check-cast p2, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;)V

    return-void
.end method
