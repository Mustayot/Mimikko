.class public Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;
.super Ldef/big;
.source "NewsSearchPresenter.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;",
        ">;",
        "Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$a;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "NewsSearchPresenter"

.field private static final cjf:I = 0x0

.field private static final cjg:I = 0xa


# instance fields
.field private cjh:Ldef/axy;

.field private cji:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;)V
    .locals 1

    .line 31
    invoke-direct {p0, p1}, Ldef/big;-><init>(Ldef/bij;)V

    .line 32
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class v0, Ldef/axy;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/axy;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->cjh:Ldef/axy;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;)Ldef/bij;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;)Ldef/bij;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;)Ldef/bij;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;)Ldef/bij;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;)Ldef/bij;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->cWJ:Ldef/bij;

    return-object p0
.end method


# virtual methods
.method public doSearch(Ljava/lang/String;)V
    .locals 3

    const-string v0, "NewsSearchPresenter"

    .line 37
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doSearch keyWord="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->cji:Ljava/lang/String;

    const/4 p1, 0x0

    .line 39
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->lb(I)V

    return-void
.end method

.method public la(I)V
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->lb(I)V

    return-void
.end method

.method lb(I)V
    .locals 4

    .line 48
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->cjh:Ldef/axy;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->cji:Ljava/lang/String;

    const/4 v2, 0x0

    const/16 v3, 0xa

    .line 49
    invoke-interface {v0, v1, v2, p1, v3}, Ldef/axy;->c(Ljava/lang/String;III)Lio/reactivex/Observable;

    move-result-object p1

    .line 50
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b$1;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b$1;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;Landroid/content/Context;)V

    invoke-static {p1, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method
