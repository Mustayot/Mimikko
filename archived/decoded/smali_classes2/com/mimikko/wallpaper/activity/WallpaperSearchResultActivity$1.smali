.class Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;
.super Lcom/mimikko/common/network/c;
.source "WallpaperSearchResultActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->ft(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/wallpaper/beans/WallpaperCollection;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dwk:Z

.field final synthetic dxm:Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;Z)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->dxm:Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;

    iput-boolean p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->dwk:Z

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/wallpaper/beans/WallpaperCollection;",
            ">;)V"
        }
    .end annotation

    .line 91
    iget-boolean v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->dwk:Z

    if-nez v0, :cond_0

    .line 92
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->dxm:Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->clearAll()V

    .line 94
    :cond_0
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->dxm:Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->addData(Ljava/util/Collection;)V

    .line 95
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->dxm:Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->aut()I

    move-result v0

    if-nez v0, :cond_1

    .line 96
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->dxm:Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->auv()V

    goto :goto_0

    .line 97
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v0, 0x30

    if-ge p1, v0, :cond_2

    .line 98
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->dxm:Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->loadMoreEnd(Z)V

    goto :goto_0

    .line 100
    :cond_2
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->dxm:Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->loadMoreComplete()V

    :goto_0
    return-void
.end method

.method public a(ZLcom/mimikko/common/network/ErrorCode$Error;)V
    .locals 2

    .line 106
    invoke-super {p0, p1, p2}, Lcom/mimikko/common/network/c;->a(ZLcom/mimikko/common/network/ErrorCode$Error;)V

    .line 107
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->dxm:Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    if-nez p1, :cond_2

    if-eqz p2, :cond_0

    .line 109
    invoke-virtual {p2}, Lcom/mimikko/common/network/ErrorCode$Error;->getCode()I

    move-result p1

    sget-object p2, Lcom/mimikko/common/network/ErrorCode$Error;->GET_EMPTY_WALLPAPER:Lcom/mimikko/common/network/ErrorCode$Error;

    invoke-virtual {p2}, Lcom/mimikko/common/network/ErrorCode$Error;->getCode()I

    move-result p2

    if-ne p1, p2, :cond_0

    .line 110
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->dxm:Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->auv()V

    goto :goto_0

    .line 112
    :cond_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->dxm:Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->aut()I

    move-result p1

    if-lez p1, :cond_1

    .line 113
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->dxm:Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->loadMoreFail()V

    goto :goto_0

    .line 115
    :cond_1
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->dxm:Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->auu()V

    :cond_2
    :goto_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 87
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity$1;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
