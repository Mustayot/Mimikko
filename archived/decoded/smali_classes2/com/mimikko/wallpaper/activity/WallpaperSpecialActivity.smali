.class public Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "WallpaperSpecialActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/wallpaper/special"
.end annotation


# static fields
.field public static final dwg:I = 0x30


# instance fields
.field private cbp:Lio/reactivex/disposables/CompositeDisposable;

.field private ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private dwj:Ldef/bmi;

.field private dxG:Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 41
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private synthetic aAr()V
    .locals 1

    const/4 v0, 0x1

    .line 133
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->ft(Z)V

    return-void
.end method

.method private synthetic aDf()V
    .locals 1

    const/4 v0, 0x0

    .line 119
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->ft(Z)V

    return-void
.end method

.method private synthetic axk()V
    .locals 1

    const/4 v0, 0x0

    .line 130
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->ft(Z)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->dxG:Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method private ft(Z)V
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 78
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->dxG:Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;

    invoke-virtual {v1}, Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 79
    :goto_0
    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->dwj:Ldef/bmi;

    const/16 v3, 0x30

    const/4 v4, 0x1

    invoke-interface {v2, v0, v1, v3, v4}, Ldef/bmi;->a(IIIZ)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity$1;

    invoke-direct {v1, p0, p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity$1;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;Landroid/content/Context;Z)V

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method private synthetic j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 1

    .line 121
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    .line 122
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string p3, "/wallpaper/list"

    invoke-virtual {p2, p3}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "cid"

    .line 123
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "cname"

    .line 124
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "cover"

    .line 125
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string p2, "ctype"

    const-string p3, "category"

    .line 126
    invoke-virtual {p1, p2, p3}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 127
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic lambda$II07KxAk4dJRPx4-c9KzzZ0pdYk(Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->axk()V

    return-void
.end method

.method public static synthetic lambda$OByjKe7eQp4QDYhxS1x_EiIGl7o(Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->aDf()V

    return-void
.end method

.method public static synthetic lambda$YDOgkj4_R95niqY1poRbRo_Jrgk(Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->aAr()V

    return-void
.end method

.method public static synthetic lambda$ptVV40dORfLEdIB2XMucJProZz4(Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 5

    .line 56
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 57
    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->eP(Z)V

    .line 58
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v1

    const-class v2, Ldef/bmi;

    invoke-virtual {v1, v2}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bmi;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->dwj:Ldef/bmi;

    .line 59
    new-instance v1, Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->dxG:Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;

    .line 60
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->dxG:Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;

    new-instance v2, Lcom/mimikko/wallpaper/view/a;

    invoke-direct {v2}, Lcom/mimikko/wallpaper/view/a;-><init>()V

    invoke-virtual {v1, v2}, Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;->setLoadMoreView(Lcom/chad/library/adapter/base/loadmore/LoadMoreView;)V

    .line 61
    sget v1, Ldef/bmh$i;->swipe_refresh:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->kf(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 62
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-array v2, v0, [I

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v3

    invoke-virtual {v3}, Ldef/bja;->getSkinThemeColor()I

    move-result v3

    const/4 v4, 0x0

    aput v3, v2, v4

    invoke-virtual {v1, v2}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 63
    sget v1, Ldef/bmh$i;->common_rcv:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->kf(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/RecyclerView;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 64
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {v2, p0, v0, v4}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 65
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->dxG:Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 66
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity$a;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, p0, v2}, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity$a;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;I)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 72
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->dxG:Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;->co(Landroid/content/Context;)V

    .line 73
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->dxG:Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;->setPreLoadNumber(I)V

    const/4 v0, 0x0

    .line 74
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->ft(Z)V

    return-void
.end method

.method public acf()V
    .locals 3

    .line 118
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->dxG:Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSpecialActivity$OByjKe7eQp4QDYhxS1x_EiIGl7o;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSpecialActivity$OByjKe7eQp4QDYhxS1x_EiIGl7o;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 120
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->dxG:Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSpecialActivity$ptVV40dORfLEdIB2XMucJProZz4;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSpecialActivity$ptVV40dORfLEdIB2XMucJProZz4;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 129
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSpecialActivity$II07KxAk4dJRPx4-c9KzzZ0pdYk;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSpecialActivity$II07KxAk4dJRPx4-c9KzzZ0pdYk;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 132
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->dxG:Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSpecialActivity$YDOgkj4_R95niqY1poRbRo_Jrgk;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSpecialActivity$YDOgkj4_R95niqY1poRbRo_Jrgk;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;)V

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/wallpaper/adapters/WallpaperSpecialAdapter;->setOnLoadMoreListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;Landroid/support/v7/widget/RecyclerView;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 45
    sget v0, Ldef/bmh$l;->common_recycleview:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 139
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 142
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onBackPressed()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 147
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    .line 148
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    return-void
.end method
