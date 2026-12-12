.class public Ldef/awr;
.super Ljava/lang/Object;
.source "GuidePresenter.java"


# static fields
.field public static final bYM:Z = false

.field public static final bYT:I = 0x0

.field public static final bYU:I = 0x1

.field public static final bYV:I = 0x2

.field public static final bYW:I = 0x3

.field public static final bYX:I = 0x4

.field public static final bYY:I = 0x5

.field public static final bYZ:I = 0x6

.field public static final bZa:I = 0x7


# instance fields
.field bYN:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

.field private bYO:Lcom/mimikko/common/config/enums/Career;

.field private bYP:Ljava/lang/String;

.field private bYQ:Ljava/util/Date;

.field private bYR:Z

.field private bYS:Z

.field private mHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;)V
    .locals 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 29
    iput-boolean v0, p0, Ldef/awr;->bYR:Z

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Ldef/awr;->bYS:Z

    .line 41
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Ldef/awr;->mHandler:Landroid/os/Handler;

    .line 44
    iput-object p1, p0, Ldef/awr;->bYN:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    .line 50
    invoke-direct {p0}, Ldef/awr;->adp()V

    return-void
.end method

.method private static synthetic a(Ljava/lang/Runnable;Landroid/media/MediaPlayer;)V
    .locals 0

    .line 161
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private adp()V
    .locals 2

    .line 54
    sget-object v0, Lcom/mimikko/common/config/enums/Career;->STUDENT:Lcom/mimikko/common/config/enums/Career;

    iput-object v0, p0, Ldef/awr;->bYO:Lcom/mimikko/common/config/enums/Career;

    .line 55
    iget-object v0, p0, Ldef/awr;->bYN:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Ldef/awf$m;->text_luancher_name:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/awr;->bYP:Ljava/lang/String;

    .line 56
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Ldef/awr;->bYQ:Ljava/util/Date;

    const/4 v0, 0x1

    .line 57
    iput-boolean v0, p0, Ldef/awr;->bYR:Z

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/config/enums/Career;)V
    .locals 0

    .line 113
    iput-object p1, p0, Ldef/awr;->bYO:Lcom/mimikko/common/config/enums/Career;

    return-void
.end method

.method public ada()V
    .locals 1

    .line 80
    iget-object v0, p0, Ldef/awr;->bYN:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->ada()V

    return-void
.end method

.method public adb()V
    .locals 1

    .line 87
    iget-object v0, p0, Ldef/awr;->bYN:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->adb()V

    return-void
.end method

.method public adq()V
    .locals 0

    return-void
.end method

.method public adr()Landroid/view/animation/Animation;
    .locals 2

    .line 91
    iget-object v0, p0, Ldef/awr;->bYN:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Ldef/awf$a;->fade_in_guide:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    return-object v0
.end method

.method public ads()V
    .locals 2

    .line 102
    invoke-static {}, Ldef/aws;->adz()Ldef/aws;

    move-result-object v0

    invoke-virtual {p0}, Ldef/awr;->adw()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/aws;->fD(Ljava/lang/String;)V

    .line 103
    invoke-static {}, Ldef/aws;->adz()Ldef/aws;

    move-result-object v0

    iget-object v1, p0, Ldef/awr;->bYO:Lcom/mimikko/common/config/enums/Career;

    invoke-virtual {v0, v1}, Ldef/aws;->b(Lcom/mimikko/common/config/enums/Career;)V

    .line 104
    invoke-static {}, Ldef/aws;->adz()Ldef/aws;

    move-result-object v0

    invoke-virtual {p0}, Ldef/awr;->adv()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/aws;->setBirthday(Ljava/lang/String;)V

    .line 105
    invoke-static {}, Ldef/aws;->adz()Ldef/aws;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ldef/aws;->dc(Z)V

    return-void
.end method

.method public adt()Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;
    .locals 1

    .line 109
    iget-object v0, p0, Ldef/awr;->bYN:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    return-object v0
.end method

.method public adu()Ljava/lang/String;
    .locals 2

    .line 117
    iget-object v0, p0, Ldef/awr;->bYO:Lcom/mimikko/common/config/enums/Career;

    iget-object v1, p0, Ldef/awr;->bYN:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/common/config/enums/Career;->getText(Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public adv()Ljava/lang/String;
    .locals 3

    .line 125
    iget-object v0, p0, Ldef/awr;->bYQ:Ljava/util/Date;

    iget-object v1, p0, Ldef/awr;->bYN:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Ldef/awf$m;->dateformat_date_with_year_zh:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgs;->a(Ljava/util/Date;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public adw()Ljava/lang/String;
    .locals 1

    .line 133
    iget-object v0, p0, Ldef/awr;->bYP:Ljava/lang/String;

    return-object v0
.end method

.method public adx()Z
    .locals 1

    .line 141
    iget-boolean v0, p0, Ldef/awr;->bYR:Z

    return v0
.end method

.method public ady()Z
    .locals 1

    .line 145
    iget-boolean v0, p0, Ldef/awr;->bYS:Z

    return v0
.end method

.method public ba(Landroid/view/View;)V
    .locals 2

    const/4 v0, 0x0

    .line 95
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 96
    iget-object v0, p0, Ldef/awr;->bYN:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Ldef/awf$a;->fade_in_guide:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    .line 97
    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public d(Ljava/util/Date;)V
    .locals 0

    .line 121
    iput-object p1, p0, Ldef/awr;->bYQ:Ljava/util/Date;

    return-void
.end method

.method public da(Z)V
    .locals 0

    .line 137
    iput-boolean p1, p0, Ldef/awr;->bYR:Z

    return-void
.end method

.method public db(Z)V
    .locals 0

    .line 149
    iput-boolean p1, p0, Ldef/awr;->bYS:Z

    return-void
.end method

.method public fC(Ljava/lang/String;)V
    .locals 0

    .line 129
    iput-object p1, p0, Ldef/awr;->bYP:Ljava/lang/String;

    return-void
.end method

.method public ki(I)V
    .locals 0

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 153
    invoke-static {}, Ldef/awt;->adC()Ldef/awt;

    move-result-object v0

    invoke-virtual {v0}, Ldef/awt;->adE()V

    .line 154
    iget-object v0, p0, Ldef/awr;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public setCurrentItem(I)V
    .locals 1

    .line 61
    iget-object v0, p0, Ldef/awr;->bYN:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->setCurrentItem(I)V

    return-void
.end method

.method public x(Ljava/lang/Runnable;)V
    .locals 3

    .line 164
    iget-object v0, p0, Ldef/awr;->mHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x1388

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
