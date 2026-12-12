.class Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;
.super Lcom/mimikko/common/network/c;
.source "WallpaperMainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;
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
.field final synthetic dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;Landroid/content/Context;)V
    .locals 0

    .line 327
    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private static synthetic b(Lcom/mimikko/wallpaper/beans/WallpaperCollection;Lcom/mimikko/wallpaper/beans/WallpaperCollection;)I
    .locals 0

    .line 341
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getIndex()I

    move-result p0

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getIndex()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    neg-int p0, p0

    return p0
.end method

.method private synthetic b(Lcom/mimikko/wallpaper/beans/WallpaperCollection;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;
    .locals 9

    .line 343
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->f(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x3

    .line 344
    :goto_0
    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    .line 345
    invoke-static {v4}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->g(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I

    move-result v4

    div-int/2addr v4, v1

    iget-object v5, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v5}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->g(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I

    move-result v5

    div-int/2addr v5, v1

    .line 344
    invoke-static {v2, v4, v5}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/c;->j(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v4

    .line 345
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getName()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->COLLECTION:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    sget-object v7, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->WALLPAPER:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    .line 346
    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->h(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I

    move-result v8

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;I)V

    return-object v0
.end method

.method private synthetic d(Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)V
    .locals 2

    .line 351
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;Ljava/util/List;Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 352
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public static synthetic lambda$ED3Jj1IpbLxucoGTR8ExV-GXCZw(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->d(Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)V

    return-void
.end method

.method public static synthetic lambda$_OQg5KgGiL7qFYByV8CYIkrCKnE(Lcom/mimikko/wallpaper/beans/WallpaperCollection;Lcom/mimikko/wallpaper/beans/WallpaperCollection;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->b(Lcom/mimikko/wallpaper/beans/WallpaperCollection;Lcom/mimikko/wallpaper/beans/WallpaperCollection;)I

    move-result p0

    return p0
.end method

.method public static synthetic lambda$pUDXtZ7nLi1mcD_XOfbB7qagG4o(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;Lcom/mimikko/wallpaper/beans/WallpaperCollection;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->b(Lcom/mimikko/wallpaper/beans/WallpaperCollection;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/wallpaper/beans/WallpaperCollection;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 334
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 336
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v0

    new-instance v8, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    sget v4, Ldef/bmh$p;->wallpaper_lib:I

    invoke-virtual {v1, v4}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->TITLE:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    sget-object v6, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->COLLECTION:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    const/4 v7, -0x1

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;I)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 338
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;I)I

    .line 340
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$_OQg5KgGiL7qFYByV8CYIkrCKnE;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$_OQg5KgGiL7qFYByV8CYIkrCKnE;

    .line 341
    invoke-virtual {p1, v0}, Ldef/ib;->i(Ljava/util/Comparator;)Ldef/ib;

    move-result-object p1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$pUDXtZ7nLi1mcD_XOfbB7qagG4o;

    invoke-direct {v0, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$pUDXtZ7nLi1mcD_XOfbB7qagG4o;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;)V

    .line 342
    invoke-virtual {p1, v0}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p1

    const-wide/16 v0, 0x5

    .line 349
    invoke-virtual {p1, v0, v1}, Ldef/ib;->P(J)Ldef/ib;

    move-result-object p1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$ED3Jj1IpbLxucoGTR8ExV-GXCZw;

    invoke-direct {v0, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$ED3Jj1IpbLxucoGTR8ExV-GXCZw;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;)V

    .line 350
    invoke-virtual {p1, v0}, Ldef/ib;->f(Ldef/ij;)V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 2

    .line 360
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    if-eqz p1, :cond_1

    .line 362
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_0

    .line 363
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->c(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->auv()V

    goto :goto_0

    .line 365
    :cond_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->c(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->clearAll()V

    .line 366
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->c(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->addData(Ljava/util/Collection;)V

    .line 367
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {p1}, Ldef/bmm;->as(Landroid/app/Activity;)Z

    goto :goto_0

    .line 370
    :cond_1
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->c(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->aut()I

    move-result p1

    if-lez p1, :cond_2

    .line 371
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->c(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->loadMoreFail()V

    goto :goto_0

    .line 373
    :cond_2
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->c(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->auu()V

    :goto_0
    return-void
.end method

.method public onStart()V
    .locals 0

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 327
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
