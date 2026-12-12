.class public final Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;
.super Lcom/mimikko/common/network/c;
.source "SelectedNewsFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ds(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00042\u0008\u0010\u0008\u001a\u0004\u0018\u00010\u0002H\u0016\u00a8\u0006\t"
    }
    aMD = {
        "com/mimikko/mimikkoui/information_feature/function/news/SelectedNewsFragment$refreshData$1",
        "Lcom/mimikko/common/network/BaseObserver;",
        "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;",
        "onEnd",
        "",
        "success",
        "",
        "onSuccess",
        "data",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/news/c;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 125
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;)V
    .locals 4
    .param p1    # Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 128
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->b(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 129
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->clearAll()V

    :cond_0
    if-eqz p1, :cond_1

    .line 131
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;->getRows()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 132
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->loadMoreEnd(Z)V

    return-void

    :cond_3
    const-string v0, "SelectedNewsFargment"

    .line 135
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "on success data size is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;->getRows()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_4

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_4
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;->getRows()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_5

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_5
    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;->getRows()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->addAll(Ljava/util/Collection;)V

    .line 137
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->aut()I

    move-result p1

    if-nez p1, :cond_6

    .line 138
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->auv()V

    :cond_6
    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 143
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->c(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->c(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 146
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->loadMoreComplete()V

    if-nez p1, :cond_1

    .line 148
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->auu()V

    goto :goto_0

    .line 150
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->aut()I

    move-result v0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;I)V

    const-string p1, "SelectedNewsFargment"

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onEnd mStartIndex = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->d(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->e(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 153
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->f(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)V

    .line 155
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-static {p1, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->c(Lcom/mimikko/mimikkoui/information_feature/function/news/c;Z)V

    :goto_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 125
    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;->a(Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;)V

    return-void
.end method
