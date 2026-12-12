.class public Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "FeedbackListActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/user/feedback_list"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FeedbackListActivity"


# instance fields
.field private ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private dmn:Ldef/blo;

.field private final doW:I

.field private doX:I

.field private doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

.field private doZ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/feedback/list/a;",
            ">;"
        }
    .end annotation
.end field

.field private dpa:Z

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;

.field private page:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 28
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    const/16 v0, 0xa

    .line 32
    iput v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doW:I

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doX:I

    .line 36
    iput v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->page:I

    .line 46
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doZ:Ljava/util/List;

    .line 48
    iput-boolean v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->dpa:Z

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;)I
    .locals 0

    .line 28
    iget p0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doX:I

    return p0
.end method

.method static synthetic a(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;I)I
    .locals 0

    .line 28
    iput p1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doX:I

    return p1
.end method

.method private a(Lcom/mimikko/user/function/feedback/list/a;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "FeedbackListActivity"

    .line 198
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " toDetail = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/list/a;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/user/feedback_detail"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "feebback_issue_id"

    iget v2, p1, Lcom/mimikko/user/function/feedback/list/a;->dnE:I

    .line 200
    invoke-virtual {v0, v1, v2}, Ldef/att;->p(Ljava/lang/String;I)Ldef/att;

    move-result-object v0

    const-string v1, "feebback_issue_state"

    iget-object v2, p1, Lcom/mimikko/user/function/feedback/list/a;->dpe:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object p1, p1, Lcom/mimikko/user/function/feedback/list/a;->dpe:Ljava/lang/String;

    .line 202
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    const-string v2, "CLOSED"

    invoke-static {p1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 201
    :goto_0
    invoke-virtual {v0, v1, p1}, Ldef/att;->g(Ljava/lang/String;Z)Ldef/att;

    move-result-object p1

    .line 204
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;Z)Z
    .locals 0

    .line 28
    iput-boolean p1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->dpa:Z

    return p1
.end method

.method private synthetic aAr()V
    .locals 1

    const/4 v0, 0x0

    .line 98
    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->ft(Z)V

    return-void
.end method

.method private synthetic aAs()V
    .locals 1

    const/4 v0, 0x1

    .line 85
    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->ft(Z)V

    return-void
.end method

.method private synthetic aAt()V
    .locals 1

    const/4 v0, 0x1

    .line 76
    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->ft(Z)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;)Ljava/util/List;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doZ:Ljava/util/List;

    return-object p0
.end method

.method private ft(Z)V
    .locals 1

    .line 118
    iget-boolean v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->dpa:Z

    if-nez v0, :cond_0

    .line 119
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->fu(Z)V

    :cond_0
    return-void
.end method

.method private fu(Z)V
    .locals 3

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 124
    iget-object v1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    invoke-virtual {v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->isRefreshing()Z

    move-result v1

    if-nez v1, :cond_0

    .line 125
    iget-object v1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    invoke-virtual {v1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    :cond_0
    if-eqz p1, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    .line 127
    :cond_1
    iget v1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->page:I

    add-int/2addr v0, v1

    :goto_0
    iput v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->page:I

    const-string v0, "FeedbackListActivity"

    .line 128
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestData isRefresh = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " page = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->page:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->dmn:Ldef/blo;

    iget v1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->page:I

    const/16 v2, 0xa

    invoke-interface {v0, v1, v2}, Ldef/blo;->cg(II)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;

    invoke-direct {v1, p0, p0, p1}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;-><init>(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;Landroid/content/Context;Z)V

    .line 163
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->agL()Ldef/bnu;

    move-result-object p1

    .line 130
    invoke-static {v0, v1, p1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public static synthetic lambda$8a2KN8ABTInT0EzfbD-ozP7CIxc(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->o(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$MLZr4qcnU_UYXOGpBgsWn2Qv6BY(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->aAr()V

    return-void
.end method

.method public static synthetic lambda$X0g9EFbmlYsXlXrQ16k4grCvejA(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->aAt()V

    return-void
.end method

.method public static synthetic lambda$ZNOGRUYD1OEZX_h9ioz7jmLlMtk(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->aAs()V

    return-void
.end method

.method private synthetic o(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 88
    iget-boolean p1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->dpa:Z

    if-eqz p1, :cond_0

    return-void

    .line 91
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    invoke-virtual {p1, p3}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/feedback/list/a;

    if-eqz p1, :cond_1

    .line 93
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->a(Lcom/mimikko/user/function/feedback/list/a;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public aAq()V
    .locals 2

    .line 182
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    invoke-virtual {v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->isRefreshing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 183
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 186
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->aut()I

    move-result v0

    if-nez v0, :cond_1

    .line 187
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->auu()V

    goto :goto_0

    .line 189
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->loadMoreFail()V

    :goto_0
    return-void
.end method

.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abY()V
    .locals 5

    .line 62
    sget v0, Lcom/mimikko/user/b$i;->rlv_feedback_list:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 63
    sget v0, Lcom/mimikko/user/b$i;->feedback_list_layout_refresh:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 64
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    new-array v2, v1, [I

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v3

    invoke-virtual {v3}, Ldef/bja;->getSkinThemeColor()I

    move-result v3

    const/4 v4, 0x0

    aput v3, v2, v4

    invoke-virtual {v0, v2}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 65
    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 5

    .line 70
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->dmn:Ldef/blo;

    .line 71
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 72
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/mimikko/user/b$g;->common_padding:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    .line 73
    iget-object v2, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v3, Ldef/bgm;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v0, v1, v4}, Ldef/bgm;-><init>(IIZZ)V

    invoke-virtual {v2, v3}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 74
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/DefaultItemAnimator;

    invoke-direct {v1}, Landroid/support/v7/widget/DefaultItemAnimator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setItemAnimator(Landroid/support/v7/widget/RecyclerView$ItemAnimator;)V

    .line 75
    new-instance v0, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    iget-object v1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doZ:Ljava/util/List;

    invoke-direct {v0, v1}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;-><init>(Ljava/util/List;)V

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    .line 76
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    new-instance v1, Lcom/mimikko/user/function/feedback/list/-$$Lambda$FeedbackListActivity$X0g9EFbmlYsXlXrQ16k4grCvejA;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/list/-$$Lambda$FeedbackListActivity$X0g9EFbmlYsXlXrQ16k4grCvejA;-><init>(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 78
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method public acf()V
    .locals 3

    .line 85
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-instance v1, Lcom/mimikko/user/function/feedback/list/-$$Lambda$FeedbackListActivity$ZNOGRUYD1OEZX_h9ioz7jmLlMtk;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/list/-$$Lambda$FeedbackListActivity$ZNOGRUYD1OEZX_h9ioz7jmLlMtk;-><init>(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 87
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    new-instance v1, Lcom/mimikko/user/function/feedback/list/-$$Lambda$FeedbackListActivity$8a2KN8ABTInT0EzfbD-ozP7CIxc;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/list/-$$Lambda$FeedbackListActivity$8a2KN8ABTInT0EzfbD-ozP7CIxc;-><init>(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 97
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    new-instance v1, Lcom/mimikko/user/function/feedback/list/-$$Lambda$FeedbackListActivity$MLZr4qcnU_UYXOGpBgsWn2Qv6BY;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/list/-$$Lambda$FeedbackListActivity$MLZr4qcnU_UYXOGpBgsWn2Qv6BY;-><init>(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;)V

    iget-object v2, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->setOnLoadMoreListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;Landroid/support/v7/widget/RecyclerView;)V

    return-void
.end method

.method public aeq()V
    .locals 1

    .line 105
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->aeq()V

    .line 106
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    if-eqz v0, :cond_0

    .line 107
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->co(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public arB()V
    .locals 2

    .line 167
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    invoke-virtual {v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->isRefreshing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 168
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 171
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doZ:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doX:I

    if-ge v0, v1, :cond_1

    .line 172
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->loadMoreComplete()V

    goto :goto_0

    .line 173
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->aut()I

    move-result v0

    if-nez v0, :cond_2

    .line 174
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->auv()V

    goto :goto_0

    .line 176
    :cond_2
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->loadMoreEnd()V

    .line 178
    :goto_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->doY:Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 52
    sget v0, Lcom/mimikko/user/b$l;->activity_feedback_list:I

    return v0
.end method

.method protected onStart()V
    .locals 1

    .line 113
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onStart()V

    const/4 v0, 0x1

    .line 114
    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->ft(Z)V

    return-void
.end method
