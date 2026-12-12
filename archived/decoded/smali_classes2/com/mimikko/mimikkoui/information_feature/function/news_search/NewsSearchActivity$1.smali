.class Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity$1;
.super Landroid/support/v7/widget/RecyclerView$OnScrollListener;
.source "NewsSearchActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->abY()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cje:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity$1;->cje:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroid/support/v7/widget/RecyclerView;I)V
    .locals 0

    const/4 p1, 0x1

    if-ne p2, p1, :cond_0

    .line 91
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity$1;->cje:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->a(Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;)Landroid/support/v7/widget/RecyclerView;

    move-result-object p1

    invoke-static {p1}, Ldef/bgx;->hide(Landroid/view/View;)V

    :cond_0
    return-void
.end method
