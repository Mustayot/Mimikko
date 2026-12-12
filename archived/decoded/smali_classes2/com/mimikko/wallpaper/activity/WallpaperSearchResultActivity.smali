.class public Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "WallpaperSearchResultActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/wallpaper/searchresult"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "WallpaperSearchResultAc"

.field public static final dwg:I = 0x30


# instance fields
.field private ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private dxi:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

.field private dxj:Ldef/bmi;

.field private dxk:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field dxl:Ljava/lang/String;
    .annotation build Ldef/fc;
    .end annotation
.end field

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxk:Ljava/util/List;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxi:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    return-object p0
.end method

.method private synthetic aAr()V
    .locals 1

    const/4 v0, 0x1

    .line 143
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->ft(Z)V

    return-void
.end method

.method private synthetic aDf()V
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    const/4 v0, 0x0

    .line 127
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->ft(Z)V

    return-void
.end method

.method private synthetic axk()V
    .locals 1

    const/4 v0, 0x0

    .line 140
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->ft(Z)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method private ft(Z)V
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 84
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxi:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    invoke-virtual {v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 85
    :goto_0
    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxj:Ldef/bmi;

    iget-object v3, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxk:Ljava/util/List;

    const/16 v4, 0x30

    invoke-interface {v2, v3, v0, v1, v4}, Ldef/bmi;->a(Ljava/util/List;III)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;Z)V

    .line 120
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->agL()Ldef/bnu;

    move-result-object p1

    .line 85
    invoke-static {v0, v1, p1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private synthetic j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 1

    .line 131
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    .line 132
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string p3, "/wallpaper/list"

    invoke-virtual {p2, p3}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "cid"

    .line 133
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "cname"

    .line 134
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "cover"

    .line 135
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string p2, "ctype"

    const-string p3, "collection"

    .line 136
    invoke-virtual {p1, p2, p3}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 137
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic lambda$0tkg_11jRSsL21XpwxSYWRD6Xyw(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->aAr()V

    return-void
.end method

.method public static synthetic lambda$Mxvbuqq3LdTouKRmYNyhR8HDpW4(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->aDf()V

    return-void
.end method

.method public static synthetic lambda$QzcuX5SQEPDARotZaZubJdIR06E(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$pxR4tHzRA_sNTvRCj0UHouWQdbY(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->axk()V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 4

    .line 55
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 56
    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->eP(Z)V

    .line 57
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v1

    const-class v2, Ldef/bmi;

    invoke-virtual {v1, v2}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bmi;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxj:Ldef/bmi;

    .line 58
    new-instance v1, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxi:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    .line 59
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxi:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    new-instance v2, Lcom/mimikko/wallpaper/view/a;

    invoke-direct {v2}, Lcom/mimikko/wallpaper/view/a;-><init>()V

    invoke-virtual {v1, v2}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->setLoadMoreView(Lcom/chad/library/adapter/base/loadmore/LoadMoreView;)V

    .line 60
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxi:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    new-instance v2, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/g;

    invoke-direct {v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/g;-><init>()V

    invoke-virtual {v1, v2}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 61
    sget v1, Ldef/bmh$i;->swipe_refresh:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->kf(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 62
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-array v0, v0, [I

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    const/4 v3, 0x0

    aput v2, v0, v3

    invoke-virtual {v1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 63
    sget v0, Ldef/bmh$i;->common_rcv:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 64
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/GridLayoutManager;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 65
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Ldef/bmk;

    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Ldef/bmh$g;->wallpaper_category_item_space:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    invoke-direct {v1, v2}, Ldef/bmk;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 66
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxi:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method public aca()V
    .locals 3

    .line 71
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxk:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 72
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxl:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 73
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxk:Ljava/util/List;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxl:Ljava/lang/String;

    const-string v2, "\\s+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const-string v0, "WallpaperSearchResultAc"

    .line 74
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onInitData: mSearchKeys="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxk:Ljava/util/List;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    :cond_0
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 77
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxi:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->co(Landroid/content/Context;)V

    .line 78
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxi:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->setPreLoadNumber(I)V

    const/4 v0, 0x0

    .line 79
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->ft(Z)V

    return-void
.end method

.method public acf()V
    .locals 3

    .line 125
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxi:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchResultActivity$Mxvbuqq3LdTouKRmYNyhR8HDpW4;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchResultActivity$Mxvbuqq3LdTouKRmYNyhR8HDpW4;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 130
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxi:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchResultActivity$QzcuX5SQEPDARotZaZubJdIR06E;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchResultActivity$QzcuX5SQEPDARotZaZubJdIR06E;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 139
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchResultActivity$pxR4tHzRA_sNTvRCj0UHouWQdbY;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchResultActivity$pxR4tHzRA_sNTvRCj0UHouWQdbY;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 142
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->dxi:Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchResultActivity$0tkg_11jRSsL21XpwxSYWRD6Xyw;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchResultActivity$0tkg_11jRSsL21XpwxSYWRD6Xyw;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)V

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->setOnLoadMoreListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;Landroid/support/v7/widget/RecyclerView;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 50
    sget v0, Ldef/bmh$l;->common_recycleview:I

    return v0
.end method
