.class public final Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "DailyAmwayListActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/information/dailyAmwayList"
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
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0006\u0008\u0007\u0018\u0000 \u001a2\u00020\u0001:\u0001\u001aB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0012\u001a\u00020\u0011H\u0014J\u0008\u0010\u0013\u001a\u00020\u0008H\u0016J\u0008\u0010\u0014\u001a\u00020\u0015H\u0016J\u0008\u0010\u0016\u001a\u00020\u0015H\u0016J\u0008\u0010\u0017\u001a\u00020\u0015H\u0016J\u0010\u0010\u0018\u001a\u00020\u00152\u0006\u0010\u0019\u001a\u00020\u0008H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\nX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;",
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;",
        "()V",
        "mAdapter",
        "Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;",
        "mAmwayService",
        "Lcom/mimikko/mimikkoui/information_feature/network/NewsCenterService;",
        "mIsLoadMore",
        "",
        "mObserver",
        "Lcom/mimikko/common/network/BaseObserver;",
        "Lcom/mimikko/mimikkoui/information_feature/function/amway/SimpleDailyAmwayModel;",
        "mRecycleView",
        "Landroid/support/v7/widget/RecyclerView;",
        "mRefresh",
        "Landroid/support/v4/widget/SwipeRefreshLayout;",
        "mStartIndex",
        "",
        "getLayoutId",
        "needManiViewPaddingTop",
        "onInitData",
        "",
        "onInitListener",
        "onInitView",
        "refreshData",
        "isLoadMode",
        "Companion",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "DailyAmwayListActivity"
    .annotation build Ldef/cka;
    .end annotation
.end field

.field public static final cif:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$a;


# instance fields
.field private ceY:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/mimikkoui/information_feature/function/amway/a;",
            ">;"
        }
    .end annotation
.end field

.field private chZ:Ldef/axy;

.field private cia:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

.field private cib:I

.field private cic:Z

.field private cid:Landroid/support/v7/widget/RecyclerView;

.field private cie:Landroid/support/v4/widget/SwipeRefreshLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$a;-><init>(Ldef/bzf;)V

    sput-object v0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cif:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    const/4 v0, 0x1

    .line 39
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cic:Z

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;I)V
    .locals 0

    .line 29
    iput p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cib:I

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;Landroid/support/v4/widget/SwipeRefreshLayout;)V
    .locals 0
    .param p1    # Landroid/support/v4/widget/SwipeRefreshLayout;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 29
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;)V
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 29
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cia:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;Z)V
    .locals 0

    .line 29
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cic:Z

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cic:Z

    return p0
.end method

.method public static final synthetic b(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 29
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cia:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    if-nez p0, :cond_0

    const-string v0, "mAdapter"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static final synthetic b(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;Z)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->ds(Z)V

    return-void
.end method

.method public static final synthetic c(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 29
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

    if-nez p0, :cond_0

    const-string v0, "mRefresh"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static final synthetic d(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cib:I

    return p0
.end method

.method private final ds(Z)V
    .locals 2

    .line 132
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cic:Z

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 134
    iput p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cib:I

    :cond_0
    const-string p1, "DailyAmwayListActivity"

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "refreshData startIndex is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cib:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->chZ:Ldef/axy;

    if-nez p1, :cond_1

    const-string v0, "mAmwayService"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cib:I

    const/16 v1, 0xa

    invoke-interface {p1, v0, v1}, Ldef/axy;->bp(II)Lio/reactivex/Observable;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->ceY:Lcom/mimikko/common/network/c;

    if-nez v0, :cond_2

    const-string v1, "mObserver"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_2
    check-cast v0, Lio/reactivex/Observer;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->agL()Ldef/bnu;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method


# virtual methods
.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abY()V
    .locals 5

    const/4 v0, 0x1

    .line 52
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->eP(Z)V

    .line 53
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cia:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    .line 54
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cia:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    if-nez v1, :cond_0

    const-string v3, "mAdapter"

    invoke-static {v3}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    new-instance v3, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/d;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/d;-><init>()V

    check-cast v3, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 55
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cia:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    if-nez v1, :cond_1

    const-string v3, "mAdapter"

    invoke-static {v3}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    new-instance v3, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;-><init>()V

    check-cast v3, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 56
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cia:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    if-nez v1, :cond_2

    const-string v3, "mAdapter"

    invoke-static {v3}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_2
    new-instance v3, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/h;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/h;-><init>()V

    check-cast v3, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;)V

    .line 57
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cia:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    if-nez v1, :cond_3

    const-string v3, "mAdapter"

    invoke-static {v3}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_3
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->showLoading()V

    .line 58
    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$i;->amway_list_rcv:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v3, "findViewById(R.id.amway_list_rcv)"

    invoke-static {v1, v3}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/support/v7/widget/RecyclerView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cid:Landroid/support/v7/widget/RecyclerView;

    .line 59
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cid:Landroid/support/v7/widget/RecyclerView;

    if-nez v1, :cond_4

    const-string v3, "mRecycleView"

    invoke-static {v3}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_4
    iget-object v3, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cia:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    if-nez v3, :cond_5

    const-string v4, "mAdapter"

    invoke-static {v4}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_5
    check-cast v3, Landroid/support/v7/widget/RecyclerView$Adapter;

    invoke-virtual {v1, v3}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 60
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cid:Landroid/support/v7/widget/RecyclerView;

    if-nez v1, :cond_6

    const-string v3, "mRecycleView"

    invoke-static {v3}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_6
    new-instance v3, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {v3, v2}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v3, Landroid/support/v7/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1, v3}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 61
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cid:Landroid/support/v7/widget/RecyclerView;

    if-nez v1, :cond_7

    const-string v3, "mRecycleView"

    invoke-static {v3}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_7
    new-instance v3, Ldef/bgm;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v2, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v3, v2}, Ldef/bgm;-><init>(I)V

    check-cast v3, Landroid/support/v7/widget/RecyclerView$ItemDecoration;

    invoke-virtual {v1, v3}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 62
    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$i;->amway_swipe_refresh:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "findViewById(R.id.amway_swipe_refresh)"

    invoke-static {v1, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 63
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

    if-nez v1, :cond_8

    const-string v2, "mRefresh"

    invoke-static {v2}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_8
    new-array v0, v0, [I

    const/4 v2, 0x0

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v3

    const-string v4, "SkinManager.getInstance()"

    invoke-static {v3, v4}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Ldef/bja;->getSkinThemeColor()I

    move-result v3

    aput v3, v0, v2

    invoke-virtual {v1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cid:Landroid/support/v7/widget/RecyclerView;

    if-nez v0, :cond_9

    const-string v1, "mRecycleView"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_9
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$g;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$g;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public aca()V
    .locals 3

    .line 70
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v1

    const-class v2, Ldef/axy;

    invoke-virtual {v1, v2}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "ApiTool.getRetrofit(this\u2026enterService::class.java)"

    invoke-static {v1, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ldef/axy;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->chZ:Ldef/axy;

    .line 71
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;Landroid/content/Context;)V

    check-cast v1, Lcom/mimikko/common/network/c;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->ceY:Lcom/mimikko/common/network/c;

    const/4 v0, 0x0

    .line 105
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->ds(Z)V

    return-void
.end method

.method public acf()V
    .locals 4

    .line 109
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cia:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    if-nez v0, :cond_0

    const-string v1, "mAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$c;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$c;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)V

    check-cast v1, Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V

    .line 123
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cia:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    if-nez v0, :cond_1

    const-string v1, "mAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$d;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$d;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)V

    check-cast v1, Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cid:Landroid/support/v7/widget/RecyclerView;

    if-nez v2, :cond_2

    const-string v3, "mRecycleView"

    invoke-static {v3}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->setOnLoadMoreListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;Landroid/support/v7/widget/RecyclerView;)V

    .line 124
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cie:Landroid/support/v4/widget/SwipeRefreshLayout;

    if-nez v0, :cond_3

    const-string v1, "mRefresh"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_3
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$e;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$e;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)V

    check-cast v1, Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 125
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->cia:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    if-nez v0, :cond_4

    const-string v1, "mAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_4
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$f;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$f;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)V

    check-cast v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 44
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$l;->activity_daily_amway_list:I

    return v0
.end method
