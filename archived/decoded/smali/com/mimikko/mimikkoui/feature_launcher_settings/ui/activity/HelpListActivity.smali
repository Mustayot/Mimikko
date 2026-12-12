.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "HelpListActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/launcher_settings/help/list"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "HelpListActivity"

.field public static final cbs:I = 0x14


# instance fields
.field private cbk:Ldef/axa;

.field private cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

.field protected cbp:Lio/reactivex/disposables/CompositeDisposable;

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;

.field title:Ljava/lang/String;
    .annotation build Ldef/fc;
    .end annotation
.end field

.field typeId:Ljava/lang/String;
    .annotation build Ldef/fc;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 48
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method private synthetic acb()V
    .locals 1

    const/4 v0, 0x0

    .line 81
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->kr(I)V

    return-void
.end method

.method private aet()V
    .locals 2

    const-string v0, "HelpListActivity"

    const-string v1, "loadError..."

    .line 159
    invoke-static {v0, v1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->aut()I

    move-result v0

    if-eqz v0, :cond_0

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->loadMoreFail()V

    goto :goto_0

    .line 163
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->auu()V

    :goto_0
    return-void
.end method

.method private synthetic aeu()V
    .locals 1

    const/4 v0, 0x0

    .line 82
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->kr(I)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->aet()V

    return-void
.end method

.method private synthetic d(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 1

    .line 72
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    if-eqz p1, :cond_0

    .line 73
    iget p2, p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->type:I

    const/4 p3, 0x1

    if-ne p2, p3, :cond_0

    .line 74
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string p3, "/launcher_settings/question"

    invoke-virtual {p2, p3}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "content"

    iget-object v0, p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->summary:Ljava/lang/String;

    .line 75
    invoke-virtual {p2, p3, v0}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "title"

    iget-object p1, p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->title:Ljava/lang/String;

    .line 76
    invoke-virtual {p2, p3, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 77
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method private kr(I)V
    .locals 4

    if-lez p1, :cond_0

    add-int/lit8 v0, p1, -0x1

    goto :goto_0

    :cond_0
    move v0, p1

    .line 109
    :goto_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbk:Ldef/axa;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->typeId:Ljava/lang/String;

    const/16 v3, 0x14

    invoke-interface {v1, v2, v0, v3}, Ldef/axa;->e(Ljava/lang/String;II)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;

    invoke-direct {v1, p0, p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;Landroid/content/Context;I)V

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method public static synthetic lambda$AeaQgjVR9_lu7a-WxiCaNH67tMc(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->acb()V

    return-void
.end method

.method public static synthetic lambda$zC80Ow0sIqXeYpV-Fh0PavedYFA(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->d(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$zm0w2zQwYoYm5fo4lK1wFV9nfII(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->aeu()V

    return-void
.end method


# virtual methods
.method public abT()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public abY()V
    .locals 4

    .line 61
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->abY()V

    .line 62
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 63
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->swipe_refresh_layout:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    new-array v1, v1, [I

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 66
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->recycler_view:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 67
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {v1, p0}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 68
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 69
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    .line 70
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 71
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpListActivity$zC80Ow0sIqXeYpV-Fh0PavedYFA;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpListActivity$zC80Ow0sIqXeYpV-Fh0PavedYFA;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 81
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpListActivity$AeaQgjVR9_lu7a-WxiCaNH67tMc;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpListActivity$AeaQgjVR9_lu7a-WxiCaNH67tMc;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpListActivity$zm0w2zQwYoYm5fo4lK1wFV9nfII;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpListActivity$zm0w2zQwYoYm5fo4lK1wFV9nfII;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 95
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->aca()V

    .line 96
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->title:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->setTitle(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    .line 97
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->eP(Z)V

    .line 98
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/axa;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/axa;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbk:Ldef/axa;

    const/4 v0, 0x0

    .line 100
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->kr(I)V

    return-void
.end method

.method public aeq()V
    .locals 1

    .line 87
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->aeq()V

    .line 88
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->co(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 56
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->activity_help_list:I

    return v0
.end method

.method protected onDestroy()V
    .locals 1

    .line 169
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    .line 170
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    return-void
.end method
