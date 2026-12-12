.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "HelpActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/launcher_settings/help/main"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "HelpActivity"


# instance fields
.field private cbk:Ldef/axa;

.field private cbl:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;

.field private cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

.field private cbo:Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;

.field protected cbp:Lio/reactivex/disposables/CompositeDisposable;

.field private cbq:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;",
            ">;>;"
        }
    .end annotation
.end field

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 55
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    .line 60
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity$1;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity$1;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbq:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;
    .locals 1

    .line 195
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->getQuestion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->getAnswer()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->asItem(Ljava/lang/String;Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;
    .locals 1

    .line 191
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;->getHelpEntryTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;->getHelpEntryTypeId()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->asCateItem(Ljava/lang/String;Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbl:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbo:Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;

    return-object p0
.end method

.method private a(Lcom/mimikko/common/bean/d;Lcom/mimikko/common/bean/d;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/d<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;",
            ">;>;",
            "Lcom/mimikko/common/bean/d<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;",
            ">;>;)",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;",
            ">;"
        }
    .end annotation

    .line 186
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->b(Lcom/mimikko/common/bean/d;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->b(Lcom/mimikko/common/bean/d;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 190
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/common/bean/d;->XB()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$7BuC9JuSrO0v67E-gMs_k1RIVSA;->INSTANCE:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$7BuC9JuSrO0v67E-gMs_k1RIVSA;

    .line 191
    invoke-virtual {p1, v0}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p1

    .line 192
    invoke-virtual {p1}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object p1

    .line 194
    invoke-virtual {p2}, Lcom/mimikko/common/bean/d;->XB()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/common/bean/f;

    invoke-virtual {p2}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p2

    sget-object v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$n7nHPip8PYCLOpBw1XRXZLKi6ws;->INSTANCE:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$n7nHPip8PYCLOpBw1XRXZLKi6ws;

    .line 195
    invoke-virtual {p2, v0}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p2

    .line 196
    invoke-virtual {p2}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object p2

    .line 198
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "\u95ee\u9898\u5206\u7c7b"

    .line 199
    invoke-static {v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->asCategory(Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 200
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const-string p1, "\u5e38\u89c1\u95ee\u9898"

    .line 201
    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->asCategory(Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 202
    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private synthetic aO(Landroid/view/View;)V
    .locals 2

    .line 223
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbl:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;

    if-nez p1, :cond_0

    .line 224
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbk:Ldef/axa;

    invoke-interface {p1}, Ldef/axa;->aec()Lio/reactivex/Observable;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbq:Lcom/mimikko/common/network/c;

    invoke-static {p1, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void

    .line 228
    :cond_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/launcher_settings/question"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v0, "content"

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbl:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;

    .line 229
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->getAnswer()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v0, "title"

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbl:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;

    .line 230
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->getQuestion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 231
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic acc()V
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 115
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->aer()V

    return-void
.end method

.method private aer()V
    .locals 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbk:Ldef/axa;

    const/16 v2, 0x14

    const/4 v3, 0x0

    invoke-interface {v1, v3, v2}, Ldef/axa;->bj(II)Lio/reactivex/Observable;

    move-result-object v1

    iget-object v4, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbk:Ldef/axa;

    invoke-interface {v4, v3, v2}, Ldef/axa;->bk(II)Lio/reactivex/Observable;

    move-result-object v2

    new-instance v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$mpEl0KNfPEX0Q1BZE7T2Du-inOQ;

    invoke-direct {v3, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$mpEl0KNfPEX0Q1BZE7T2Du-inOQ;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)V

    invoke-static {v1, v2, v3}, Lio/reactivex/Observable;->zip(Lio/reactivex/ObservableSource;Lio/reactivex/ObservableSource;Lio/reactivex/functions/BiFunction;)Lio/reactivex/Observable;

    move-result-object v1

    .line 163
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v1

    .line 164
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$Uzw7ewC8WBRwP4lJK5m5OHrzHe0;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$Uzw7ewC8WBRwP4lJK5m5OHrzHe0;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)V

    new-instance v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$WnufuI7vW0I5_mr77hRAXaDSy54;

    invoke-direct {v3, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$WnufuI7vW0I5_mr77hRAXaDSy54;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)V

    new-instance v4, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$K5HcrzC8wf-AhFZRqM1rHxofKek;

    invoke-direct {v4, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$K5HcrzC8wf-AhFZRqM1rHxofKek;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)V

    .line 165
    invoke-virtual {v1, v2, v3, v4}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Action;)Lio/reactivex/disposables/Disposable;

    move-result-object v1

    .line 161
    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbk:Ldef/axa;

    invoke-interface {v0}, Ldef/axa;->aec()Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbq:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method private synthetic aes()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "HelpActivity"

    const-string v1, "load complete"

    .line 176
    invoke-static {v0, v1}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method

.method private synthetic ao(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "HelpActivity"

    .line 166
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "data="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->clearAll()V

    .line 168
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->addAll(Ljava/util/Collection;)V

    return-void
.end method

.method private b(Lcom/mimikko/common/bean/d;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/mimikko/common/bean/d<",
            "Lcom/mimikko/common/bean/f<",
            "TT;>;>;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 210
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/common/bean/d;->getCode()I

    move-result v1

    if-eqz v1, :cond_1

    .line 211
    invoke-virtual {p1}, Lcom/mimikko/common/bean/d;->getCode()I

    move-result p1

    invoke-static {p0, p1}, Lcom/mimikko/common/network/ErrorCode;->n(Landroid/content/Context;I)V

    return v0

    .line 214
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/common/bean/d;->XB()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Lcom/mimikko/common/bean/d;->XB()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return p1

    :cond_3
    :goto_0
    return v0
.end method

.method private synthetic bb(Landroid/view/View;)V
    .locals 1

    .line 154
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/feedback"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic c(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 1

    .line 120
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    if-eqz p1, :cond_1

    .line 122
    iget p2, p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->type:I

    const/4 p3, 0x2

    if-ne p2, p3, :cond_0

    .line 123
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string p3, "/launcher_settings/help/list"

    invoke-virtual {p2, p3}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "typeId"

    iget-object v0, p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->typeId:Ljava/lang/String;

    .line 124
    invoke-virtual {p2, p3, v0}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "title"

    iget-object p1, p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->title:Ljava/lang/String;

    .line 125
    invoke-virtual {p2, p3, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const p2, 0x8000

    .line 126
    invoke-virtual {p1, p2}, Ldef/att;->jm(I)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    goto :goto_0

    .line 127
    :cond_0
    iget p2, p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->type:I

    const/4 p3, 0x1

    if-ne p2, p3, :cond_1

    .line 128
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string p3, "/launcher_settings/question"

    invoke-virtual {p2, p3}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "content"

    iget-object v0, p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->summary:Ljava/lang/String;

    .line 129
    invoke-virtual {p2, p3, v0}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "title"

    iget-object p1, p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->title:Ljava/lang/String;

    .line 130
    invoke-virtual {p2, p3, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 131
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static synthetic lambda$7BuC9JuSrO0v67E-gMs_k1RIVSA(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$AoH8HKRLJAHl0KULMyrmou9M8XQ(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->aO(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$K5HcrzC8wf-AhFZRqM1rHxofKek(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->aes()V

    return-void
.end method

.method public static synthetic lambda$UkQD8-n13IqjydedkYFbGe1Spjc(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->aer()V

    return-void
.end method

.method public static synthetic lambda$Uzw7ewC8WBRwP4lJK5m5OHrzHe0(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->ao(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic lambda$WnufuI7vW0I5_mr77hRAXaDSy54(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->p(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$cokpBsvJ3lWCKipdsqqSGjS6FWM(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->bb(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$lCUpDdKvB0VCrQlaftzRNpvjdpM(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->c(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$mOnJogodcT3mnCto_TFM91UezMQ(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->acc()V

    return-void
.end method

.method public static synthetic lambda$mpEl0KNfPEX0Q1BZE7T2Du-inOQ(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;Lcom/mimikko/common/bean/d;Lcom/mimikko/common/bean/d;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->a(Lcom/mimikko/common/bean/d;Lcom/mimikko/common/bean/d;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$n7nHPip8PYCLOpBw1XRXZLKi6ws(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    move-result-object p0

    return-object p0
.end method

.method private synthetic p(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "HelpActivity"

    const-string v1, "error"

    .line 170
    invoke-static {v0, v1, p1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 171
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->aut()I

    move-result p1

    if-nez p1, :cond_0

    .line 172
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->auu()V

    .line 174
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method


# virtual methods
.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abY()V
    .locals 4

    .line 97
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->abY()V

    .line 98
    new-instance v0, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbo:Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;

    .line 99
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbo:Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;->setRatio(F)V

    .line 100
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbo:Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->swipe_refresh_layout:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 104
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    new-array v1, v1, [I

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 105
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$UkQD8-n13IqjydedkYFbGe1Spjc;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$UkQD8-n13IqjydedkYFbGe1Spjc;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 107
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->recycler_view:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {v1, p0}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 109
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/c;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 110
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    .line 111
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 112
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbo:Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->setHeaderView(Landroid/view/View;)I

    .line 113
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$mOnJogodcT3mnCto_TFM91UezMQ;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$mOnJogodcT3mnCto_TFM91UezMQ;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 119
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$lCUpDdKvB0VCrQlaftzRNpvjdpM;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$lCUpDdKvB0VCrQlaftzRNpvjdpM;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    return-void
.end method

.method public aca()V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 149
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/axa;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/axa;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbk:Ldef/axa;

    .line 151
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 152
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->aer()V

    .line 154
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_feedback:I

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$cokpBsvJ3lWCKipdsqqSGjS6FWM;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$cokpBsvJ3lWCKipdsqqSGjS6FWM;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->b(ILandroid/view/View$OnClickListener;)V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 222
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbo:Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$AoH8HKRLJAHl0KULMyrmou9M8XQ;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$AoH8HKRLJAHl0KULMyrmou9M8XQ;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public aeq()V
    .locals 1

    .line 140
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->aeq()V

    .line 141
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    if-eqz v0, :cond_0

    .line 142
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbn:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->co(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 92
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->activity_help:I

    return v0
.end method

.method protected onDestroy()V
    .locals 1

    .line 237
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    .line 238
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    return-void
.end method
