.class public Lcom/mimikko/mimikkoui/information_feature/function/news/NewsSpecialAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "NewsSpecialAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$l;->item_news_choiceness:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;)V
    .locals 3

    .line 20
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$i;->news_special_title:I

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$i;->news_special_summary:I

    .line 21
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->getSummary()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$i;->news_special_time:I

    .line 22
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->getPublisDate()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldef/bgs;->ib(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 23
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->getCoverUrl()Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0x32

    invoke-static {p2, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/c;->C(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    .line 24
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p1, Lcom/chad/library/adapter/base/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/information_feature/c$i;->news_special_imageview:I

    .line 25
    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 24
    invoke-virtual {v0, v1, p2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 11
    check-cast p2, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsSpecialAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;)V

    return-void
.end method
