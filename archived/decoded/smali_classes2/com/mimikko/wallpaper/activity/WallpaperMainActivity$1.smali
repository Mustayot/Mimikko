.class Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;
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
        "Lcom/mimikko/wallpaper/beans/WallpaperCategory;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;Landroid/content/Context;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/wallpaper/beans/WallpaperCategory;Lcom/mimikko/wallpaper/beans/WallpaperCategory;)I
    .locals 0

    .line 288
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getIndex()I

    move-result p0

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getIndex()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    neg-int p0, p0

    return p0
.end method

.method private static synthetic a(Lcom/mimikko/wallpaper/beans/WallpaperCollection;Lcom/mimikko/wallpaper/beans/WallpaperCollection;)I
    .locals 0

    .line 298
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getIndex()I

    move-result p0

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getIndex()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    neg-int p0, p0

    return p0
.end method

.method private synthetic a(Lcom/mimikko/wallpaper/beans/WallpaperCollection;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;
    .locals 9

    .line 301
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->f(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x3

    .line 302
    :goto_0
    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    .line 303
    invoke-static {v4}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->g(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I

    move-result v4

    div-int/2addr v4, v1

    iget-object v5, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v5}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->g(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I

    move-result v5

    div-int/2addr v5, v1

    .line 302
    invoke-static {v2, v4, v5}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/c;->j(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v4

    .line 303
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getName()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->COLLECTION:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    sget-object v7, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->WALLPAPER:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    .line 304
    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->h(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I

    move-result v8

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;I)V

    return-object v0
.end method

.method private synthetic a(Lcom/mimikko/wallpaper/beans/WallpaperCategory;)V
    .locals 9

    .line 291
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v0

    new-instance v8, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getName()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->TITLE:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    sget-object v6, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->COLLECTION:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    const/4 v3, 0x0

    const/4 v7, -0x1

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;I)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 293
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;I)I

    .line 295
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getCollections()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$xWlSy4lDAYW_WbBTXXk1Wa7u-ac;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$xWlSy4lDAYW_WbBTXXk1Wa7u-ac;

    .line 296
    invoke-virtual {p1, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$0ZvsVikZvrl045pu-FQigUstDsQ;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$0ZvsVikZvrl045pu-FQigUstDsQ;

    .line 297
    invoke-virtual {p1, v0}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$kwKkAKeHBPI-dJ7bRGhXiwt9Uic;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$kwKkAKeHBPI-dJ7bRGhXiwt9Uic;

    .line 298
    invoke-virtual {p1, v0}, Ldef/ib;->i(Ljava/util/Comparator;)Ldef/ib;

    move-result-object p1

    const-wide/16 v0, 0x5

    .line 299
    invoke-virtual {p1, v0, v1}, Ldef/ib;->P(J)Ldef/ib;

    move-result-object p1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$WycuPrMkZFjvrHTSNkj0UDDzrrI;

    invoke-direct {v0, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$WycuPrMkZFjvrHTSNkj0UDDzrrI;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;)V

    .line 300
    invoke-virtual {p1, v0}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$gCvQb-TT31V1tl1zEtqU7yeJo-4;

    invoke-direct {v0, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$gCvQb-TT31V1tl1zEtqU7yeJo-4;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;)V

    .line 306
    invoke-virtual {p1, v0}, Ldef/ib;->f(Ldef/ij;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)V
    .locals 2

    .line 307
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;Ljava/util/List;Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 308
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private static synthetic a(Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;)Z
    .locals 0

    .line 296
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;->getCollection()Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static synthetic b(Lcom/mimikko/wallpaper/beans/WallpaperCategory;Lcom/mimikko/wallpaper/beans/WallpaperCategory;)I
    .locals 0

    .line 274
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getIndex()I

    move-result p0

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getIndex()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    neg-int p0, p0

    return p0
.end method

.method private synthetic b(Lcom/mimikko/wallpaper/beans/WallpaperCategory;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;
    .locals 8

    .line 275
    new-instance v7, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getUrl()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v2}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->g(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v3}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->g(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    invoke-static {v0, v2, v3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/c;->j(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->SPECIAL:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    sget-object v5, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->COLLECTION:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    const/4 v6, -0x1

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;I)V

    return-object v7
.end method

.method private synthetic b(Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)V
    .locals 2

    .line 278
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;Ljava/util/List;Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 279
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private static synthetic c(Lcom/mimikko/wallpaper/beans/WallpaperCategory;Lcom/mimikko/wallpaper/beans/WallpaperCategory;)I
    .locals 0

    .line 251
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getIndex()I

    move-result p0

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getIndex()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    neg-int p0, p0

    return p0
.end method

.method private synthetic c(Lcom/mimikko/wallpaper/beans/WallpaperCategory;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;
    .locals 9

    .line 254
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->f(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x3

    .line 255
    :goto_0
    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    .line 256
    invoke-static {v4}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->g(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I

    move-result v4

    div-int/2addr v4, v1

    iget-object v5, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v5}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->g(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I

    move-result v5

    div-int/2addr v5, v1

    .line 255
    invoke-static {v2, v4, v5}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/c;->j(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v4

    .line 256
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->getName()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->CATEGORY:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    sget-object v7, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->COLLECTION:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    .line 257
    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->h(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I

    move-result v8

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;I)V

    return-object v0
.end method

.method private synthetic c(Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)V
    .locals 2

    .line 260
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;Ljava/util/List;Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 261
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private static synthetic d(Lcom/mimikko/wallpaper/beans/WallpaperCategory;)Z
    .locals 1

    .line 250
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->isBlocked()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->isSpecial()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static synthetic lambda$0OLe8_q_TydqY5HL_EicZIQ7Kzs(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->c(Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)V

    return-void
.end method

.method public static synthetic lambda$9cVe_Wmpsyyw15Y8hSYu9xMqghQ(Lcom/mimikko/wallpaper/beans/WallpaperCategory;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->d(Lcom/mimikko/wallpaper/beans/WallpaperCategory;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$D7VziXCXu3eczBosuU8IJPGCudk(Lcom/mimikko/wallpaper/beans/WallpaperCategory;Lcom/mimikko/wallpaper/beans/WallpaperCategory;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->c(Lcom/mimikko/wallpaper/beans/WallpaperCategory;Lcom/mimikko/wallpaper/beans/WallpaperCategory;)I

    move-result p0

    return p0
.end method

.method public static synthetic lambda$KhQnwLjVCq9nhfPFEcZlYTND7TQ(Lcom/mimikko/wallpaper/beans/WallpaperCategory;Lcom/mimikko/wallpaper/beans/WallpaperCategory;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->b(Lcom/mimikko/wallpaper/beans/WallpaperCategory;Lcom/mimikko/wallpaper/beans/WallpaperCategory;)I

    move-result p0

    return p0
.end method

.method public static synthetic lambda$OxFuFHoX9vXl1oqZceaWWkZCSC4(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;Lcom/mimikko/wallpaper/beans/WallpaperCategory;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->a(Lcom/mimikko/wallpaper/beans/WallpaperCategory;)V

    return-void
.end method

.method public static synthetic lambda$TFM7uyjgzJxmjbchexHW3Wg3-tg(Lcom/mimikko/wallpaper/beans/WallpaperCategory;Lcom/mimikko/wallpaper/beans/WallpaperCategory;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->a(Lcom/mimikko/wallpaper/beans/WallpaperCategory;Lcom/mimikko/wallpaper/beans/WallpaperCategory;)I

    move-result p0

    return p0
.end method

.method public static synthetic lambda$WycuPrMkZFjvrHTSNkj0UDDzrrI(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;Lcom/mimikko/wallpaper/beans/WallpaperCollection;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->a(Lcom/mimikko/wallpaper/beans/WallpaperCollection;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$gCvQb-TT31V1tl1zEtqU7yeJo-4(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->a(Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)V

    return-void
.end method

.method public static synthetic lambda$kwKkAKeHBPI-dJ7bRGhXiwt9Uic(Lcom/mimikko/wallpaper/beans/WallpaperCollection;Lcom/mimikko/wallpaper/beans/WallpaperCollection;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->a(Lcom/mimikko/wallpaper/beans/WallpaperCollection;Lcom/mimikko/wallpaper/beans/WallpaperCollection;)I

    move-result p0

    return p0
.end method

.method public static synthetic lambda$qgwd2HM9QuY2WRlpTVNWAzZk0vU(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->b(Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)V

    return-void
.end method

.method public static synthetic lambda$qp0WlTs864dDf-MoVexlccLilJo(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;Lcom/mimikko/wallpaper/beans/WallpaperCategory;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->b(Lcom/mimikko/wallpaper/beans/WallpaperCategory;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$wiUGp6ky8whnQ8JEbsuyElzUXL8(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;Lcom/mimikko/wallpaper/beans/WallpaperCategory;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->c(Lcom/mimikko/wallpaper/beans/WallpaperCategory;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$xWlSy4lDAYW_WbBTXXk1Wa7u-ac(Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->a(Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/wallpaper/beans/WallpaperCategory;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 242
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 245
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v0

    new-instance v8, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    sget v4, Ldef/bmh$p;->wallpaper_category_name:I

    invoke-virtual {v1, v4}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->TITLE:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    sget-object v6, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->CATEGORY:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    const/4 v7, -0x1

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;I)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 247
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;I)I

    .line 249
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    sget-object v2, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$9cVe_Wmpsyyw15Y8hSYu9xMqghQ;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$9cVe_Wmpsyyw15Y8hSYu9xMqghQ;

    .line 250
    invoke-virtual {v0, v2}, Ldef/ib;->e(Ldef/jr;)Ldef/ib;

    move-result-object v0

    sget-object v2, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$D7VziXCXu3eczBosuU8IJPGCudk;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$D7VziXCXu3eczBosuU8IJPGCudk;

    .line 251
    invoke-virtual {v0, v2}, Ldef/ib;->i(Ljava/util/Comparator;)Ldef/ib;

    move-result-object v0

    const-wide/16 v2, 0x5

    .line 252
    invoke-virtual {v0, v2, v3}, Ldef/ib;->P(J)Ldef/ib;

    move-result-object v0

    new-instance v2, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$wiUGp6ky8whnQ8JEbsuyElzUXL8;

    invoke-direct {v2, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$wiUGp6ky8whnQ8JEbsuyElzUXL8;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;)V

    .line 253
    invoke-virtual {v0, v2}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v0

    new-instance v2, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$0OLe8_q_TydqY5HL_EicZIQ7Kzs;

    invoke-direct {v2, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$0OLe8_q_TydqY5HL_EicZIQ7Kzs;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;)V

    .line 259
    invoke-virtual {v0, v2}, Ldef/ib;->f(Ldef/ij;)V

    .line 267
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v0

    new-instance v9, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    sget v5, Ldef/bmh$p;->wallpaper_special:I

    invoke-virtual {v2, v5}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->TITLE:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    sget-object v7, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->SPECIAL:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    const/4 v8, -0x1

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;I)V

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 269
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;I)I

    .line 271
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    sget-object v2, Lcom/mimikko/wallpaper/activity/-$$Lambda$l4nq8bUr9VBtGCSxKqDsuYTqlKw;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$l4nq8bUr9VBtGCSxKqDsuYTqlKw;

    .line 272
    invoke-virtual {v0, v2}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v0

    const-wide/16 v2, 0x1

    .line 273
    invoke-virtual {v0, v2, v3}, Ldef/ib;->P(J)Ldef/ib;

    move-result-object v0

    sget-object v2, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$KhQnwLjVCq9nhfPFEcZlYTND7TQ;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$KhQnwLjVCq9nhfPFEcZlYTND7TQ;

    .line 274
    invoke-virtual {v0, v2}, Ldef/ib;->i(Ljava/util/Comparator;)Ldef/ib;

    move-result-object v0

    new-instance v2, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$qp0WlTs864dDf-MoVexlccLilJo;

    invoke-direct {v2, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$qp0WlTs864dDf-MoVexlccLilJo;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;)V

    .line 275
    invoke-virtual {v0, v2}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v0

    new-instance v2, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$qgwd2HM9QuY2WRlpTVNWAzZk0vU;

    invoke-direct {v2, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$qgwd2HM9QuY2WRlpTVNWAzZk0vU;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;)V

    .line 277
    invoke-virtual {v0, v2}, Ldef/ib;->f(Ldef/ij;)V

    .line 282
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;I)I

    .line 285
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$l4nq8bUr9VBtGCSxKqDsuYTqlKw;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$l4nq8bUr9VBtGCSxKqDsuYTqlKw;

    .line 286
    invoke-virtual {p1, v0}, Ldef/ib;->e(Ldef/jr;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$Z1YNPFTMDKRoQGpO73bhD7Q511Y;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$Z1YNPFTMDKRoQGpO73bhD7Q511Y;

    .line 287
    invoke-virtual {p1, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$TFM7uyjgzJxmjbchexHW3Wg3-tg;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$TFM7uyjgzJxmjbchexHW3Wg3-tg;

    .line 288
    invoke-virtual {p1, v0}, Ldef/ib;->i(Ljava/util/Comparator;)Ldef/ib;

    move-result-object p1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$OxFuFHoX9vXl1oqZceaWWkZCSC4;

    invoke-direct {v0, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$OxFuFHoX9vXl1oqZceaWWkZCSC4;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;)V

    .line 289
    invoke-virtual {p1, v0}, Ldef/ib;->f(Ldef/ij;)V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 318
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 319
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->c(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->auu()V

    .line 321
    :cond_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->d(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ldef/bmi;

    move-result-object p1

    const/4 v1, 0x5

    invoke-interface {p1, v0, v0, v1}, Ldef/bmi;->w(III)Lio/reactivex/Observable;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    .line 322
    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->e(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Lcom/mimikko/common/network/c;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-virtual {v1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->agL()Ldef/bnu;

    move-result-object v1

    .line 321
    invoke-static {p1, v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 236
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 237
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 233
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
