.class public Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;
.super Landroid/support/v7/app/AppCompatActivity;
.source "GuideActivity.java"

# interfaces
.implements Ldef/bij;


# annotations
.annotation build Ldef/ff;
    path = "/launcher_init/guide"
.end annotation


# instance fields
.field private bYc:Landroid/support/v4/view/ViewPager;

.field private bYd:Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;

.field private bYe:Ldef/awr;

.field private mFragments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/support/v4/app/Fragment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->mFragments:Ljava/util/List;

    return-void
.end method

.method private static synthetic a(Landroid/view/View;F)V
    .locals 3

    const/4 v0, 0x0

    .line 107
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 108
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    neg-float v1, p1

    mul-float v0, v0, v1

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/high16 v2, -0x41000000    # -0.5f

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_0

    cmpg-float v2, p1, v1

    if-ltz v2, :cond_1

    :cond_0
    cmpl-float v2, p1, v1

    if-lez v2, :cond_2

    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v2, p1, v2

    if-gez v2, :cond_2

    .line 110
    :cond_1
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    :cond_2
    cmpl-float v2, p1, v1

    if-nez v2, :cond_3

    .line 112
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    .line 114
    :cond_3
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    const/4 v0, 0x4

    .line 115
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 117
    :goto_0
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    neg-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p1, p1, v0

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method private acY()V
    .locals 4

    .line 106
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYc:Landroid/support/v4/view/ViewPager;

    sget-object v1, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$GuideActivity$oBmp-q1iiutImPdqWMtJFJiqqZU;->INSTANCE:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$GuideActivity$oBmp-q1iiutImPdqWMtJFJiqqZU;

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/support/v4/view/ViewPager;->setPageTransformer(ZLandroid/support/v4/view/ViewPager$PageTransformer;)V

    .line 120
    const-class v0, Landroid/support/v4/view/ViewPager;

    const-string v1, "mScroller"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 121
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 123
    new-instance v1, Ldef/awv;

    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-direct {v1, p0, v2}, Ldef/awv;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    const-wide/high16 v2, 0x4089000000000000L    # 800.0

    .line 124
    invoke-virtual {v1, v2, v3}, Ldef/awv;->x(D)V

    .line 125
    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 128
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private acZ()V
    .locals 2

    .line 134
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->mFragments:Ljava/util/List;

    new-instance v1, Ldef/awq;

    invoke-direct {v1}, Ldef/awq;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->mFragments:Ljava/util/List;

    new-instance v1, Ldef/awh;

    invoke-direct {v1}, Ldef/awh;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->mFragments:Ljava/util/List;

    new-instance v1, Ldef/awk;

    invoke-direct {v1}, Ldef/awk;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 137
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->mFragments:Ljava/util/List;

    new-instance v1, Ldef/awj;

    invoke-direct {v1}, Ldef/awj;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 138
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->mFragments:Ljava/util/List;

    new-instance v1, Ldef/awo;

    invoke-direct {v1}, Ldef/awo;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 139
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->mFragments:Ljava/util/List;

    new-instance v1, Ldef/awp;

    invoke-direct {v1}, Ldef/awp;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 140
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->mFragments:Ljava/util/List;

    new-instance v1, Ldef/awl;

    invoke-direct {v1}, Ldef/awl;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->mFragments:Ljava/util/List;

    new-instance v1, Ldef/awn;

    invoke-direct {v1}, Ldef/awn;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static synthetic lambda$oBmp-q1iiutImPdqWMtJFJiqqZU(Landroid/view/View;F)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->a(Landroid/view/View;F)V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 1

    .line 68
    sget v0, Ldef/awf$i;->viewpager_guide:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYc:Landroid/support/v4/view/ViewPager;

    .line 69
    sget v0, Ldef/awf$i;->starLayout:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYd:Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;

    .line 71
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    .line 72
    invoke-static {p0}, Ldef/bhm;->ad(Landroid/app/Activity;)V

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYd:Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->adL()V

    .line 77
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->acY()V

    return-void
.end method

.method public aca()V
    .locals 4

    .line 82
    new-instance v0, Ldef/awr;

    invoke-direct {v0, p0}, Ldef/awr;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYe:Ldef/awr;

    .line 84
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->acZ()V

    .line 86
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYc:Landroid/support/v4/view/ViewPager;

    new-instance v1, Ldef/awg;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->mFragments:Ljava/util/List;

    invoke-direct {v1, v2, v3}, Ldef/awg;-><init>(Landroid/support/v4/app/FragmentManager;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    const/4 v0, 0x0

    .line 88
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->setCurrentItem(I)V

    return-void
.end method

.method public acf()V
    .locals 0

    return-void
.end method

.method public ada()V
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYd:Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->adM()V

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYd:Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->adJ()V

    return-void
.end method

.method public adb()V
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYd:Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->adN()V

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYd:Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->adK()V

    return-void
.end method

.method public adc()Ldef/awr;
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYe:Ldef/awr;

    return-object v0
.end method

.method public fB(Ljava/lang/String;)V
    .locals 0

    .line 98
    invoke-static {p0, p1}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public getContext()Landroid/content/Context;
    .locals 0

    return-object p0
.end method

.method public onBackPressed()V
    .locals 2

    .line 175
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 178
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYc:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 54
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 56
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    const/4 p1, 0x1

    .line 58
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->requestWindowFeature(I)Z

    .line 59
    sget p1, Ldef/awf$l;->activity_new_guide:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->setContentView(I)V

    .line 61
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->abY()V

    .line 62
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->aca()V

    .line 63
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->acf()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 184
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onDestroy()V

    .line 185
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYe:Ldef/awr;

    invoke-virtual {v0}, Ldef/awr;->onDestroy()V

    return-void
.end method

.method public onFinish()V
    .locals 0

    .line 151
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->finish()V

    return-void
.end method

.method public setCurrentItem(I)V
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, p1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    return-void
.end method
