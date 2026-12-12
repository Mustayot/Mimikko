.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;
.super Ldef/bjr;
.source "FollowBangumiFragment.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;
.implements Lskin/support/widget/g;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bjr<",
        "Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;",
        ">;",
        "Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;",
        "Lskin/support/widget/g;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FollowBangumiFragment"


# instance fields
.field private cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

.field private cqm:Z

.field private cvB:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;"
        }
    .end annotation
.end field

.field private cvK:Ldef/bal;

.field private cvS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cvT:Z

.field private cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

.field private cvV:Landroid/view/ViewGroup;

.field private cvW:Landroid/widget/TextView;

.field private cvX:Landroid/view/View;

.field private cvx:Z

.field private cvy:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 53
    invoke-direct {p0}, Ldef/bjr;-><init>()V

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvB:Ljava/util/List;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvS:Ljava/util/List;

    const/4 v0, 0x0

    .line 65
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvT:Z

    .line 66
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cqm:Z

    .line 67
    new-instance v0, Landroid/util/SparseArray;

    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvf:[I

    array-length v1, v1

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvy:Landroid/util/SparseArray;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)Ljava/util/List;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvB:Ljava/util/List;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;Ljava/util/List;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->aY(Ljava/util/List;)V

    return-void
.end method

.method private static synthetic a(Ljava/util/Set;Lcom/mimikko/common/bean/a;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 246
    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private aU(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;)V"
        }
    .end annotation

    .line 268
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 271
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    if-ltz v0, :cond_4

    .line 272
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cRZ:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    goto :goto_2

    .line 276
    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cRZ:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    .line 277
    iget v1, v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->weekDay:I

    invoke-direct {p0, p1, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->j(Ljava/util/List;I)V

    const/4 v1, 0x0

    .line 278
    :goto_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 279
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 280
    iget v3, v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->weekDay:I

    if-ne v2, v3, :cond_2

    goto :goto_1

    .line 283
    :cond_2
    invoke-direct {p0, p1, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->j(Ljava/util/List;I)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void

    :cond_4
    :goto_2
    return-void
.end method

.method private aY(Ljava/util/List;)V
    .locals 2
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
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

    .line 244
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->eI(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    .line 245
    invoke-static {p1}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$Obk0UYxg6gEBn-nccIgtbgU39K8;

    invoke-direct {v1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$Obk0UYxg6gEBn-nccIgtbgU39K8;-><init>(Ljava/util/Set;)V

    .line 246
    invoke-virtual {p1, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$jLMAOBNCyH9osg-kfHWgo_YajM0;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$jLMAOBNCyH9osg-kfHWgo_YajM0;

    .line 247
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->doOnNext(Lio/reactivex/functions/Consumer;)Lio/reactivex/Observable;

    move-result-object p1

    .line 248
    invoke-virtual {p1}, Lio/reactivex/Observable;->subscribe()Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private synthetic aZ(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 462
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvB:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 463
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 464
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/common/bean/a;

    .line 465
    invoke-virtual {v1}, Lcom/mimikko/common/bean/a;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 466
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 469
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvB:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->aU(Ljava/util/List;)V

    return-void
.end method

.method private amW()I
    .locals 2

    .line 163
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    if-ltz v0, :cond_1

    .line 164
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cRZ:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 167
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cRZ:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    .line 168
    iget v0, v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->weekDay:I

    return v0

    :cond_1
    :goto_0
    const/4 v0, -0x1

    return v0
.end method

.method private amX()V
    .locals 5

    .line 172
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->amW()I

    move-result v0

    .line 173
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;

    if-eqz v0, :cond_0

    .line 174
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 175
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    sget v2, Ldef/bak$o;->has_followed_bangumi:I

    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "mybangumi_"

    sget-object v4, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvc:[I

    .line 178
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;->amQ()Ljava/util/List;

    move-result-object v0

    .line 175
    invoke-static {v1, v2, v3, v4, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;[ILjava/util/List;)V

    :cond_0
    return-void
.end method

.method private synthetic and()V
    .locals 0

    .line 159
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ahz()V

    return-void
.end method

.method public static anj()Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;
    .locals 1

    .line 76
    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;-><init>()V

    return-object v0
.end method

.method private ank()V
    .locals 2

    .line 184
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvT:Z

    if-eqz v1, :cond_0

    sget v1, Ldef/bak$h;->ic_btn_close_20dp:I

    goto :goto_0

    :cond_0
    sget v1, Ldef/bak$h;->ic_setting_white_20dp:I

    :goto_0
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setNavigationIcon(I)V

    return-void
.end method

.method private anl()V
    .locals 5

    .line 401
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 405
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvV:Landroid/view/ViewGroup;

    if-nez v1, :cond_1

    .line 406
    sget v1, Ldef/bak$i;->ban_menu_delete_container:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvV:Landroid/view/ViewGroup;

    .line 407
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvV:Landroid/view/ViewGroup;

    sget v2, Ldef/bak$i;->delete_btn:I

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvW:Landroid/widget/TextView;

    .line 408
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvW:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    new-instance v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$OI9yEwWjpaz1oTUsdg-PhuwrvSI;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$OI9yEwWjpaz1oTUsdg-PhuwrvSI;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 409
    sget v1, Ldef/bak$i;->navigation:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvX:Landroid/view/View;

    .line 410
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    .line 411
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvW:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 412
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvW:Landroid/widget/TextView;

    invoke-static {v1, v0}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 414
    :cond_1
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvT:Z

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x42400000    # 48.0f

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v0, :cond_2

    .line 415
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvV:Landroid/view/ViewGroup;

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 416
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvV:Landroid/view/ViewGroup;

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->setAlpha(F)V

    .line 417
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvV:Landroid/view/ViewGroup;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->mContext:Landroid/content/Context;

    invoke-static {v3, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setTranslationY(F)V

    .line 418
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvV:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    .line 419
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvX:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 421
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvV:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->mContext:Landroid/content/Context;

    invoke-static {v4, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$iCpBvk6v4JNF83HtYt92gvrxLEc;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$iCpBvk6v4JNF83HtYt92gvrxLEc;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)V

    .line 422
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    .line 423
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvX:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 424
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvX:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    :goto_0
    return-void
.end method

.method private anm()V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 431
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 432
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->mContext:Landroid/content/Context;

    const-string v1, "\u672a\u9009\u62e9\u4efb\u4f55\u756a\u5267"

    invoke-static {v0, v1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void

    .line 435
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvS:Ljava/util/List;

    new-instance v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$uEG9Vl-O_UUaUQ5uWV3Jewr3E5A;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$uEG9Vl-O_UUaUQ5uWV3Jewr3E5A;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)V

    invoke-static {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->a(Landroid/content/Context;Ljava/util/List;Lio/reactivex/functions/Consumer;)V

    return-void
.end method

.method private synthetic ann()V
    .locals 2

    .line 422
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvV:Landroid/view/ViewGroup;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void
.end method

.method private synthetic ano()V
    .locals 1

    .line 208
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, p0}, Ldef/bam;->d(Landroid/app/Activity;Landroid/support/v4/app/Fragment;)V

    return-void
.end method

.method private synthetic ba(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 436
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const v1, 0x30061

    invoke-virtual {p1, v1, v0}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    const/4 p1, 0x0

    .line 437
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->dU(Z)V

    return-void
.end method

.method private synthetic bw(Landroid/view/View;)V
    .locals 0

    .line 149
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->amX()V

    return-void
.end method

.method private synthetic bx(Landroid/view/View;)V
    .locals 0

    .line 147
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvT:Z

    xor-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->dU(Z)V

    return-void
.end method

.method private synthetic by(Landroid/view/View;)V
    .locals 0

    .line 408
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->anm()V

    return-void
.end method

.method private dU(Z)V
    .locals 3

    .line 378
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvT:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 382
    :cond_0
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvT:Z

    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 384
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvS:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    .line 385
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 387
    :goto_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ank()V

    .line 388
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->anl()V

    .line 389
    :goto_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 390
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$c;

    if-eqz v1, :cond_3

    if-eqz p1, :cond_2

    .line 393
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvS:Ljava/util/List;

    invoke-interface {v1, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$c;->aW(Ljava/util/List;)V

    .line 395
    :cond_2
    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvT:Z

    invoke-interface {v1, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$c;->ec(Z)V

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    return-void
.end method

.method private static synthetic e(Lcom/mimikko/common/bean/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    .line 247
    invoke-virtual {p0, v0}, Lcom/mimikko/common/bean/a;->cD(Z)V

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

    .line 288
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;

    if-eqz p2, :cond_0

    .line 290
    invoke-interface {p2, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;->aS(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method private k(Ljava/util/List;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 371
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$c;

    if-eqz p2, :cond_0

    .line 373
    invoke-interface {p2, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$c;->aW(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$1ppgIQ3oltp9AyP-X93-iXz6q0M(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->bw(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$Cy3B_GpSdrK7_N6BkSw9xTm_gIE(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->and()V

    return-void
.end method

.method public static synthetic lambda$GL3xGr4FcKxfhktO2UrMsKObB7Y(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ano()V

    return-void
.end method

.method public static synthetic lambda$M-02o28NI8IeMXs6qYY1yHHV9_k(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->bx(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$OI9yEwWjpaz1oTUsdg-PhuwrvSI(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->by(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$Obk0UYxg6gEBn-nccIgtbgU39K8(Ljava/util/Set;Lcom/mimikko/common/bean/a;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->a(Ljava/util/Set;Lcom/mimikko/common/bean/a;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$iCpBvk6v4JNF83HtYt92gvrxLEc(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ann()V

    return-void
.end method

.method public static synthetic lambda$jLMAOBNCyH9osg-kfHWgo_YajM0(Lcom/mimikko/common/bean/a;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->e(Lcom/mimikko/common/bean/a;)V

    return-void
.end method

.method public static synthetic lambda$rBi2xbfx2iK7R9dGn0peMsLe3bU(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->aZ(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic lambda$uEG9Vl-O_UUaUQ5uWV3Jewr3E5A(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ba(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method protected synthetic a(Ldef/bfx$b;)Landroid/support/v4/app/Fragment;
    .locals 0

    .line 53
    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->b(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    return-object p1
.end method

.method public a(ILcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;)V
    .locals 1
    .param p2    # Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;",
            ">(ITT;)V"
        }
    .end annotation

    .line 317
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvy:Landroid/util/SparseArray;

    check-cast p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$c;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public aeq()V
    .locals 4

    .line 190
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    .line 191
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    const v3, 0x106000b

    goto :goto_0

    :cond_0
    sget v3, Ldef/bak$f;->textColorGrayDark:I

    :goto_0
    invoke-static {v2, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    .line 193
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v3

    invoke-virtual {v3}, Ldef/bja;->getSkinThemeColor()I

    move-result v3

    .line 191
    invoke-virtual {v1, v2, v3}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setTabTextColors(II)V

    .line 194
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setSelectedTabIndicatorColor(I)V

    .line 195
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->mContext:Landroid/content/Context;

    if-nez v0, :cond_1

    sget v0, Ldef/bak$f;->contentBackgroundWhite:I

    goto :goto_1

    :cond_1
    sget v0, Ldef/bak$f;->contentBackgroundCustom:I

    :goto_1
    invoke-static {v2, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setBackgroundColor(I)V

    .line 197
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    if-eqz v0, :cond_3

    .line 198
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-nez v0, :cond_2

    .line 199
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    goto :goto_2

    :cond_2
    const/4 v0, -0x1

    .line 200
    :goto_2
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getHomeImageView()Landroid/widget/ImageView;

    move-result-object v1

    invoke-static {v1, v0}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 201
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getMenuImageView()Landroid/widget/ImageView;

    move-result-object v1

    invoke-static {v1, v0}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    :cond_3
    return-void
.end method

.method public ahz()V
    .locals 4

    .line 207
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 208
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$GL3xGr4FcKxfhktO2UrMsKObB7Y;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$GL3xGr4FcKxfhktO2UrMsKObB7Y;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->post(Ljava/lang/Runnable;)Z

    .line 211
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 212
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->eH(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    const-string v1, "FollowBangumiFragment"

    .line 213
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fetchData followedIds="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_2

    .line 214
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 219
    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvK:Ldef/bal;

    invoke-interface {v1, v0}, Ldef/bal;->aQ(Ljava/util/List;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d$1;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->mContext:Landroid/content/Context;

    invoke-direct {v1, p0, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d$1;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;Landroid/content/Context;)V

    .line 239
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->agL()Ldef/bnu;

    move-result-object v2

    .line 219
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void

    .line 215
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvB:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 216
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->amY()V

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

    .line 323
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvB:Ljava/util/List;

    return-object v0
.end method

.method public amT()I
    .locals 1

    .line 100
    sget v0, Ldef/bak$i;->view_pager:I

    return v0
.end method

.method public amU()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;",
            ">;"
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->eJ(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 106
    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;-><init>()V

    const-string v2, "\u5168\u90e8"

    .line 107
    iput-object v2, v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->title:Ljava/lang/String;

    const/4 v2, 0x0

    .line 108
    iput v2, v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->weekDay:I

    .line 109
    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-object v0
.end method

.method public amY()V
    .locals 2

    .line 252
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "FollowBangumiFragment"

    const-string v1, "onLoadSuccess..."

    .line 255
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 256
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvx:Z

    .line 257
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    invoke-virtual {v1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 259
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    if-ltz v0, :cond_2

    .line 260
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cRZ:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    goto :goto_0

    .line 263
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->amQ()Ljava/util/List;

    move-result-object v0

    .line 264
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->aU(Ljava/util/List;)V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public amZ()V
    .locals 2

    .line 299
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "FollowBangumiFragment"

    const-string v1, "onLoadFailure..."

    .line 302
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 303
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvx:Z

    .line 304
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 307
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    .line 308
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvy:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;

    if-eqz v0, :cond_1

    .line 310
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;->amP()V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public ana()Z
    .locals 1

    .line 333
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvx:Z

    return v0
.end method

.method public ane()Z
    .locals 1

    .line 338
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvT:Z

    return v0
.end method

.method public anf()Ljava/util/List;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 367
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvS:Ljava/util/List;

    return-object v0
.end method

.method protected b(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;)Landroid/support/v4/app/Fragment;
    .locals 0

    .line 115
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->c(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;)Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;

    move-result-object p1

    return-object p1
.end method

.method public gG(Ljava/lang/String;)V
    .locals 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 344
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvB:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/common/bean/a;

    .line 345
    invoke-virtual {v1}, Lcom/mimikko/common/bean/a;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    const-string v0, "FollowBangumiFragment"

    .line 350
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "toggleSelectStatus banItem is="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v1, :cond_2

    return-void

    .line 354
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvS:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 355
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvS:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    .line 357
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvS:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 360
    :goto_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvS:Ljava/util/List;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->k(Ljava/util/List;I)V

    .line 361
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvS:Ljava/util/List;

    invoke-virtual {v1}, Lcom/mimikko/common/bean/a;->Xs()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->k(Ljava/util/List;I)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 95
    sget v0, Ldef/bak$l;->fragment_followed_bangumi_list:I

    return v0
.end method

.method public kR()Z
    .locals 1

    .line 445
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvT:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 446
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->dU(Z)V

    const/4 v0, 0x1

    return v0

    .line 449
    :cond_0
    invoke-super {p0}, Ldef/bjr;->kR()Z

    move-result v0

    return v0
.end method

.method public lW(I)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30061
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 456
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$Xpdn6osP2Ij4WLnHnUSChh4wEFs;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$Xpdn6osP2Ij4WLnHnUSChh4wEFs;

    .line 457
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 458
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->agL()Ldef/bnu;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->compose(Lio/reactivex/ObservableTransformer;)Lio/reactivex/Observable;

    move-result-object p1

    .line 459
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 460
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$rBi2xbfx2iK7R9dGn0peMsLe3bU;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$rBi2xbfx2iK7R9dGn0peMsLe3bU;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)V

    .line 461
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void

    .line 473
    :cond_0
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cRW:Z

    if-eqz p1, :cond_1

    .line 474
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ahz()V

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    .line 476
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cqm:Z

    :goto_0
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 121
    invoke-super {p0, p1, p2, p3}, Ldef/bjr;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x6f

    if-ne v0, p1, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    const-string p1, "typeExtra"

    .line 123
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "FollowBangumiFragment"

    .line 124
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onActivityResult bangumiId="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 125
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cqm:Z

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 82
    invoke-super {p0, p1}, Ldef/bjr;->onCreate(Landroid/os/Bundle;)V

    .line 83
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class v0, Ldef/bal;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bal;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvK:Ldef/bal;

    .line 84
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 89
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    .line 90
    invoke-super {p0}, Ldef/bjr;->onDestroy()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 141
    invoke-super {p0, p1, p2}, Ldef/bjr;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 142
    sget p2, Ldef/bak$i;->toolbar:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    .line 143
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setFitsSystemWindows(Z)V

    .line 144
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->mContext:Landroid/content/Context;

    invoke-static {v1}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p2, v0, v1, v0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setPadding(IIII)V

    .line 145
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    const-string v1, "\u5728\u8ffd\u65b0\u756a"

    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setTitle(Ljava/lang/CharSequence;)V

    .line 146
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    sget v1, Ldef/bak$h;->ic_setting_white_20dp:I

    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setNavigationIcon(I)V

    .line 147
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$M-02o28NI8IeMXs6qYY1yHHV9_k;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$M-02o28NI8IeMXs6qYY1yHHV9_k;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)V

    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    sget v1, Ldef/bak$h;->ic_btn_share_20dp:I

    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setMenuIcon(I)V

    .line 149
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$1ppgIQ3oltp9AyP-X93-iXz6q0M;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$1ppgIQ3oltp9AyP-X93-iXz6q0M;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)V

    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setMenuOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 150
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ank()V

    .line 153
    sget p2, Ldef/bak$i;->tab_layout:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    .line 154
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setupWithViewPager(Landroid/support/v4/view/ViewPager;)V

    .line 155
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->aeq()V

    .line 157
    sget p2, Ldef/bak$i;->swipe_refresh:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 158
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 p2, 0x1

    new-array p2, p2, [I

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->getSkinThemeColor()I

    move-result v1

    aput v1, p2, v0

    invoke-virtual {p1, p2}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 159
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cbm:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-instance p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$Cy3B_GpSdrK7_N6BkSw9xTm_gIE;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$d$Cy3B_GpSdrK7_N6BkSw9xTm_gIE;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)V

    invoke-virtual {p1, p2}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    return-void
.end method

.method public refresh()V
    .locals 0

    return-void
.end method

.method public setUserVisibleHint(Z)V
    .locals 1

    .line 131
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cqm:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cRV:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cRX:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 132
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->cqm:Z

    .line 133
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ahz()V

    .line 135
    :cond_0
    invoke-super {p0, p1}, Ldef/bjr;->setUserVisibleHint(Z)V

    return-void
.end method
