.class public Lcom/mimikko/wallpaper/activity/WallpaperListActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "WallpaperListActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/wallpaper/list"
.end annotation


# static fields
.field public static final dwh:I = 0x3

.field public static final dws:Ljava/lang/String; = "collection"

.field public static final dwt:Ljava/lang/String; = "category"


# instance fields
.field private final COUNT:I

.field private cbp:Lio/reactivex/disposables/CompositeDisposable;

.field cover:Ljava/lang/String;
    .annotation build Ldef/fc;
        name = "cover"
    .end annotation
.end field

.field private ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private dwj:Ldef/bmi;

.field dwp:Ljava/lang/String;
    .annotation build Ldef/fc;
        name = "cid"
    .end annotation
.end field

.field dwq:Ljava/lang/String;
    .annotation build Ldef/fc;
        name = "cname"
    .end annotation
.end field

.field dwr:Ljava/lang/String;
    .annotation build Ldef/fc;
        name = "ctype"
    .end annotation
.end field

.field private final dwu:I

.field private dwv:Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StaticFieldLeak"
        }
    .end annotation
.end field

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;

.field private observable:Lio/reactivex/Observable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/wallpaper/beans/Wallpaper;",
            ">;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    const/16 v0, 0x1bd3

    .line 47
    iput v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwu:I

    const/16 v0, 0x30

    .line 49
    iput v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->COUNT:I

    .line 56
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private synthetic aAr()V
    .locals 1

    const/4 v0, 0x1

    .line 149
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->ft(Z)V

    return-void
.end method

.method private synthetic aDf()V
    .locals 2

    .line 129
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    const/4 v0, 0x0

    .line 130
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->ft(Z)V

    return-void
.end method

.method private synthetic aDg()V
    .locals 1

    const/4 v0, 0x0

    .line 150
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->ft(Z)V

    return-void
.end method

.method private synthetic aL(Landroid/view/View;)V
    .locals 3

    .line 133
    new-instance p1, Lcom/mimikko/common/bean/ShareInfo;

    invoke-direct {p1}, Lcom/mimikko/common/bean/ShareInfo;-><init>()V

    .line 134
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->cover:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/mimikko/common/bean/ShareInfo;->ev(Ljava/lang/String;)V

    const-string v0, "\u6765\u81ea\u517d\u8033\u684c\u9762\u7684\u58c1\u7eb8\u4e13\u8f91"

    .line 135
    invoke-virtual {p1, v0}, Lcom/mimikko/common/bean/ShareInfo;->setTitle(Ljava/lang/String;)V

    .line 136
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwq:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/mimikko/common/bean/ShareInfo;->setDescription(Ljava/lang/String;)V

    .line 137
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwq:Ljava/lang/String;

    invoke-static {v0}, Ldef/bgw;->il(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 138
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://www.mimikko.cn/wallpaper/list?cid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwp:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&cname="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&ctype="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwr:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&cover="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->cover:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/common/bean/ShareInfo;->ew(Ljava/lang/String;)V

    .line 139
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/share/main"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "shareInfo"

    .line 140
    invoke-virtual {v0, v1, p1}, Ldef/att;->c(Ljava/lang/String;Landroid/os/Parcelable;)Ldef/att;

    move-result-object p1

    const/16 v0, 0x1bd3

    .line 141
    invoke-virtual {p1, p0, v0}, Ldef/att;->o(Landroid/content/Context;I)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwv:Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method private ft(Z)V
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 85
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwv:Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    invoke-virtual {v1}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-string v2, "collection"

    .line 86
    iget-object v3, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwr:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/16 v3, 0x30

    if-eqz v2, :cond_1

    .line 87
    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwj:Ldef/bmi;

    iget-object v4, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwp:Ljava/lang/String;

    invoke-interface {v2, v4, v0, v1, v3}, Ldef/bmi;->f(Ljava/lang/String;III)Lio/reactivex/Observable;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->observable:Lio/reactivex/Observable;

    goto :goto_1

    .line 89
    :cond_1
    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwj:Ldef/bmi;

    iget-object v4, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwp:Ljava/lang/String;

    invoke-interface {v2, v4, v0, v1, v3}, Ldef/bmi;->g(Ljava/lang/String;III)Lio/reactivex/Observable;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->observable:Lio/reactivex/Observable;

    .line 91
    :goto_1
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->observable:Lio/reactivex/Observable;

    new-instance v1, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;

    invoke-direct {v1, p0, p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;Landroid/content/Context;Z)V

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method public static synthetic lambda$GEjR74Vg7sEdb5mSd_mCN8T4aDo(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->aDf()V

    return-void
.end method

.method public static synthetic lambda$LGQbv0zPsbL2upkpyid62s1L9Gs(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->aL(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$Zb1agYE-BRVAXTSikhqbrC7E4cU(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->aDg()V

    return-void
.end method

.method public static synthetic lambda$dPBr2poXAvtu1frW7H7a6wSVQbA(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->o(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$niPHg9w_Juq_IRBQU3yVWRpFRUo(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->aAr()V

    return-void
.end method

.method private synthetic o(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 1

    .line 143
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string p2, "/wallpaper/picker"

    invoke-virtual {p1, p2}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string p2, "position"

    .line 144
    invoke-virtual {p1, p2, p3}, Ldef/att;->p(Ljava/lang/String;I)Ldef/att;

    move-result-object p1

    const-string p2, "data_list"

    new-instance p3, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwv:Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    .line 145
    invoke-virtual {v0}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->getData()Ljava/util/List;

    move-result-object v0

    invoke-direct {p3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1, p2, p3}, Ldef/att;->g(Ljava/lang/String;Ljava/util/ArrayList;)Ldef/att;

    move-result-object p1

    .line 146
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 5

    .line 60
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 61
    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->eP(Z)V

    .line 62
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwq:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 63
    sget v1, Ldef/bmh$i;->common_rcv:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->kf(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/RecyclerView;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 64
    sget v1, Ldef/bmh$i;->swipe_refresh:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->kf(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 65
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-array v0, v0, [I

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    const/4 v3, 0x0

    aput v2, v0, v3

    invoke-virtual {v1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 66
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v4, 0x3

    invoke-direct {v1, v2, v4}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 67
    new-instance v0, Ldef/bmk;

    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/bmh$g;->wallpaper_list_item_space:I

    .line 68
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    invoke-direct {v0, v1}, Ldef/bmk;-><init>(I)V

    .line 69
    invoke-virtual {v0, v3}, Ldef/bmk;->fI(Z)Ldef/bmk;

    .line 70
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 75
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/bmi;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bmi;

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwj:Ldef/bmi;

    .line 76
    new-instance v0, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    invoke-direct {v0, p0}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwv:Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    .line 77
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 78
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwv:Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->co(Landroid/content/Context;)V

    .line 79
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwv:Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->setPreLoadNumber(I)V

    const/4 v0, 0x0

    .line 80
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->ft(Z)V

    .line 81
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwv:Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method public acf()V
    .locals 3

    .line 128
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwv:Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperListActivity$GEjR74Vg7sEdb5mSd_mCN8T4aDo;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperListActivity$GEjR74Vg7sEdb5mSd_mCN8T4aDo;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 132
    sget v0, Ldef/bmh$h;->ic_action_bar_share:I

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperListActivity$LGQbv0zPsbL2upkpyid62s1L9Gs;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperListActivity$LGQbv0zPsbL2upkpyid62s1L9Gs;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->c(ILandroid/view/View$OnClickListener;)V

    .line 143
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwv:Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperListActivity$dPBr2poXAvtu1frW7H7a6wSVQbA;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperListActivity$dPBr2poXAvtu1frW7H7a6wSVQbA;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 148
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwv:Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/view/a;

    invoke-direct {v1}, Lcom/mimikko/wallpaper/view/a;-><init>()V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->setLoadMoreView(Lcom/chad/library/adapter/base/loadmore/LoadMoreView;)V

    .line 149
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwv:Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperListActivity$niPHg9w_Juq_IRBQU3yVWRpFRUo;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperListActivity$niPHg9w_Juq_IRBQU3yVWRpFRUo;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)V

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->setOnLoadMoreListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;Landroid/support/v7/widget/RecyclerView;)V

    .line 150
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperListActivity$Zb1agYE-BRVAXTSikhqbrC7E4cU;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperListActivity$Zb1agYE-BRVAXTSikhqbrC7E4cU;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 155
    sget v0, Ldef/bmh$l;->common_recycleview:I

    return v0
.end method

.method protected onDestroy()V
    .locals 1

    .line 160
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    .line 161
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    return-void
.end method
