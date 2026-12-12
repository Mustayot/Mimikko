.class public Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "WallpaperCategoryActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/wallpaper/categories"
.end annotation


# static fields
.field public static final dwg:I = 0x28

.field public static final dwh:I = 0x2


# instance fields
.field private cbp:Lio/reactivex/disposables/CompositeDisposable;

.field private ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private dwi:Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

.field private dwj:Ldef/bmi;

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 34
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private synthetic aAr()V
    .locals 1

    const/4 v0, 0x1

    .line 133
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->ft(Z)V

    return-void
.end method

.method private synthetic aDf()V
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    const/4 v0, 0x0

    .line 123
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->ft(Z)V

    return-void
.end method

.method private synthetic axk()V
    .locals 1

    const/4 v0, 0x0

    .line 130
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->ft(Z)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->dwi:Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method private ft(Z)V
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 76
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->dwi:Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    invoke-virtual {v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 77
    :goto_0
    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->dwj:Ldef/bmi;

    const/16 v3, 0x28

    invoke-interface {v2, v0, v1, v3, v0}, Ldef/bmi;->a(IIIZ)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;

    invoke-direct {v1, p0, p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;Landroid/content/Context;Z)V

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method private synthetic j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 1

    .line 125
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string v0, "/wallpaper/collections"

    invoke-virtual {p2, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string v0, "category"

    .line 126
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    invoke-virtual {p2, v0, p1}, Ldef/att;->c(Ljava/lang/String;Landroid/os/Parcelable;)Ldef/att;

    move-result-object p1

    .line 127
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic lambda$4NVENsCQYtHL8pSPap-vz2G6orc(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->axk()V

    return-void
.end method

.method public static synthetic lambda$MYa83LBy2Zq8ULe2JvB8mJh-XUw(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->aAr()V

    return-void
.end method

.method public static synthetic lambda$_WbpnOyxK-Rsbv30fv6c9FVIZ1g(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$u_Y_lKC4UDd71ZweJit-een-5zQ(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->aDf()V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 4

    const/4 v0, 0x1

    .line 54
    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->eP(Z)V

    .line 55
    sget v1, Ldef/bmh$i;->swipe_refresh:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->kf(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 56
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-array v0, v0, [I

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    const/4 v3, 0x0

    aput v2, v0, v3

    invoke-virtual {v1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 57
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/bmi;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bmi;

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->dwj:Ldef/bmi;

    .line 58
    new-instance v0, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    invoke-direct {v0, p0}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->dwi:Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    .line 59
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->dwi:Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/view/a;

    invoke-direct {v1}, Lcom/mimikko/wallpaper/view/a;-><init>()V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->setLoadMoreView(Lcom/chad/library/adapter/base/loadmore/LoadMoreView;)V

    .line 60
    sget v0, Ldef/bmh$i;->common_rcv:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 61
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/GridLayoutManager;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 62
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->dwi:Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 63
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Ldef/bmk;

    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Ldef/bmh$g;->wallpaper_category_item_space:I

    .line 64
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    invoke-direct {v1, v2}, Ldef/bmk;-><init>(I)V

    .line 63
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 69
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 70
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->dwi:Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->co(Landroid/content/Context;)V

    .line 71
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->dwi:Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->setPreLoadNumber(I)V

    const/4 v0, 0x0

    .line 72
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->ft(Z)V

    return-void
.end method

.method public acf()V
    .locals 3

    .line 121
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->dwi:Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCategoryActivity$u_Y_lKC4UDd71ZweJit-een-5zQ;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCategoryActivity$u_Y_lKC4UDd71ZweJit-een-5zQ;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 124
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->dwi:Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCategoryActivity$_WbpnOyxK-Rsbv30fv6c9FVIZ1g;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCategoryActivity$_WbpnOyxK-Rsbv30fv6c9FVIZ1g;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 129
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCategoryActivity$4NVENsCQYtHL8pSPap-vz2G6orc;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCategoryActivity$4NVENsCQYtHL8pSPap-vz2G6orc;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 132
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->dwi:Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCategoryActivity$MYa83LBy2Zq8ULe2JvB8mJh-XUw;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCategoryActivity$MYa83LBy2Zq8ULe2JvB8mJh-XUw;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)V

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->setOnLoadMoreListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;Landroid/support/v7/widget/RecyclerView;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 38
    sget v0, Ldef/bmh$l;->common_recycleview:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 47
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    .line 48
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    return-void
.end method
