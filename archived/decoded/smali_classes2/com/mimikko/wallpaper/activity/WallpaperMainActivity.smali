.class public Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "WallpaperMainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/wallpaper/main"
.end annotation


# instance fields
.field private clB:I

.field private ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private dwA:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/wallpaper/beans/WallpaperCategory;",
            ">;>;"
        }
    .end annotation
.end field

.field private dwB:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/wallpaper/beans/WallpaperCollection;",
            ">;>;"
        }
    .end annotation
.end field

.field private dwx:Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

.field private dwy:Ldef/bmi;

.field private final dwz:I

.field private items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/wallpaper/beans/WallpaperLibItem;",
            ">;"
        }
    .end annotation
.end field

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;

.field private position:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    const/4 v0, 0x5

    .line 45
    iput v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwz:I

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->items:Ljava/util/List;

    .line 232
    new-instance v0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwA:Lcom/mimikko/common/network/c;

    .line 326
    new-instance v0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwB:Lcom/mimikko/common/network/c;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;I)I
    .locals 0

    .line 38
    iput p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->position:I

    return p1
.end method

.method static synthetic a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->items:Ljava/util/List;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;Ljava/util/List;Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)Z
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Ljava/util/List;Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)Z

    move-result p0

    return p0
.end method

.method private a(Ljava/util/List;Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/wallpaper/beans/WallpaperLibItem;",
            ">;",
            "Lcom/mimikko/wallpaper/beans/WallpaperLibItem;",
            ")Z"
        }
    .end annotation

    .line 200
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    .line 201
    invoke-virtual {v0}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private synthetic aDf()V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 95
    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->aDh()V

    return-void
.end method

.method private synthetic aDg()V
    .locals 0

    .line 101
    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->aDh()V

    return-void
.end method

.method private aDh()V
    .locals 4

    .line 120
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwy:Ldef/bmi;

    const/4 v1, 0x0

    const/16 v2, 0x63

    const/4 v3, 0x5

    invoke-interface {v0, v1, v1, v2, v3}, Ldef/bmi;->t(IIII)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwA:Lcom/mimikko/common/network/c;

    .line 121
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->agL()Ldef/bnu;

    move-result-object v2

    .line 120
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private synthetic aDi()V
    .locals 0

    .line 108
    invoke-static {p0}, Ldef/bmm;->au(Landroid/app/Activity;)Z

    return-void
.end method

.method private synthetic aT(Landroid/view/View;)V
    .locals 1

    .line 99
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/wallpaper/setting"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic aU(Landroid/view/View;)V
    .locals 1

    .line 98
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/wallpaper/search"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwx:Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ldef/bmi;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwy:Ldef/bmi;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Lcom/mimikko/common/network/c;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwB:Lcom/mimikko/common/network/c;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->position:I

    return p0
.end method

.method static synthetic g(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->clB:I

    return p0
.end method

.method static synthetic h(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)I
    .locals 2

    .line 38
    iget v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->position:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->position:I

    return v0
.end method

.method private synthetic j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 97
    invoke-direct {p0, p3}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->pw(I)V

    return-void
.end method

.method public static synthetic lambda$-3OCr0bKaL-rPMXORVtjRxijaAs(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->aT(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$9_IObf5G6IWepHAaJBQKKfSb8jU(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->aDf()V

    return-void
.end method

.method public static synthetic lambda$GSP_JDOALSejgKaR_IPpOZ9Uaos(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$MevQ46iM4qp6St9NBp7b7uCR644(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->aDi()V

    return-void
.end method

.method public static synthetic lambda$cag6vMYB8mhl4pfZYuGvw1gBwRo(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->aDg()V

    return-void
.end method

.method public static synthetic lambda$cttVr2d6avt5pnCL17mkfN7zyHc(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->aU(Landroid/view/View;)V

    return-void
.end method

.method private pw(I)V
    .locals 3

    .line 125
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwx:Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->py(I)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-wide/16 v0, 0x3e8

    .line 130
    invoke-static {v0, v1}, Ldef/bhq;->cE(J)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 134
    :cond_1
    sget-object v0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$3;->dwD:[I

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 137
    :pswitch_0
    sget-object v0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$3;->dwD:[I

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getContentType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_1

    goto/16 :goto_0

    .line 154
    :pswitch_1
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/wallpaper/special"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 155
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    goto/16 :goto_0

    .line 145
    :pswitch_2
    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;-><init>()V

    .line 146
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->setName(Ljava/lang/String;)V

    .line 147
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->setId(Ljava/lang/String;)V

    .line 148
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v1, "/wallpaper/collections"

    invoke-virtual {p1, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v1, "category"

    .line 149
    invoke-virtual {p1, v1, v0}, Ldef/att;->c(Ljava/lang/String;Landroid/os/Parcelable;)Ldef/att;

    move-result-object p1

    .line 150
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    goto/16 :goto_0

    .line 140
    :pswitch_3
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/wallpaper/categories"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 141
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    goto/16 :goto_0

    .line 184
    :pswitch_4
    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;-><init>()V

    .line 185
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->setName(Ljava/lang/String;)V

    .line 186
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->setId(Ljava/lang/String;)V

    .line 187
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/wallpaper/list"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "cid"

    .line 188
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "cname"

    .line 189
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "cover"

    .line 190
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getCover()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v0, "ctype"

    const-string v1, "category"

    .line 191
    invoke-virtual {p1, v0, v1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 192
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    goto :goto_0

    .line 172
    :pswitch_5
    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;-><init>()V

    .line 173
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->setName(Ljava/lang/String;)V

    .line 174
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->setId(Ljava/lang/String;)V

    .line 175
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/wallpaper/list"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "cid"

    .line 176
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "cname"

    .line 177
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "cover"

    .line 178
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getCover()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v0, "ctype"

    const-string v1, "collection"

    .line 179
    invoke-virtual {p1, v0, v1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 180
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    goto :goto_0

    .line 163
    :pswitch_6
    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;-><init>()V

    .line 164
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->setName(Ljava/lang/String;)V

    .line 165
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->setId(Ljava/lang/String;)V

    .line 166
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v1, "/wallpaper/collections"

    invoke-virtual {p1, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v1, "category"

    .line 167
    invoke-virtual {p1, v1, v0}, Ldef/att;->c(Ljava/lang/String;Landroid/os/Parcelable;)Ldef/att;

    move-result-object p1

    .line 168
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public abY()V
    .locals 6

    .line 61
    new-instance v0, Landroid/support/v7/widget/GridLayoutManager;

    const/4 v1, 0x6

    invoke-direct {v0, p0, v1}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    const/4 v1, 0x1

    .line 62
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/GridLayoutManager;->setSmoothScrollbarEnabled(Z)V

    .line 63
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/GridLayoutManager;->setAutoMeasureEnabled(Z)V

    .line 65
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/GridLayoutManager;->setOrientation(I)V

    .line 66
    sget v2, Ldef/bmh$i;->swipe_refresh:I

    invoke-virtual {p0, v2}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->kf(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 67
    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-array v3, v1, [I

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v4

    invoke-virtual {v4}, Ldef/bja;->getSkinThemeColor()I

    move-result v4

    const/4 v5, 0x0

    aput v4, v3, v5

    invoke-virtual {v2, v3}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 68
    sget v2, Ldef/bmh$i;->common_rcv:I

    invoke-virtual {p0, v2}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->kf(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/support/v7/widget/RecyclerView;

    iput-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 69
    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v2, v0}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 70
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 71
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v5}, Landroid/support/v7/widget/RecyclerView;->setNestedScrollingEnabled(Z)V

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 74
    new-instance v1, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwx:Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    .line 75
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwx:Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$a;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$a;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->setSpanSizeLookup(Lcom/chad/library/adapter/base/BaseQuickAdapter$SpanSizeLookup;)V

    .line 76
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwx:Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;-><init>()V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 77
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwx:Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 78
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Ldef/bmn;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v2}, Ldef/bmn;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 80
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwx:Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    invoke-virtual {v0}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 85
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/bmi;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bmi;

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwy:Ldef/bmi;

    .line 86
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwx:Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->co(Landroid/content/Context;)V

    .line 87
    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->aDh()V

    .line 88
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->clB:I

    return-void
.end method

.method public acf()V
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwx:Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$9_IObf5G6IWepHAaJBQKKfSb8jU;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$9_IObf5G6IWepHAaJBQKKfSb8jU;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 97
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->dwx:Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$GSP_JDOALSejgKaR_IPpOZ9Uaos;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$GSP_JDOALSejgKaR_IPpOZ9Uaos;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 98
    sget v0, Ldef/bmh$h;->ic_search_20dp:I

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$cttVr2d6avt5pnCL17mkfN7zyHc;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$cttVr2d6avt5pnCL17mkfN7zyHc;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->d(ILandroid/view/View$OnClickListener;)V

    .line 99
    sget v0, Ldef/bmh$h;->ic_setting_white_20dp:I

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$-3OCr0bKaL-rPMXORVtjRxijaAs;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$-3OCr0bKaL-rPMXORVtjRxijaAs;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->c(ILandroid/view/View$OnClickListener;)V

    .line 100
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$cag6vMYB8mhl4pfZYuGvw1gBwRo;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$cag6vMYB8mhl4pfZYuGvw1gBwRo;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 50
    sget v0, Ldef/bmh$l;->common_recycleview:I

    return v0
.end method

.method public onBackPressed()V
    .locals 1

    .line 113
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 116
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onBackPressed()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 55
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    .line 56
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->gw(Landroid/content/Context;)V

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 107
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onStart()V

    .line 108
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$MevQ46iM4qp6St9NBp7b7uCR644;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$MevQ46iM4qp6St9NBp7b7uCR644;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
