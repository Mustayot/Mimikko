.class public Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "NewsSearchActivity.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;",
        ">;",
        "Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/information/search"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "NewsSearchActivity"


# instance fields
.field private ciP:Landroid/widget/EditText;

.field private cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

.field private cjd:Ljava/lang/String;

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;)Landroid/support/v7/widget/RecyclerView;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    return-object p0
.end method

.method private synthetic aK(Landroid/view/View;)V
    .locals 0

    .line 61
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->ciP:Landroid/widget/EditText;

    invoke-static {p1}, Ldef/bgx;->hide(Landroid/view/View;)V

    .line 62
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->finish()V

    return-void
.end method

.method private ahJ()V
    .locals 2

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjd:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 109
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->clearAll()V

    .line 110
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->showLoading()V

    .line 111
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjd:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->doSearch(Ljava/lang/String;)V

    .line 112
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->ciP:Landroid/widget/EditText;

    invoke-static {v0}, Ldef/bgx;->hide(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private ahL()V
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->co(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method private synthetic ahM()V
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->aut()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;->la(I)V

    return-void
.end method

.method private synthetic e(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 79
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;

    .line 80
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string p3, "/information/detail"

    invoke-virtual {p2, p3}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "key_newsid"

    .line 81
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->getNewsId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 82
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic gm(Ljava/lang/String;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjd:Ljava/lang/String;

    .line 66
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->ahJ()V

    return-void
.end method

.method public static synthetic lambda$8FunIzUWwU4BNyseDskWqKHhG6o(Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->ahM()V

    return-void
.end method

.method public static synthetic lambda$Ej6GQXdUcz_9UGi4GD0Hz0IBTwQ(Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->ahJ()V

    return-void
.end method

.method public static synthetic lambda$UvKjsXxUG7muNQNHz-5T4rSrgsI(Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->aK(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$rs-uJ-XUwzzGjbTlzh87fqp5ZzE(Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->gm(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$s6ZozE-N5tQniLQQ7loynAhpW4U(Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->e(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method


# virtual methods
.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected abX()I
    .locals 1

    .line 55
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$l;->common_search_toolbar_white:I

    return v0
.end method

.method public abY()V
    .locals 5

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news_search/-$$Lambda$NewsSearchActivity$UvKjsXxUG7muNQNHz-5T4rSrgsI;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/-$$Lambda$NewsSearchActivity$UvKjsXxUG7muNQNHz-5T4rSrgsI;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setCancelOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news_search/-$$Lambda$NewsSearchActivity$rs-uJ-XUwzzGjbTlzh87fqp5ZzE;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/-$$Lambda$NewsSearchActivity$rs-uJ-XUwzzGjbTlzh87fqp5ZzE;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setSearchActionListener(Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar$a;)V

    .line 68
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getSearchEditText()Landroid/widget/EditText;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->ciP:Landroid/widget/EditText;

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->ciP:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 71
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$i;->recycler_view:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {v1, p0}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 73
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/g;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/g;-><init>()V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 76
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Ldef/bgm;

    const/high16 v2, 0x40a00000    # 5.0f

    .line 77
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct {v1, v3, v2, v4, v3}, Ldef/bgm;-><init>(IIZZ)V

    .line 76
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 78
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news_search/-$$Lambda$NewsSearchActivity$s6ZozE-N5tQniLQQ7loynAhpW4U;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/-$$Lambda$NewsSearchActivity$s6ZozE-N5tQniLQQ7loynAhpW4U;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news_search/-$$Lambda$NewsSearchActivity$8FunIzUWwU4BNyseDskWqKHhG6o;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/-$$Lambda$NewsSearchActivity$8FunIzUWwU4BNyseDskWqKHhG6o;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;)V

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->setOnLoadMoreListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;Landroid/support/v7/widget/RecyclerView;)V

    .line 85
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news_search/-$$Lambda$NewsSearchActivity$Ej6GQXdUcz_9UGi4GD0Hz0IBTwQ;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/-$$Lambda$NewsSearchActivity$Ej6GQXdUcz_9UGi4GD0Hz0IBTwQ;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 87
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity$1;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addOnScrollListener(Landroid/support/v7/widget/RecyclerView$OnScrollListener;)V

    return-void
.end method

.method public aca()V
    .locals 0

    return-void
.end method

.method public acf()V
    .locals 0

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 26
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->ahI()Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;

    move-result-object v0

    return-object v0
.end method

.method public aeq()V
    .locals 0

    .line 148
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->aeq()V

    .line 149
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->ahL()V

    return-void
.end method

.method protected ahI()Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;
    .locals 1

    .line 40
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/b;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news_search/a$b;)V

    return-object v0
.end method

.method public ahK()V
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->aut()I

    move-result v0

    if-lez v0, :cond_0

    .line 128
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->loadMoreFail()V

    goto :goto_0

    .line 130
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->auu()V

    :goto_0
    return-void
.end method

.method public ar(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;",
            ">;)V"
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->addAll(Ljava/util/Collection;)V

    return-void
.end method

.method public dt(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 138
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->loadMoreComplete()V

    goto :goto_0

    .line 139
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->aut()I

    move-result p1

    if-nez p1, :cond_1

    .line 140
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->auv()V

    goto :goto_0

    .line 142
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity;->cjc:Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchAdapter;->loadMoreEnd()V

    :goto_0
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 50
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$l;->activity_news_search:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    return-void
.end method
