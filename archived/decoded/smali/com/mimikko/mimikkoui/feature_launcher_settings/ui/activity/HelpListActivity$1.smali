.class Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;
.super Lcom/mimikko/common/network/c;
.source "HelpListActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->kr(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

.field final synthetic mt:I


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;Landroid/content/Context;I)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    iput p3, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->mt:I

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private static synthetic b(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;
    .locals 1

    .line 122
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->getQuestion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->getAnswer()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->asItem(Ljava/lang/String;Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$iByyq3tikwekYMoYcUES29l9o48(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->b(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 120
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 121
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpListActivity$1$iByyq3tikwekYMoYcUES29l9o48;->INSTANCE:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpListActivity$1$iByyq3tikwekYMoYcUES29l9o48;

    .line 122
    invoke-virtual {p1, v0}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p1

    .line 123
    invoke-virtual {p1}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object p1

    .line 124
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->mt:I

    if-nez v0, :cond_0

    .line 125
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->clearAll()V

    .line 127
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->aut()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 128
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    iget-object v1, v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->title:Ljava/lang/String;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->asCategory(Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 129
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->addAll(Ljava/util/Collection;)V

    goto :goto_0

    .line 131
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->addAll(Ljava/util/Collection;)V

    .line 133
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v0, 0x14

    if-ge p1, v0, :cond_2

    .line 134
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->loadMoreEnd()V

    goto :goto_1

    .line 136
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->loadMoreComplete()V

    goto :goto_1

    .line 139
    :cond_3
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->c(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)V

    :goto_1
    return-void
.end method

.method public cE(Z)V
    .locals 3

    const-string v0, "HelpListActivity"

    .line 145
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onEnd success="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->remove(Lio/reactivex/disposables/Disposable;)Z

    .line 147
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    if-nez p1, :cond_0

    .line 149
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->c(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)V

    .line 151
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setEnabled(Z)V

    .line 152
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 112
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 113
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setEnabled(Z)V

    .line 114
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->cbt:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    const-string v0, "HelpListActivity"

    const-string v1, "onStart "

    .line 115
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 109
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity$1;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
