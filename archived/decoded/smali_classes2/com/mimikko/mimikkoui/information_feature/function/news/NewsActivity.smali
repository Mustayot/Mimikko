.class public final Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "NewsActivity.kt"

# interfaces
.implements Lcom/mimikko/mimikkoui/information_feature/function/news/c$b;
.implements Ldef/aya$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/information/newscenter"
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
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u00002\u00020\u00012\u00020\u00022\u00020\u0003:\u0001\u001fB\u0005\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\r\u001a\u00020\u000eH\u0016J\u0008\u0010\u000f\u001a\u00020\u000eH\u0016J\u0008\u0010\u0010\u001a\u00020\u0011H\u0014J\u0008\u0010\u0012\u001a\u00020\u0011H\u0014J\u0008\u0010\u0013\u001a\u00020\u0014H\u0016J\u0008\u0010\u0015\u001a\u00020\u000eH\u0016J(\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0017\u001a\u00020\u00112\u0006\u0010\u0018\u001a\u00020\u00112\u0006\u0010\u0019\u001a\u00020\u00112\u0006\u0010\u001a\u001a\u00020\u0011H\u0014J\u0008\u0010\u001b\u001a\u00020\u000eH\u0016J\u0012\u0010\u001c\u001a\u00020\u000e2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0014R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006 "
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;",
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;",
        "Lcom/mimikko/mimikkoui/information_feature/function/news/SelectedNewsFragment$SelectedNewsFragmentListener;",
        "Lcom/mimikko/mimikkoui/information_feature/task/NewsTaskNewVersionUtils$NewsTaskUtilsListener;",
        "()V",
        "mNavigation",
        "Landroid/support/design/widget/BottomNavigationView;",
        "mNewsMainPageAdapter",
        "Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$NewsMainPageAdapter;",
        "mSearchEditText",
        "Landroid/widget/EditText;",
        "mViewPager",
        "Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;",
        "disableAllNewsFragmentsButton",
        "",
        "enableAllNewsFragmentsButton",
        "getLayoutId",
        "",
        "getToolbarLayoutId",
        "needManiViewPaddingTop",
        "",
        "onBackPressed",
        "onChangeCustomSkin",
        "skinThemeColor",
        "unSelctorThemeColor",
        "bgWhiteTrans",
        "colorWhite",
        "onInitListener",
        "onInitView",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "NewsMainPageAdapter",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field private ciP:Landroid/widget/EditText;

.field private ciQ:Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

.field private ciR:Landroid/support/design/widget/BottomNavigationView;

.field private ciS:Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$a;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;)Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciQ:Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    if-nez p0, :cond_0

    const-string v0, "mViewPager"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;)V
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 28
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciQ:Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    return-void
.end method


# virtual methods
.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected abX()I
    .locals 1

    .line 106
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$l;->common_search_toolbar_white:I

    return v0
.end method

.method public acf()V
    .locals 2

    .line 50
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciP:Landroid/widget/EditText;

    if-nez v0, :cond_0

    const-string v1, "mSearchEditText"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$b;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$b;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;)V

    check-cast v1, Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 55
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciR:Landroid/support/design/widget/BottomNavigationView;

    if-nez v0, :cond_1

    const-string v1, "mNavigation"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$c;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$c;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;)V

    check-cast v1, Landroid/support/design/widget/BottomNavigationView$OnNavigationItemSelectedListener;

    invoke-virtual {v0, v1}, Landroid/support/design/widget/BottomNavigationView;->setOnNavigationItemSelectedListener(Landroid/support/design/widget/BottomNavigationView$OnNavigationItemSelectedListener;)V

    return-void
.end method

.method public ahE()V
    .locals 2

    .line 86
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciR:Landroid/support/design/widget/BottomNavigationView;

    if-nez v0, :cond_0

    const-string v1, "mNavigation"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$i;->navigation_discovery:I

    invoke-virtual {v0, v1}, Landroid/support/design/widget/BottomNavigationView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "mNavigation.findViewById\u2026.id.navigation_discovery)"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    return-void
.end method

.method public ahF()V
    .locals 2

    .line 91
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciR:Landroid/support/design/widget/BottomNavigationView;

    if-nez v0, :cond_0

    const-string v1, "mNavigation"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$i;->navigation_discovery:I

    invoke-virtual {v0, v1}, Landroid/support/design/widget/BottomNavigationView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "mNavigation.findViewById\u2026.id.navigation_discovery)"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 103
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$l;->activity_news:I

    return v0
.end method

.method protected o(IIII)V
    .locals 1

    .line 66
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    const-string p2, "SkinManager.getInstance()"

    invoke-static {p1, p2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result p1

    .line 67
    move-object p2, p0

    check-cast p2, Landroid/content/Context;

    if-eqz p1, :cond_0

    .line 68
    sget p3, Lcom/mimikko/mimikkoui/information_feature/c$f;->contentBackgroundWhite_custom:I

    goto :goto_0

    .line 70
    :cond_0
    sget p3, Lcom/mimikko/mimikkoui/information_feature/c$f;->contentBackgroundWhite:I

    .line 67
    :goto_0
    invoke-static {p2, p3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p3

    .line 72
    iget-object p4, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciR:Landroid/support/design/widget/BottomNavigationView;

    if-nez p4, :cond_1

    const-string v0, "mNavigation"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p4, p3}, Landroid/support/design/widget/BottomNavigationView;->setBackgroundColor(I)V

    const p3, 0x10100a0

    if-eqz p1, :cond_2

    const p1, 0x106000b

    goto :goto_1

    .line 77
    :cond_2
    sget p1, Lcom/mimikko/mimikkoui/information_feature/c$f;->textColorGrayDark:I

    .line 74
    :goto_1
    invoke-static {p2, p1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    .line 79
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p2

    const-string p4, "SkinManager.getInstance()"

    invoke-static {p2, p4}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ldef/bja;->getSkinThemeColor()I

    move-result p2

    .line 73
    invoke-static {p3, p1, p2}, Ldef/bgr;->s(III)Landroid/content/res/ColorStateList;

    move-result-object p1

    const-string p2, "ColorUtils.createColorSt\u2026nstance().skinThemeColor)"

    invoke-static {p1, p2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    iget-object p2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciR:Landroid/support/design/widget/BottomNavigationView;

    if-nez p2, :cond_3

    const-string p3, "mNavigation"

    invoke-static {p3}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_3
    invoke-virtual {p2, p1}, Landroid/support/design/widget/BottomNavigationView;->setItemIconTintList(Landroid/content/res/ColorStateList;)V

    .line 81
    iget-object p2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciR:Landroid/support/design/widget/BottomNavigationView;

    if-nez p2, :cond_4

    const-string p3, "mNavigation"

    invoke-static {p3}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_4
    invoke-virtual {p2, p1}, Landroid/support/design/widget/BottomNavigationView;->setItemTextColor(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 36
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    .line 37
    sget p1, Lcom/mimikko/mimikkoui/information_feature/c$i;->search_editor:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(R.id.search_editor)"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciP:Landroid/widget/EditText;

    .line 38
    sget p1, Lcom/mimikko/mimikkoui/information_feature/c$i;->news_viewpager:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(R.id.news_viewpager)"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciQ:Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    .line 39
    sget p1, Lcom/mimikko/mimikkoui/information_feature/c$i;->news_bottom_navigation:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(R.id.news_bottom_navigation)"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/support/design/widget/BottomNavigationView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciR:Landroid/support/design/widget/BottomNavigationView;

    .line 40
    sget p1, Lcom/mimikko/mimikkoui/information_feature/c$i;->cancel:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById<TextView>(R.id.cancel)"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 41
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciP:Landroid/widget/EditText;

    if-nez p1, :cond_0

    const-string v0, "mSearchEditText"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$o;->mimikko_news_search_hint:I

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(I)V

    .line 42
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciP:Landroid/widget/EditText;

    if-nez p1, :cond_1

    const-string v0, "mSearchEditText"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 43
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciP:Landroid/widget/EditText;

    if-nez p1, :cond_2

    const-string v1, "mSearchEditText"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setCursorVisible(Z)V

    .line 44
    new-instance p1, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$a;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const-string v1, "supportFragmentManager"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$a;-><init>(Landroid/support/v4/app/FragmentManager;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciS:Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$a;

    .line 45
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciQ:Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    if-nez p1, :cond_3

    const-string v0, "mViewPager"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->ciS:Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$a;

    if-nez v0, :cond_4

    const-string v1, "mNewsMainPageAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_4
    check-cast v0, Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 46
    move-object p1, p0

    check-cast p1, Ldef/aya$a;

    invoke-static {p1}, Ldef/aya;->a(Ldef/aya$a;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 96
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 99
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onBackPressed()V

    return-void
.end method
