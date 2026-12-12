.class public final Lcom/mimikko/mimikkoui/information_feature/function/news/c;
.super Ldef/bjq;
.source "SelectedNewsFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/function/news/c$b;,
        Lcom/mimikko/mimikkoui/information_feature/function/news/c$a;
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
        "\u0000^\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u0000 %2\u00020\u0001:\u0002%&B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0014\u001a\u00020\u0015H\u0016J\u0008\u0010\u0016\u001a\u00020\u0004H\u0014J\u0008\u0010\u0017\u001a\u00020\u0015H\u0002J\u0012\u0010\u0018\u001a\u00020\u00152\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u001aH\u0016J\u0012\u0010\u001b\u001a\u00020\u00152\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u001dH\u0016J\u0008\u0010\u001e\u001a\u00020\u0015H\u0016J\u001a\u0010\u001f\u001a\u00020\u00152\u0006\u0010 \u001a\u00020!2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u001dH\u0014J\u0012\u0010\"\u001a\u00020\u00152\u0008\u0008\u0002\u0010#\u001a\u00020\u0006H\u0002J\u0008\u0010$\u001a\u00020\u0015H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bX\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\'"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/function/news/SelectedNewsFragment;",
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/fragments/RxBasePageFragment;",
        "()V",
        "mCount",
        "",
        "mIsFirstCreated",
        "",
        "mIsLoadMore",
        "mListener",
        "Lcom/mimikko/mimikkoui/information_feature/function/news/SelectedNewsFragment$SelectedNewsFragmentListener;",
        "mNewsAdapter",
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;",
        "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;",
        "mNewsCenterService",
        "Lcom/mimikko/mimikkoui/information_feature/network/NewsCenterService;",
        "mRecyclerView",
        "Landroid/support/v7/widget/RecyclerView;",
        "mRefresh",
        "Landroid/support/v4/widget/SwipeRefreshLayout;",
        "mStartIndex",
        "fetchData",
        "",
        "getLayoutId",
        "initAdapter",
        "onAttach",
        "context",
        "Landroid/content/Context;",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onDetach",
        "onViewInitiated",
        "view",
        "Landroid/view/View;",
        "refreshData",
        "isLoadMore",
        "showTasks",
        "Companion",
        "SelectedNewsFragmentListener",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SelectedNewsFargment"

.field public static final cja:Lcom/mimikko/mimikkoui/information_feature/function/news/c$a;


# instance fields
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

.field private ciY:Z

.field private ciZ:Lcom/mimikko/mimikkoui/information_feature/function/news/c$b;

.field private cib:I

.field private cic:Z

.field private cie:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private mCount:I

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c$a;-><init>(Ldef/bzf;)V

    sput-object v0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cja:Lcom/mimikko/mimikkoui/information_feature/function/news/c$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ldef/bjq;-><init>()V

    const/4 v0, 0x1

    .line 30
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cic:Z

    const/16 v0, 0xa

    .line 32
    iput v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->mCount:I

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez p0, :cond_0

    const-string v0, "mNewsAdapter"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;I)V
    .locals 0

    .line 28
    iput p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cib:I

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;Landroid/support/v4/widget/SwipeRefreshLayout;)V
    .locals 0
    .param p1    # Landroid/support/v4/widget/SwipeRefreshLayout;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 28
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)V
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 28
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;Z)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ds(Z)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;ZILjava/lang/Object;)V
    .locals 0

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    .line 119
    :cond_0
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ds(Z)V

    return-void
.end method

.method private final ahD()V
    .locals 2

    .line 73
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsSpecialAdapter;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsSpecialAdapter;-><init>()V

    check-cast v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_0

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/d;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/d;-><init>()V

    check-cast v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_1

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;-><init>()V

    check-cast v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 76
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_2

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_2
    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/h;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/h;-><init>()V

    check-cast v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;)V

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_3

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_3
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news/c$c;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c$c;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)V

    check-cast v1, Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 85
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_4

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_4
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news/c$d;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c$d;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)V

    check-cast v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_5

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_5
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->co(Landroid/content/Context;)V

    return-void
.end method

.method private final ahG()V
    .locals 2

    .line 111
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news/c$h;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c$h;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public static final ahH()Lcom/mimikko/mimikkoui/information_feature/function/news/c;
    .locals 1
    .annotation runtime Ldef/bxc;
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cja:Lcom/mimikko/mimikkoui/information_feature/function/news/c$a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c$a;->ahH()Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic b(Lcom/mimikko/mimikkoui/information_feature/function/news/c;Z)V
    .locals 0

    .line 28
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cic:Z

    return-void
.end method

.method public static final synthetic b(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cic:Z

    return p0
.end method

.method public static final synthetic c(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Landroid/support/v4/widget/SwipeRefreshLayout;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

    if-nez p0, :cond_0

    const-string v0, "mRefresh"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static final synthetic c(Lcom/mimikko/mimikkoui/information_feature/function/news/c;Z)V
    .locals 0

    .line 28
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciY:Z

    return-void
.end method

.method public static final synthetic d(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)I
    .locals 0

    .line 28
    iget p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cib:I

    return p0
.end method

.method private final ds(Z)V
    .locals 4

    .line 120
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cic:Z

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 122
    iput p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cib:I

    .line 124
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciK:Ldef/axy;

    if-eqz p1, :cond_1

    const-string v0, ""

    iget v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cib:I

    iget v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->mCount:I

    const/4 v3, 0x1

    invoke-interface {p1, v0, v1, v2, v3}, Ldef/axy;->a(Ljava/lang/String;IIZ)Lio/reactivex/Observable;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 125
    :goto_0
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c$g;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/c;Landroid/content/Context;)V

    check-cast v0, Lio/reactivex/Observer;

    .line 158
    sget-object v1, Lcom/trello/rxlifecycle2/android/FragmentEvent;->DESTROY:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->a(Lcom/trello/rxlifecycle2/android/FragmentEvent;)Ldef/bnu;

    move-result-object v1

    .line 124
    invoke-static {p1, v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public static final synthetic e(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciY:Z

    return p0
.end method

.method public static final synthetic f(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ahG()V

    return-void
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

    .line 93
    invoke-super {p0, p1, p2}, Ldef/bjq;->a(Landroid/view/View;Landroid/os/Bundle;)V

    .line 94
    sget p2, Lcom/mimikko/mimikkoui/information_feature/c$i;->news_recycle_view:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const-string v0, "view.findViewById<Recycl\u2026>(R.id.news_recycle_view)"

    invoke-static {p2, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/support/v7/widget/RecyclerView;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 95
    sget p2, Lcom/mimikko/mimikkoui/information_feature/c$i;->news_swipe_refresh:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string p2, "view.findViewById<SwipeR\u2026(R.id.news_swipe_refresh)"

    invoke-static {p1, p2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 96
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez p1, :cond_0

    const-string p2, "mNewsAdapter"

    invoke-static {p2}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    new-instance p2, Lcom/mimikko/mimikkoui/information_feature/function/news/c$e;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c$e;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)V

    check-cast p2, Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    if-nez v0, :cond_1

    const-string v1, "mRecyclerView"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p1, p2, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->setOnLoadMoreListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;Landroid/support/v7/widget/RecyclerView;)V

    .line 97
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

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

    .line 98
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

    if-nez p1, :cond_3

    const-string v0, "mRefresh"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_3
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$f;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c$f;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)V

    check-cast v0, Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;

    invoke-virtual {p1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 99
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    if-nez p1, :cond_4

    const-string v0, "mRecyclerView"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_5

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_5
    check-cast v0, Landroid/support/v7/widget/RecyclerView$Adapter;

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 100
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    if-nez p1, :cond_6

    const-string v0, "mRecyclerView"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_6
    new-instance v0, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v0, Landroid/support/v7/widget/RecyclerView$LayoutManager;

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 101
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    if-nez p1, :cond_7

    const-string v0, "mRecyclerView"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_7
    new-instance v0, Ldef/bgm;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v1, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v0, v2, v1, p2, v2}, Ldef/bgm;-><init>(IIZZ)V

    check-cast v0, Landroid/support/v7/widget/RecyclerView$ItemDecoration;

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 102
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class p2, Ldef/axy;

    invoke-virtual {p1, p2}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/axy;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciK:Ldef/axy;

    return-void
.end method

.method public ahz()V
    .locals 2

    const-string v0, "SelectedNewsFargment"

    const-string v1, " SelectedNewsFragment fetchData has been invoked "

    .line 45
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    if-nez v0, :cond_0

    const-string v1, "mNewsAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->showLoading()V

    const/4 v0, 0x0

    .line 47
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ds(Z)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 51
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$l;->fragment_selected_news:I

    return v0
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 55
    invoke-super {p0, p1}, Ldef/bjq;->onAttach(Landroid/content/Context;)V

    .line 56
    instance-of v0, p1, Lcom/mimikko/mimikkoui/information_feature/function/news/c$b;

    if-eqz v0, :cond_0

    .line 57
    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/function/news/c$b;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciZ:Lcom/mimikko/mimikkoui/information_feature/function/news/c$b;

    return-void

    .line 59
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " must implement SelectedNewsFragmentListener"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Throwable;

    throw v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1    # Landroid/os/Bundle;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 64
    invoke-super {p0, p1}, Ldef/bjq;->onCreate(Landroid/os/Bundle;)V

    .line 65
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ahD()V

    .line 66
    invoke-static {}, Ldef/aya;->ahQ()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 67
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciZ:Lcom/mimikko/mimikkoui/information_feature/function/news/c$b;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c$b;->ahE()V

    :cond_0
    const/4 p1, 0x1

    .line 69
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciY:Z

    return-void
.end method

.method public onDetach()V
    .locals 1

    .line 106
    invoke-super {p0}, Ldef/bjq;->onDetach()V

    const/4 v0, 0x0

    .line 107
    check-cast v0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$b;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ciZ:Lcom/mimikko/mimikkoui/information_feature/function/news/c$b;

    return-void
.end method
