.class Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;
.super Lcom/mimikko/common/network/c;
.source "WallpaperCategoryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->ft(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/wallpaper/beans/WallpaperCategory;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dwk:Z

.field final synthetic dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;Landroid/content/Context;Z)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    iput-boolean p3, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwk:Z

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
            "Lcom/mimikko/wallpaper/beans/WallpaperCategory;",
            ">;)V"
        }
    .end annotation

    .line 85
    iget-boolean v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwk:Z

    if-nez v0, :cond_0

    .line 86
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->clearAll()V

    .line 88
    :cond_0
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->addData(Ljava/util/Collection;)V

    .line 89
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->aut()I

    move-result v0

    if-nez v0, :cond_1

    .line 90
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->auv()V

    goto :goto_0

    .line 91
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v0, 0x28

    if-ge p1, v0, :cond_2

    .line 92
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->loadMoreEnd(Z)V

    goto :goto_0

    .line 94
    :cond_2
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->loadMoreComplete()V

    :goto_0
    return-void
.end method

.method public cE(Z)V
    .locals 2

    .line 107
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->c(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    if-nez p1, :cond_1

    .line 109
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->aut()I

    move-result p1

    if-lez p1, :cond_0

    .line 110
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->loadMoreFail()V

    goto :goto_0

    .line 112
    :cond_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->auu()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 0

    .line 100
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->onError(Ljava/lang/Throwable;)V

    .line 101
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->clearAll()V

    .line 102
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperCategoryAdapter;->auu()V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->dwl:Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 77
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity$1;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
