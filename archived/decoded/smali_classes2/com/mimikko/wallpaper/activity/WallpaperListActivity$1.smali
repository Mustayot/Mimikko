.class Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;
.super Lcom/mimikko/common/network/c;
.source "WallpaperListActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->ft(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/wallpaper/beans/Wallpaper;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dwk:Z

.field final synthetic dww:Lcom/mimikko/wallpaper/activity/WallpaperListActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;Landroid/content/Context;Z)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->dww:Lcom/mimikko/wallpaper/activity/WallpaperListActivity;

    iput-boolean p3, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->dwk:Z

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/wallpaper/beans/Wallpaper;",
            ">;)V"
        }
    .end annotation

    .line 99
    iget-boolean v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->dwk:Z

    if-nez v0, :cond_0

    .line 100
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->dww:Lcom/mimikko/wallpaper/activity/WallpaperListActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->clearAll()V

    .line 102
    :cond_0
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->dww:Lcom/mimikko/wallpaper/activity/WallpaperListActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->addData(Ljava/util/Collection;)V

    .line 103
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->dww:Lcom/mimikko/wallpaper/activity/WallpaperListActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->aut()I

    move-result v0

    if-nez v0, :cond_1

    .line 104
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->dww:Lcom/mimikko/wallpaper/activity/WallpaperListActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->auv()V

    goto :goto_0

    .line 105
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v0, 0x30

    if-ge p1, v0, :cond_2

    .line 106
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->dww:Lcom/mimikko/wallpaper/activity/WallpaperListActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->loadMoreEnd(Z)V

    goto :goto_0

    .line 108
    :cond_2
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->dww:Lcom/mimikko/wallpaper/activity/WallpaperListActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->loadMoreComplete()V

    :goto_0
    return-void
.end method

.method public cE(Z)V
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->dww:Lcom/mimikko/wallpaper/activity/WallpaperListActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->c(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    if-nez p1, :cond_1

    .line 116
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->dww:Lcom/mimikko/wallpaper/activity/WallpaperListActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->aut()I

    move-result p1

    if-lez p1, :cond_0

    .line 117
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->dww:Lcom/mimikko/wallpaper/activity/WallpaperListActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->loadMoreFail()V

    goto :goto_0

    .line 119
    :cond_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->dww:Lcom/mimikko/wallpaper/activity/WallpaperListActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->auu()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->dww:Lcom/mimikko/wallpaper/activity/WallpaperListActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperListActivity;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 91
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$1;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
