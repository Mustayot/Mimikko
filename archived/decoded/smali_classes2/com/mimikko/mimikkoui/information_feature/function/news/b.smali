.class public final Lcom/mimikko/mimikkoui/information_feature/function/news/b;
.super Ldef/bjq;
.source "BaseNewsFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/function/news/b$a;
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
        "\u0000^\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000 \"2\u00020\u0001:\u0001\"B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0016\u001a\u00020\u0017H\u0016J\u0008\u0010\u0018\u001a\u00020\u0004H\u0014J\u0008\u0010\u0019\u001a\u00020\u0017H\u0002J\u0012\u0010\u001a\u001a\u00020\u00172\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u001cH\u0016J\u001a\u0010\u001d\u001a\u00020\u00172\u0006\u0010\u001e\u001a\u00020\u001f2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u001cH\u0014J\u0012\u0010 \u001a\u00020\u00172\u0008\u0008\u0002\u0010!\u001a\u00020\u0006H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000fX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006#"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/function/news/BaseNewsFragment;",
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/fragments/RxBasePageFragment;",
        "()V",
        "mCount",
        "",
        "mIsLoadMore",
        "",
        "mNewsAdapter",
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;",
        "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;",
        "mNewsCenterService",
        "Lcom/mimikko/mimikkoui/information_feature/network/NewsCenterService;",
        "mNewsType",
        "",
        "mObserver",
        "Lcom/mimikko/common/network/BaseObserver;",
        "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;",
        "mRecyclerView",
        "Landroid/support/v7/widget/RecyclerView;",
        "mRefresh",
        "Landroid/support/v4/widget/SwipeRefreshLayout;",
        "mStartIndex",
        "fetchData",
        "",
        "getLayoutId",
        "initAdapter",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onViewInitiated",
        "view",
        "Landroid/view/View;",
        "refreshData",
        "isLoadMore",
        "Companion",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "NewsFragment"

.field private static final ciM:Ljava/lang/String; = "arg_news_type"

.field public static final ciN:Lcom/mimikko/mimikkoui/information_feature/function/news/b$a;


# instance fields
.field private ceY:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;",
            ">;"
        }
    .end annotation
.end field

.field private ciJ:Ljava/lang/String;

.field private ciK:Ldef/axy;

.field private ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;",
            ">;"
        }
    .end annotation
.end field

.field private cib:I

.field private cic:Z

.field private cie:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private mCount:I

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news/b$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/b$a;-><init>(Ldef/bzf;)V

    sput-object v0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciN:Lcom/mimikko/mimikkoui/information_feature/function/news/b$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ldef/bjq;-><init>()V

    const/4 v0, 0x1

    .line 30
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->cic:Z

    const/16 v0, 0xa

    .line 45
    iput v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->mCount:I

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/b;)Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez p0, :cond_0

    const-string v0, "mNewsAdapter"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/b;I)V
    .locals 0

    .line 28
    iput p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->cib:I

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/b;Landroid/support/v4/widget/SwipeRefreshLayout;)V
    .locals 0
    .param p1    # Landroid/support/v4/widget/SwipeRefreshLayout;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 28
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/b;Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)V
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 28
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/b;Z)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ds(Z)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/b;ZILjava/lang/Object;)V
    .locals 0

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    .line 93
    :cond_0
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ds(Z)V

    return-void
.end method

.method private final ahD()V
    .locals 2

    .line 61
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsCommonAdapter;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsCommonAdapter;-><init>(Landroid/content/Context;)V

    check-cast v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_0

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->co(Landroid/content/Context;)V

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_1

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/d;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/d;-><init>()V

    check-cast v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_2

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_2
    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;-><init>()V

    check-cast v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 65
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_3

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_3
    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/h;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/h;-><init>()V

    check-cast v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;)V

    .line 66
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_4

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_4
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news/b$b;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b$b;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/b;)V

    check-cast v1, Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_5

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_5
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news/b$c;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b$c;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/b;)V

    check-cast v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 76
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_6

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_6
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->co(Landroid/content/Context;)V

    return-void
.end method

.method public static final synthetic b(Lcom/mimikko/mimikkoui/information_feature/function/news/b;Z)V
    .locals 0

    .line 28
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->cic:Z

    return-void
.end method

.method public static final synthetic b(Lcom/mimikko/mimikkoui/information_feature/function/news/b;)Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->cic:Z

    return p0
.end method

.method public static final synthetic c(Lcom/mimikko/mimikkoui/information_feature/function/news/b;)Landroid/support/v4/widget/SwipeRefreshLayout;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

    if-nez p0, :cond_0

    const-string v0, "mRefresh"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static final synthetic d(Lcom/mimikko/mimikkoui/information_feature/function/news/b;)I
    .locals 0

    .line 28
    iget p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->cib:I

    return p0
.end method

.method private final ds(Z)V
    .locals 4

    .line 94
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->cic:Z

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 96
    iput v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->cib:I

    .line 98
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciK:Ldef/axy;

    if-eqz p1, :cond_1

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciJ:Ljava/lang/String;

    iget v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->cib:I

    iget v3, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->mCount:I

    invoke-interface {p1, v1, v2, v3, v0}, Ldef/axy;->a(Ljava/lang/String;IIZ)Lio/reactivex/Observable;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 99
    :goto_0
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news/b$f;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/b$f;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/b;Landroid/content/Context;)V

    check-cast v0, Lio/reactivex/Observer;

    .line 128
    sget-object v1, Lcom/trello/rxlifecycle2/android/FragmentEvent;->DESTROY:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->a(Lcom/trello/rxlifecycle2/android/FragmentEvent;)Ldef/bnu;

    move-result-object v1

    .line 98
    invoke-static {p1, v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public static final gk(Ljava/lang/String;)Lcom/mimikko/mimikkoui/information_feature/function/news/b;
    .locals 1
    .param p0    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation runtime Ldef/bxc;
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciN:Lcom/mimikko/mimikkoui/information_feature/function/news/b$a;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b$a;->gk(Ljava/lang/String;)Lcom/mimikko/mimikkoui/information_feature/function/news/b;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected a(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 4
    .param p1    # Landroid/view/View;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    const-string v0, "view"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    invoke-super {p0, p1, p2}, Ldef/bjq;->a(Landroid/view/View;Landroid/os/Bundle;)V

    .line 82
    sget p2, Lcom/mimikko/mimikkoui/information_feature/c$i;->news_recycle_view:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const-string v0, "view.findViewById<Recycl\u2026>(R.id.news_recycle_view)"

    invoke-static {p2, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/support/v7/widget/RecyclerView;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 83
    sget p2, Lcom/mimikko/mimikkoui/information_feature/c$i;->news_swipe_refresh:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string p2, "view.findViewById<SwipeR\u2026(R.id.news_swipe_refresh)"

    invoke-static {p1, p2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 84
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez p1, :cond_0

    const-string p2, "mNewsAdapter"

    invoke-static {p2}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    new-instance p2, Lcom/mimikko/mimikkoui/information_feature/function/news/b$d;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b$d;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/b;)V

    check-cast p2, Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    if-nez v0, :cond_1

    const-string v1, "mRecyclerView"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p1, p2, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->setOnLoadMoreListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;Landroid/support/v7/widget/RecyclerView;)V

    .line 85
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

    if-nez p1, :cond_2

    const-string p2, "mRefresh"

    invoke-static {p2}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_2
    const/4 p2, 0x1

    new-array v0, p2, [I

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    const-string v2, "SkinManager.getInstance()"

    invoke-static {v1, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ldef/bja;->getSkinThemeColor()I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    invoke-virtual {p1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 86
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

    if-nez p1, :cond_3

    const-string v0, "mRefresh"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_3
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news/b$e;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b$e;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/b;)V

    check-cast v0, Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;

    invoke-virtual {p1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 87
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    if-nez p1, :cond_4

    const-string v0, "mRecyclerView"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_5

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_5
    check-cast v0, Landroid/support/v7/widget/RecyclerView$Adapter;

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 88
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    if-nez p1, :cond_6

    const-string v0, "mRecyclerView"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_6
    new-instance v0, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v0, Landroid/support/v7/widget/RecyclerView$LayoutManager;

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 89
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    if-nez p1, :cond_7

    const-string v0, "mRecyclerView"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_7
    new-instance v0, Ldef/bgm;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v1, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v0, v2, v1, p2, v2}, Ldef/bgm;-><init>(IIZZ)V

    check-cast v0, Landroid/support/v7/widget/RecyclerView$ItemDecoration;

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 90
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class p2, Ldef/axy;

    invoke-virtual {p1, p2}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/axy;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciK:Ldef/axy;

    return-void
.end method

.method public ahz()V
    .locals 2

    const-string v0, "NewsFragment"

    const-string v1, " BaseNewsFragment fetchData has been invoked"

    .line 33
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_0

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->showLoading()V

    const/4 v0, 0x0

    .line 35
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ds(Z)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 40
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$l;->fragment_selected_news:I

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/os/Bundle;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 53
    invoke-super {p0, p1}, Ldef/bjq;->onCreate(Landroid/os/Bundle;)V

    .line 54
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "arg_news_type"

    .line 55
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciJ:Ljava/lang/String;

    .line 57
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ahD()V

    return-void
.end method
