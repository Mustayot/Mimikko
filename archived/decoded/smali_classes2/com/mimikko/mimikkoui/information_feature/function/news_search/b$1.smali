.class Lcom/mimikko/mimikkoui/information_feature/function/news_search/b$1;
.super Lcom/mimikko/common/network/c;
.source "NewsSearchPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->lb(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic cjj:Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;Landroid/content/Context;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b$1;->cjj:Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;)V
    .locals 3

    const-string v0, "NewsSearchPresenter"

    .line 58
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doSearch onSuccess data="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b$1;->cjj:Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->a(Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;)Ldef/bij;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 60
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;->getRows()Ljava/util/List;

    move-result-object p1

    .line 61
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b$1;->cjj:Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->b(Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;->ar(Ljava/util/List;)V

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b$1;->cjj:Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->c(Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;

    if-eqz p1, :cond_0

    .line 63
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v1, 0xa

    if-lt p1, v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 62
    :goto_0
    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;->dt(Z)V

    :cond_1
    return-void
.end method

.method public cE(Z)V
    .locals 3

    const-string v0, "NewsSearchPresenter"

    .line 69
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doSearch onEnd success="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 71
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b$1;->cjj:Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->d(Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 72
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b$1;->cjj:Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->e(Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;->ahK()V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    const-string v0, "NewsSearchPresenter"

    const-string v1, "doSearch onStart "

    .line 53
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 50
    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b$1;->a(Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;)V

    return-void
.end method
