.class public final Lcom/mimikko/mimikkoui/information_feature/function/news/a;
.super Ldef/bjq;
.source "AllNewsTypesFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/function/news/a$b;,
        Lcom/mimikko/mimikkoui/information_feature/function/news/a$a;
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0008\u0018\u0000  2\u00020\u0001:\u0002 !B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u000e\u001a\u00020\u000fH\u0016J\u0008\u0010\u0010\u001a\u00020\u0011H\u0014J\u0008\u0010\u0012\u001a\u00020\u000fH\u0002J\u0012\u0010\u0013\u001a\u00020\u000f2\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0016J\u001a\u0010\u0016\u001a\u00020\u000f2\u0006\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0014J\u000e\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u001aH\u0002J\u0016\u0010\u001b\u001a\u00020\u000f2\u000c\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u001aH\u0002J\u0010\u0010\u001d\u001a\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u0004H\u0016J\u0008\u0010\u001f\u001a\u00020\u000fH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/function/news/AllNewsTypesFragment;",
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/fragments/RxBasePageFragment;",
        "()V",
        "mHasLocalInfo",
        "",
        "mRowsBeanList",
        "",
        "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;",
        "mSharePreference",
        "Landroid/content/SharedPreferences;",
        "mTabLayout",
        "Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;",
        "mViewPager",
        "Landroid/support/v4/view/ViewPager;",
        "fetchData",
        "",
        "getLayoutId",
        "",
        "initThemeColor",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onViewInitiated",
        "view",
        "Landroid/view/View;",
        "readNewsTypeFromLocal",
        "",
        "saveNewsTypeToLocal",
        "list",
        "setUserVisibleHint",
        "isVisibleToUser",
        "updateLocalNewTabInfo",
        "Companion",
        "NewsTabFragmentPageAdapter",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "AllNewsTypesFragment"
    .annotation build Ldef/cka;
    .end annotation
.end field

.field public static final ciF:Ljava/lang/String; = "news_type_json"
    .annotation build Ldef/cka;
    .end annotation
.end field

.field public static final ciG:Lcom/mimikko/mimikkoui/information_feature/function/news/a$a;


# instance fields
.field private bYc:Landroid/support/v4/view/ViewPager;

.field private ciB:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;",
            ">;"
        }
    .end annotation
.end field

.field private ciC:Z

.field private ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

.field private ciE:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/a$a;-><init>(Ldef/bzf;)V

    sput-object v0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciG:Lcom/mimikko/mimikkoui/information_feature/function/news/a$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ldef/bjq;-><init>()V

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciB:Ljava/util/List;

    const/4 v0, 0x1

    .line 41
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciC:Z

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/a;)Ljava/util/List;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 33
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciB:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/a;Landroid/support/v4/view/ViewPager;)V
    .locals 0
    .param p1    # Landroid/support/v4/view/ViewPager;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 33
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->bYc:Landroid/support/v4/view/ViewPager;

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/a;Ljava/util/List;)V
    .locals 0
    .param p1    # Ljava/util/List;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 33
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciB:Ljava/util/List;

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/a;Z)V
    .locals 0

    .line 33
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciC:Z

    return-void
.end method

.method private final ahA()V
    .locals 4

    .line 86
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    const-string v1, "SkinManager.getInstance()"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    .line 87
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_0
    if-eqz v0, :cond_1

    .line 88
    sget v2, Lcom/mimikko/mimikkoui/information_feature/c$f;->contentBackgroundWhite_custom:I

    goto :goto_0

    .line 90
    :cond_1
    sget v2, Lcom/mimikko/mimikkoui/information_feature/c$f;->contentBackgroundWhite:I

    .line 87
    :goto_0
    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 92
    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    if-nez v2, :cond_2

    const-string v3, "mTabLayout"

    invoke-static {v3}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setBackgroundColor(I)V

    if-eqz v0, :cond_3

    const v0, 0x106000b

    goto :goto_1

    .line 96
    :cond_3
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$f;->textColorGrayDark:I

    .line 98
    :goto_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    if-nez v1, :cond_4

    const-string v2, "mTabLayout"

    invoke-static {v2}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_4
    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->mContext:Landroid/content/Context;

    invoke-static {v2, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    const-string v3, "SkinManager.getInstance()"

    invoke-static {v2, v3}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setTabTextColors(II)V

    .line 99
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    if-nez v0, :cond_5

    const-string v1, "mTabLayout"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_5
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    const-string v2, "SkinManager.getInstance()"

    invoke-static {v1, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ldef/bja;->getSkinThemeColor()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setSelectedTabIndicatorColor(I)V

    return-void
.end method

.method private final ahB()V
    .locals 4

    .line 103
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/axy;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/axy;

    .line 104
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news/a$e;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/mimikko/mimikkoui/information_feature/function/news/a$e;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/a;Landroid/content/Context;)V

    const/4 v2, 0x0

    const/16 v3, 0xa

    .line 131
    invoke-interface {v0, v2, v3}, Ldef/axy;->bo(II)Lio/reactivex/Observable;

    move-result-object v0

    check-cast v1, Lio/reactivex/Observer;

    .line 132
    sget-object v2, Lcom/trello/rxlifecycle2/android/FragmentEvent;->DESTROY:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->a(Lcom/trello/rxlifecycle2/android/FragmentEvent;)Ldef/bnu;

    move-result-object v2

    .line 131
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private final ahC()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;",
            ">;"
        }
    .end annotation

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciE:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    const-string v1, "mSharePreference"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    const-string v1, "news_type_json"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 137
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 138
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->mContext:Landroid/content/Context;

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$n;->news_type:I

    invoke-static {v0, v1}, Ldef/bgw;->I(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 140
    :cond_1
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news/a$c;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/a$c;-><init>()V

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/a$c;->fb()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 141
    new-instance v2, Lcom/google/gson/e;

    invoke-direct {v2}, Lcom/google/gson/e;-><init>()V

    invoke-virtual {v2, v0, v1}, Lcom/google/gson/e;->c(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Gson().fromJson(json, type)"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private final aq(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;",
            ">;)V"
        }
    .end annotation

    .line 146
    new-instance v0, Lcom/google/gson/e;

    invoke-direct {v0}, Lcom/google/gson/e;-><init>()V

    invoke-virtual {v0, p1}, Lcom/google/gson/e;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 147
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciE:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    const-string v1, "mSharePreference"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "news_type_json"

    .line 148
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 149
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static final synthetic b(Lcom/mimikko/mimikkoui/information_feature/function/news/a;Ljava/util/List;)V
    .locals 0
    .param p1    # Ljava/util/List;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 33
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->aq(Ljava/util/List;)V

    return-void
.end method

.method public static final synthetic b(Lcom/mimikko/mimikkoui/information_feature/function/news/a;)Z
    .locals 0

    .line 33
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciC:Z

    return p0
.end method

.method public static final synthetic c(Lcom/mimikko/mimikkoui/information_feature/function/news/a;)Landroid/support/v4/view/ViewPager;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 33
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->bYc:Landroid/support/v4/view/ViewPager;

    if-nez p0, :cond_0

    const-string v0, "mViewPager"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method


# virtual methods
.method protected a(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    const-string v0, "view"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    invoke-super {p0, p1, p2}, Ldef/bjq;->a(Landroid/view/View;Landroid/os/Bundle;)V

    .line 79
    sget p2, Lcom/mimikko/mimikkoui/information_feature/c$i;->news_common_type_view_page:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const-string v0, "view.findViewById(R.id.news_common_type_view_page)"

    invoke-static {p2, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/support/v4/view/ViewPager;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->bYc:Landroid/support/v4/view/ViewPager;

    .line 80
    sget p2, Lcom/mimikko/mimikkoui/information_feature/c$i;->news_common_type_tab_layout:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string p2, "view.findViewById(R.id.n\u2026s_common_type_tab_layout)"

    invoke-static {p1, p2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    .line 81
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciD:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    if-nez p1, :cond_0

    const-string p2, "mTabLayout"

    invoke-static {p2}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    iget-object p2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->bYc:Landroid/support/v4/view/ViewPager;

    if-nez p2, :cond_1

    const-string v0, "mViewPager"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setupWithViewPager(Landroid/support/v4/view/ViewPager;)V

    .line 82
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ahA()V

    return-void
.end method

.method public ahz()V
    .locals 4

    const-string v0, "AllNewsTypesFragment"

    const-string v1, " in fetchData..."

    .line 47
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ahC()Ljava/util/List;

    move-result-object v0

    .line 50
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciB:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 51
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciB:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 52
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciB:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciC:Z

    .line 53
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciC:Z

    if-eqz v0, :cond_2

    .line 54
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->bYc:Landroid/support/v4/view/ViewPager;

    if-nez v0, :cond_0

    const-string v1, "mViewPager"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news/a$b;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_1
    const-string v3, "fragmentManager!!"

    invoke-static {v2, v3}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciB:Ljava/util/List;

    invoke-direct {v1, v2, v3}, Lcom/mimikko/mimikkoui/information_feature/function/news/a$b;-><init>(Landroid/support/v4/app/FragmentManager;Ljava/util/List;)V

    check-cast v1, Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 57
    :cond_2
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ahB()V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 68
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$l;->fragment_common_type_news:I

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/os/Bundle;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 72
    invoke-super {p0, p1}, Ldef/bjq;->onCreate(Landroid/os/Bundle;)V

    .line 73
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldef/bjo;->gI(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "PreferenceUtils.getNormalPreferences(context)"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ciE:Landroid/content/SharedPreferences;

    return-void
.end method

.method public setUserVisibleHint(Z)V
    .locals 1

    .line 61
    invoke-super {p0, p1}, Ldef/bjq;->setUserVisibleHint(Z)V

    if-eqz p1, :cond_0

    .line 63
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$d;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/a$d;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/a;)V

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
