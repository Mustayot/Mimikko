.class public Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "WallpaperCollectionActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/wallpaper/collections"
.end annotation


# static fields
.field private static final dwg:I = 0x30

.field public static final dwh:I = 0x2


# instance fields
.field private cbp:Lio/reactivex/disposables/CompositeDisposable;

.field private ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private dwj:Ldef/bmi;

.field private dwm:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

.field public dwn:Lcom/mimikko/wallpaper/beans/WallpaperCategory;
    .annotation build Ldef/fc;
    .end annotation
.end field

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;

.field observable:Lio/reactivex/Observable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/wallpaper/beans/WallpaperCollection;",
            ">;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 39
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private synthetic aAr()V
    .locals 1

    const/4 v0, 0x1

    .line 154
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->ft(Z)V

    return-void
.end method

.method private synthetic aDf()V
    .locals 2

    .line 139
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    const/4 v0, 0x0

    .line 140
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->ft(Z)V

    return-void
.end method

.method private synthetic axk()V
    .locals 1

    const/4 v0, 0x0

    .line 151
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->ft(Z)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwm:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method private ft(Z)V
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 89
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwm:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    invoke-virtual {v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 90
    :goto_0
    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwn:Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    const/16 v3, 0x30

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwn:Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    invoke-virtual {v2}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 93
    :cond_1
    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwn:Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    if-eqz v2, :cond_3

    .line 95
    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwj:Ldef/bmi;

    iget-object v4, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwn:Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    invoke-virtual {v4}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v0, v1, v3}, Ldef/bmi;->h(Ljava/lang/String;III)Lio/reactivex/Observable;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->observable:Lio/reactivex/Observable;

    goto :goto_2

    .line 92
    :cond_2
    :goto_1
    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwj:Ldef/bmi;

    invoke-interface {v2, v0, v1, v3}, Ldef/bmi;->w(III)Lio/reactivex/Observable;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->observable:Lio/reactivex/Observable;

    .line 97
    :cond_3
    :goto_2
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->observable:Lio/reactivex/Observable;

    if-nez v1, :cond_4

    .line 98
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    invoke-virtual {p1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void

    .line 101
    :cond_4
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->observable:Lio/reactivex/Observable;

    new-instance v1, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity$1;

    invoke-direct {v1, p0, p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity$1;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;Landroid/content/Context;Z)V

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method private synthetic j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 1

    .line 142
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    .line 143
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string p3, "/wallpaper/list"

    invoke-virtual {p2, p3}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "cid"

    .line 144
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "cname"

    .line 145
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "cover"

    .line 146
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string p2, "ctype"

    const-string p3, "collection"

    .line 147
    invoke-virtual {p1, p2, p3}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 148
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic lambda$329sfOgGRf_Z7NtGIR0OxZhOahM(Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->axk()V

    return-void
.end method

.method public static synthetic lambda$GCXZm4sCki0H_TfscYMfpyKszvI(Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->aAr()V

    return-void
.end method

.method public static synthetic lambda$LA7c10lBv07iIiLFO1whWDl-RBU(Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->aDf()V

    return-void
.end method

.method public static synthetic lambda$uOCLTcZVJF7bLNVo9nDpIx8BmDg(Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 5

    .line 62
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 63
    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->eP(Z)V

    .line 64
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwn:Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    if-eqz v1, :cond_0

    .line 65
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwn:Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    invoke-virtual {v1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 67
    :cond_0
    sget v1, Ldef/bmh$i;->swipe_refresh:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->kf(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 68
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-array v2, v0, [I

    const/4 v3, 0x0

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v4

    invoke-virtual {v4}, Ldef/bja;->getSkinThemeColor()I

    move-result v4

    aput v4, v2, v3

    invoke-virtual {v1, v2}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 69
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v1

    const-class v2, Ldef/bmi;

    invoke-virtual {v1, v2}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bmi;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwj:Ldef/bmi;

    .line 70
    new-instance v1, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwm:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    .line 71
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwm:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    new-instance v2, Lcom/mimikko/wallpaper/view/a;

    invoke-direct {v2}, Lcom/mimikko/wallpaper/view/a;-><init>()V

    invoke-virtual {v1, v2}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->setLoadMoreView(Lcom/chad/library/adapter/base/loadmore/LoadMoreView;)V

    .line 72
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwm:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    invoke-virtual {v1, v0}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->setEnableLoadMore(Z)V

    .line 73
    sget v0, Ldef/bmh$i;->common_rcv:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 74
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/GridLayoutManager;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 75
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwm:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 76
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Ldef/bmk;

    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Ldef/bmh$g;->wallpaper_category_item_space:I

    .line 77
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    invoke-direct {v1, v2}, Ldef/bmk;-><init>(I)V

    .line 76
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 82
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 83
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwm:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->setPreLoadNumber(I)V

    .line 84
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwm:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->co(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 85
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->ft(Z)V

    return-void
.end method

.method public acf()V
    .locals 3

    .line 138
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwm:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCollectionActivity$LA7c10lBv07iIiLFO1whWDl-RBU;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCollectionActivity$LA7c10lBv07iIiLFO1whWDl-RBU;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 141
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwm:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCollectionActivity$uOCLTcZVJF7bLNVo9nDpIx8BmDg;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCollectionActivity$uOCLTcZVJF7bLNVo9nDpIx8BmDg;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 150
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCollectionActivity$329sfOgGRf_Z7NtGIR0OxZhOahM;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCollectionActivity$329sfOgGRf_Z7NtGIR0OxZhOahM;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 153
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->dwm:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCollectionActivity$GCXZm4sCki0H_TfscYMfpyKszvI;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperCollectionActivity$GCXZm4sCki0H_TfscYMfpyKszvI;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;)V

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->setOnLoadMoreListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;Landroid/support/v7/widget/RecyclerView;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 46
    sget v0, Ldef/bmh$l;->common_recycleview:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 55
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    .line 56
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    return-void
.end method
