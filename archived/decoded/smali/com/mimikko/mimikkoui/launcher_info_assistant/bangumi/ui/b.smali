.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;
.super Ldef/bjr;
.source "AllBangumiFragment.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$b;
.implements Lskin/support/widget/g;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bjr<",
        "Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;",
        ">;",
        "Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$b;",
        "Lskin/support/widget/g;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AllBangumiListFragment"


# instance fields
.field private cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

.field ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

.field private cvA:Ldef/bal;

.field private cvB:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;"
        }
    .end annotation
.end field

.field private cvC:Landroid/widget/TextView;

.field private cvD:Z

.field cvw:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

.field private cvx:Z

.field private cvy:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;",
            ">;"
        }
    .end annotation
.end field

.field private cvz:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 53
    invoke-direct {p0}, Ldef/bjr;-><init>()V

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvx:Z

    .line 62
    new-instance v0, Landroid/util/SparseArray;

    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvf:[I

    array-length v1, v1

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvy:Landroid/util/SparseArray;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvz:Ljava/util/List;

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvB:Ljava/util/List;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;)Ljava/util/List;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvB:Ljava/util/List;

    return-object p0
.end method

.method private aU(Ljava/util/List;)V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;)V"
        }
    .end annotation

    .line 279
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 282
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    if-ltz v0, :cond_4

    .line 283
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cRZ:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    goto :goto_2

    .line 286
    :cond_1
    invoke-static {p1}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object v1

    sget-object v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$PLNeP997B4UmAWKsglcOn2lEyp0;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$PLNeP997B4UmAWKsglcOn2lEyp0;

    .line 287
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$b$AALmpdhFjnPncaSQsYtr7qcybNY;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$b$AALmpdhFjnPncaSQsYtr7qcybNY;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;)V

    .line 288
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 290
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cRZ:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    .line 291
    iget v1, v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->weekDay:I

    invoke-direct {p0, p1, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->j(Ljava/util/List;I)V

    const/4 v1, 0x0

    .line 292
    :goto_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 293
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 294
    iget v3, v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->weekDay:I

    if-ne v2, v3, :cond_2

    goto :goto_1

    .line 297
    :cond_2
    invoke-direct {p0, p1, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->j(Ljava/util/List;I)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void

    :cond_4
    :goto_2
    return-void
.end method

.method public static amS()Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;
    .locals 1

    .line 72
    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;-><init>()V

    return-object v0
.end method

.method private amV()V
    .locals 2

    .line 117
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->eH(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 119
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvz:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 120
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvz:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    return-void
.end method

.method private amW()I
    .locals 2

    .line 158
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    if-ltz v0, :cond_1

    .line 159
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cRZ:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 162
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cRZ:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    .line 163
    iget v0, v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->weekDay:I

    return v0

    :cond_1
    :goto_0
    const/4 v0, -0x1

    return v0
.end method

.method private amX()V
    .locals 5

    .line 167
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->amW()I

    move-result v0

    .line 168
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;

    if-eqz v0, :cond_0

    .line 169
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 170
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    sget v2, Ldef/bak$o;->all_bangumi:I

    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "bangumi_"

    sget-object v4, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvb:[I

    .line 173
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;->amQ()Ljava/util/List;

    move-result-object v0

    .line 170
    invoke-static {v1, v2, v3, v4, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;[ILjava/util/List;)V

    :cond_0
    return-void
.end method

.method private anb()V
    .locals 2

    .line 366
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 369
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    instance-of v0, v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;

    if-eqz v0, :cond_1

    .line 370
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->getCurrentItem()I

    move-result v0

    if-eqz v0, :cond_1

    .line 372
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->setCurrentItem(I)V

    .line 375
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->getView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$b$EhMQeilacnKTWzfc72RaoLxCEyY;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$b$EhMQeilacnKTWzfc72RaoLxCEyY;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic anc()V
    .locals 2

    .line 376
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 377
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    if-ltz v0, :cond_1

    .line 378
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cRZ:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 381
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cRZ:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    .line 382
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvy:Landroid/util/SparseArray;

    iget v0, v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->weekDay:I

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;

    .line 383
    instance-of v1, v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;

    if-eqz v1, :cond_2

    .line 384
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;

    invoke-static {v1, v0}, Ldef/bam;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)V

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method private synthetic and()V
    .locals 0

    .line 151
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->aer()V

    return-void
.end method

.method private synthetic bw(Landroid/view/View;)V
    .locals 1

    .line 140
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/bangumi/search"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 141
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic bx(Landroid/view/View;)V
    .locals 0

    .line 136
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->amX()V

    return-void
.end method

.method private synthetic d(Lcom/mimikko/common/bean/a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 288
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvz:Ljava/util/List;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/mimikko/common/bean/a;->cC(Z)V

    return-void
.end method

.method private j(Ljava/util/List;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;I)V"
        }
    .end annotation

    .line 302
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;

    if-eqz p2, :cond_0

    .line 304
    invoke-interface {p2, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;->aS(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$7Dw6ytiKs5O7RBpRLWmHay16BfU(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->bw(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$AALmpdhFjnPncaSQsYtr7qcybNY(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;Lcom/mimikko/common/bean/a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->d(Lcom/mimikko/common/bean/a;)V

    return-void
.end method

.method public static synthetic lambda$EhMQeilacnKTWzfc72RaoLxCEyY(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->anc()V

    return-void
.end method

.method public static synthetic lambda$hatG0sozdP7fIksd2kEUQhTngAg(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->bx(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$vbWKokhKypL7GhmYBKHLjl063xc(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->and()V

    return-void
.end method


# virtual methods
.method protected synthetic a(Ldef/bfx$b;)Landroid/support/v4/app/Fragment;
    .locals 0

    .line 53
    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->b(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    return-object p1
.end method

.method public a(ILcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;)V
    .locals 1
    .param p2    # Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 330
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public aeq()V
    .locals 5

    .line 191
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    if-nez v0, :cond_0

    return-void

    .line 194
    :cond_0
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    .line 195
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->mContext:Landroid/content/Context;

    const v3, 0x106000b

    if-eqz v0, :cond_1

    const v4, 0x106000b

    goto :goto_0

    :cond_1
    sget v4, Ldef/bak$f;->textColorGrayDark:I

    :goto_0
    invoke-static {v2, v4}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    .line 197
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v4

    invoke-virtual {v4}, Ldef/bja;->getSkinThemeColor()I

    move-result v4

    .line 195
    invoke-virtual {v1, v2, v4}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setTabTextColors(II)V

    .line 198
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setSelectedTabIndicatorColor(I)V

    .line 199
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->mContext:Landroid/content/Context;

    if-nez v0, :cond_2

    sget v0, Ldef/bak$f;->contentBackgroundWhite:I

    goto :goto_1

    :cond_2
    sget v0, Ldef/bak$f;->contentBackgroundCustom:I

    :goto_1
    invoke-static {v2, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setBackgroundColor(I)V

    .line 202
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 206
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvw:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    if-eqz v1, :cond_5

    .line 207
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_3

    sget v3, Ldef/bak$f;->textColorGray:I

    :cond_3
    invoke-static {v1, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 209
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvC:Landroid/widget/TextView;

    invoke-static {v2, v1}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    if-eqz v0, :cond_4

    .line 210
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    goto :goto_2

    :cond_4
    const/4 v0, -0x1

    .line 211
    :goto_2
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvw:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getCancelTextView()Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1, v0}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    :cond_5
    return-void
.end method

.method public aer()V
    .locals 3

    .line 216
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvA:Ldef/bal;

    invoke-interface {v0}, Ldef/bal;->acX()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b$1;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->mContext:Landroid/content/Context;

    invoke-direct {v1, p0, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b$1;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;Landroid/content/Context;)V

    .line 242
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->agL()Ldef/bnu;

    move-result-object v2

    .line 216
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public amQ()Ljava/util/List;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;"
        }
    .end annotation

    .line 336
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvB:Ljava/util/List;

    return-object v0
.end method

.method public amT()I
    .locals 1

    .line 94
    sget v0, Ldef/bak$i;->view_pager:I

    return v0
.end method

.method public amU()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;",
            ">;"
        }
    .end annotation

    .line 99
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->eJ(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public amY()V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 253
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "AllBangumiListFragment"

    const-string v1, "onLoadSuccess..."

    .line 256
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 257
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvx:Z

    .line 258
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    invoke-virtual {v1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 260
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    if-ltz v0, :cond_3

    .line 261
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cRZ:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    goto :goto_0

    .line 264
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->amQ()Ljava/util/List;

    move-result-object v0

    .line 265
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->aU(Ljava/util/List;)V

    .line 267
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvD:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    .line 268
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvD:Z

    .line 269
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->anb()V

    :cond_2
    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method public amZ()V
    .locals 2

    .line 312
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "AllBangumiListFragment"

    const-string v1, "onLoadFailure..."

    .line 315
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 316
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvx:Z

    .line 317
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 320
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    .line 321
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;

    if-eqz v0, :cond_1

    .line 323
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;->amP()V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public ana()Z
    .locals 1

    .line 356
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvx:Z

    return v0
.end method

.method protected b(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;)Landroid/support/v4/app/Fragment;
    .locals 3

    const-string v0, "AllBangumiListFragment"

    .line 247
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createFragment..banTabModel="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;)Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;

    move-result-object p1

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method protected getLayoutId()I
    .locals 1

    .line 78
    sget v0, Ldef/bak$l;->fragment_all_bangumi_list:I

    return v0
.end method

.method public lW(I)V
    .locals 0
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30061
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 361
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->amV()V

    .line 362
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->amQ()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->aU(Ljava/util/List;)V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 180
    invoke-super {p0, p1, p2, p3}, Ldef/bjr;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x6f

    if-ne v0, p1, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    const-string p1, "typeExtra"

    .line 182
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "AllBangumiListFragment"

    .line 183
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onActivityResult bangumiId="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->amV()V

    .line 185
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->amQ()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->aU(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 83
    invoke-super {p0, p1}, Ldef/bjr;->onAttach(Landroid/content/Context;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 104
    invoke-super {p0, p1}, Ldef/bjr;->onCreate(Landroid/os/Bundle;)V

    .line 105
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class v0, Ldef/bal;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bal;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvA:Ldef/bal;

    .line 106
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->amV()V

    .line 107
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 112
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    .line 113
    invoke-super {p0}, Ldef/bjr;->onDestroy()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 4
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 126
    invoke-super {p0, p1, p2}, Ldef/bjr;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const-string p2, "AllBangumiListFragment"

    const-string v0, "onViewCreated..."

    .line 127
    invoke-static {p2, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    sget p2, Ldef/bak$i;->toolbar:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvw:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    .line 129
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvw:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v0, v1, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setPadding(IIII)V

    .line 130
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->mContext:Landroid/content/Context;

    sget v0, Ldef/bak$h;->ic_btn_share_20dp:I

    invoke-static {p2, v0}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 131
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bhm;->gu(Landroid/content/Context;)I

    move-result v0

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->mContext:Landroid/content/Context;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v2, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v0, v2

    .line 132
    invoke-virtual {p2, v1, v1, v0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 133
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvw:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getCancelTextView()Landroid/widget/TextView;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 134
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvw:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getCancelTextView()Landroid/widget/TextView;

    move-result-object p2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->mContext:Landroid/content/Context;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p2, v1, v1, v0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 135
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvw:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getCancelTextView()Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvw:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getCancelTextView()Landroid/widget/TextView;

    move-result-object p2

    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$b$hatG0sozdP7fIksd2kEUQhTngAg;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$b$hatG0sozdP7fIksd2kEUQhTngAg;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvw:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getSearchEditText()Landroid/widget/EditText;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvC:Landroid/widget/TextView;

    .line 138
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvC:Landroid/widget/TextView;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setInputType(I)V

    .line 139
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvC:Landroid/widget/TextView;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setCursorVisible(Z)V

    .line 140
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvC:Landroid/widget/TextView;

    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$b$7Dw6ytiKs5O7RBpRLWmHay16BfU;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$b$7Dw6ytiKs5O7RBpRLWmHay16BfU;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    sget p2, Ldef/bak$i;->tab_layout:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    .line 145
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setupWithViewPager(Landroid/support/v4/view/ViewPager;)V

    .line 146
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->aeq()V

    .line 147
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-static {}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->amM()I

    move-result v0

    invoke-virtual {p2, v0, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    .line 149
    sget p2, Ldef/bak$i;->swipe_refresh:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 150
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 p2, 0x1

    new-array v0, p2, [I

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    aput v2, v0, v1

    invoke-virtual {p1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 151
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$b$vbWKokhKypL7GhmYBKHLjl063xc;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$b$vbWKokhKypL7GhmYBKHLjl063xc;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;)V

    invoke-virtual {p1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 152
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    invoke-virtual {p1, p2}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 153
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->aer()V

    return-void
.end method

.method public refresh()V
    .locals 2

    const/4 v0, 0x0

    .line 344
    :goto_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 345
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;

    if-eqz v1, :cond_0

    .line 347
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;->amO()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 350
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 351
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->aer()V

    return-void
.end method
