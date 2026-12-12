.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "BangumiCenterActivity.java"

# interfaces
.implements Landroid/support/design/widget/BottomNavigationView$OnNavigationItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/bangumi/main"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BangumiCenterActivity"

.field public static final cuP:Ljava/lang/String; = "which_tab"

.field public static final cuQ:I = 0x0

.field public static final cuR:I = 0x1


# instance fields
.field private bYc:Landroid/support/v4/view/ViewPager;

.field cuS:Landroid/support/design/widget/BottomNavigationView;

.field cuT:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;

.field mFragments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bfv;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 42
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;->amS()Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->cuT:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;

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

    const/4 v0, 0x0

    return v0
.end method

.method public abY()V
    .locals 5

    .line 61
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->abY()V

    .line 62
    sget v0, Ldef/bak$i;->navigation:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/design/widget/BottomNavigationView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->cuS:Landroid/support/design/widget/BottomNavigationView;

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->cuS:Landroid/support/design/widget/BottomNavigationView;

    invoke-virtual {v0, p0}, Landroid/support/design/widget/BottomNavigationView;->setOnNavigationItemSelectedListener(Landroid/support/design/widget/BottomNavigationView$OnNavigationItemSelectedListener;)V

    .line 64
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    .line 67
    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x106000b

    goto :goto_0

    :cond_0
    sget v1, Ldef/bak$f;->textColorGrayDark:I

    :goto_0
    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 69
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    const v3, 0x10100a0

    .line 66
    invoke-static {v3, v1, v2}, Ldef/bgr;->s(III)Landroid/content/res/ColorStateList;

    move-result-object v1

    .line 70
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->cuS:Landroid/support/design/widget/BottomNavigationView;

    invoke-virtual {v2, v1}, Landroid/support/design/widget/BottomNavigationView;->setItemIconTintList(Landroid/content/res/ColorStateList;)V

    .line 71
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->cuS:Landroid/support/design/widget/BottomNavigationView;

    invoke-virtual {v2, v1}, Landroid/support/design/widget/BottomNavigationView;->setItemTextColor(Landroid/content/res/ColorStateList;)V

    .line 72
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->cuS:Landroid/support/design/widget/BottomNavigationView;

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-nez v0, :cond_1

    sget v0, Ldef/bak$f;->contentBackgroundWhite:I

    goto :goto_1

    :cond_1
    sget v0, Ldef/bak$f;->contentBackgroundCustom:I

    :goto_1
    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/support/design/widget/BottomNavigationView;->setBackgroundColor(I)V

    .line 74
    sget v0, Ldef/bak$i;->view_pager:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->bYc:Landroid/support/v4/view/ViewPager;

    const/4 v0, 0x2

    .line 75
    new-array v0, v0, [Ldef/bfv;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->cuT:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 76
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->anj()Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    .line 75
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->mFragments:Ljava/util/List;

    .line 77
    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity$a;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->mFragments:Ljava/util/List;

    invoke-direct {v0, v1, v4}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity$a;-><init>(Landroid/support/v4/app/FragmentManager;Ljava/util/List;)V

    .line 79
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 81
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "which_tab"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 82
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->bYc:Landroid/support/v4/view/ViewPager;

    if-ne v0, v3, :cond_2

    const/4 v2, 0x1

    :cond_2
    invoke-virtual {v1, v2}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public getCurrentItem()I
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    return v0
.end method

.method protected getLayoutId()I
    .locals 1

    .line 51
    sget v0, Ldef/bak$l;->activity_bangumi_center:I

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 115
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 116
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->mFragments:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 117
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->mFragments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/support/v4/app/Fragment;

    .line 118
    invoke-virtual {v1, p1, p2, p3}, Landroid/support/v4/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 145
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 149
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    .line 150
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->mFragments:Ljava/util/List;

    if-eqz v1, :cond_1

    if-ltz v0, :cond_1

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->mFragments:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 151
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->mFragments:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bfv;

    invoke-virtual {v0}, Ldef/bfv;->kR()Z

    move-result v0

    if-nez v0, :cond_2

    .line 152
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onBackPressed()V

    goto :goto_0

    .line 155
    :cond_1
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onBackPressed()V

    :cond_2
    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 162
    invoke-static {}, Ldef/bid;->auF()Ldef/bid;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/bid;->gw(Landroid/content/Context;)V

    .line 163
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    return-void
.end method

.method public onNavigationItemSelected(Landroid/view/MenuItem;)Z
    .locals 3
    .param p1    # Landroid/view/MenuItem;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 87
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string p1, "BangumiCenterActivity"

    const-string v0, "onNavigationItemSelected GuideTaskManager hasGuideUI"

    .line 88
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 91
    :cond_0
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    .line 92
    sget v0, Ldef/bak$i;->navigation_bangumi_all:I

    const/4 v2, 0x1

    if-ne p1, v0, :cond_1

    .line 93
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v1, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    goto :goto_0

    .line 94
    :cond_1
    sget v0, Ldef/bak$i;->navigation_bangumi_follow:I

    if-ne p1, v0, :cond_2

    .line 95
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v2, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    :goto_0
    return v2

    :cond_2
    return v1
.end method

.method public setCurrentItem(I)V
    .locals 3

    const-string v0, "BangumiCenterActivity"

    .line 103
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  setCurrentItem  position = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;->bYc:Landroid/support/v4/view/ViewPager;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    return-void
.end method
