.class public Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;
.source "NewFeaturesActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/launcher_init/new_features"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "NewFeaturesActivity"


# instance fields
.field private bYf:Landroid/support/v4/view/ViewPager;

.field private bYg:Lme/relex/circleindicator/CircleIndicator;

.field private bYh:Landroid/widget/ProgressBar;

.field private bYi:Landroid/widget/LinearLayout;

.field private bYj:Landroid/widget/Button;

.field private bYk:Landroid/widget/Button;

.field bYl:Ljava/lang/String;
    .annotation build Ldef/fc;
        name = "routerPath"
    .end annotation
.end field

.field private bYm:Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

.field private bYn:Landroid/content/ServiceConnection;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;-><init>()V

    .line 62
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYm:Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    .line 112
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$2;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$2;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYn:Landroid/content/ServiceConnection;

    return-void
.end method

.method private Qz()V
    .locals 1

    .line 168
    sget v0, Ldef/awf$i;->imageSwitcher:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYf:Landroid/support/v4/view/ViewPager;

    .line 169
    sget v0, Ldef/awf$i;->indicator:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lme/relex/circleindicator/CircleIndicator;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYg:Lme/relex/circleindicator/CircleIndicator;

    .line 170
    sget v0, Ldef/awf$i;->progressBar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYh:Landroid/widget/ProgressBar;

    .line 171
    sget v0, Ldef/awf$i;->progress_wrap:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYi:Landroid/widget/LinearLayout;

    .line 172
    sget v0, Ldef/awf$i;->new_world:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYj:Landroid/widget/Button;

    .line 173
    sget v0, Ldef/awf$i;->retry:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYk:Landroid/widget/Button;

    return-void
.end method

.method private ZQ()V
    .locals 3

    const/4 v0, 0x0

    .line 178
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->setResult(I)V

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYf:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/awf$g;->common_padding:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setPageMargin(I)V

    .line 181
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYh:Landroid/widget/ProgressBar;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 183
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYf:Landroid/support/v4/view/ViewPager;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 184
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYg:Lme/relex/circleindicator/CircleIndicator;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYf:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, v1}, Lme/relex/circleindicator/CircleIndicator;->setViewPager(Landroid/support/v4/view/ViewPager;)V

    .line 186
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->add()V

    return-void
.end method

.method private ZR()V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 191
    sget v0, Ldef/awf$i;->new_world:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$2yN5Rl28rKze1v-ojot3XcYdQBI;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$2yN5Rl28rKze1v-ojot3XcYdQBI;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYh:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;Z)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->cX(Z)V

    return-void
.end method

.method private add()V
    .locals 3

    .line 202
    :try_start_0
    const-class v0, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    invoke-static {p0, v0}, Ldef/bhj;->b(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYn:Landroid/content/ServiceConnection;

    const/16 v2, 0x21

    invoke-virtual {p0, v0, v1, v2}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 205
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private synthetic as(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 p1, -0x1

    .line 192
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->setResult(I)V

    .line 193
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYl:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 194
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    .line 196
    :cond_0
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/bjl;->ai(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYi:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)Landroid/widget/Button;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYj:Landroid/widget/Button;

    return-object p0
.end method

.method private cX(Z)V
    .locals 1

    .line 133
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$Xb09SxJwAcT23SVoQwD9F8u4EJ8;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$Xb09SxJwAcT23SVoQwD9F8u4EJ8;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;Z)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic cY(Z)V
    .locals 4

    if-eqz p1, :cond_0

    const/4 v0, -0x1

    .line 135
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->setResult(I)V

    .line 137
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYi:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 138
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYj:Landroid/widget/Button;

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    const/4 v3, 0x0

    goto :goto_0

    :cond_1
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 139
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYk:Landroid/widget/Button;

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)Landroid/widget/Button;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYk:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYm:Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    return-object p0
.end method

.method public static synthetic lambda$2yN5Rl28rKze1v-ojot3XcYdQBI(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->as(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$Xb09SxJwAcT23SVoQwD9F8u4EJ8(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->cY(Z)V

    return-void
.end method


# virtual methods
.method protected abX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected getLayoutId()I
    .locals 1

    .line 145
    sget v0, Ldef/awf$l;->activity_new_features:I

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 155
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 156
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 157
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    .line 158
    invoke-static {p0}, Ldef/bhm;->ad(Landroid/app/Activity;)V

    .line 159
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->Qz()V

    .line 161
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->ZQ()V

    .line 163
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->ZR()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->bYn:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->unbindService(Landroid/content/ServiceConnection;)V

    .line 212
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 221
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
