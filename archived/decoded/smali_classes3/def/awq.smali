.class public Ldef/awq;
.super Ldef/awi;
.source "WelcomeFragment.java"


# instance fields
.field private final TAG:Ljava/lang/String;

.field bYI:Landroid/widget/ImageView;

.field bYJ:Landroid/widget/ImageView;

.field bYK:Landroid/widget/FrameLayout;

.field bYs:Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

.field bYt:Ldef/awr;

.field private final bYw:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Ldef/awi;-><init>()V

    const-string v0, "WelcomeFragment"

    .line 25
    iput-object v0, p0, Ldef/awq;->TAG:Ljava/lang/String;

    const/4 v0, 0x1

    .line 27
    iput v0, p0, Ldef/awq;->bYw:I

    return-void
.end method

.method private synthetic ZI()V
    .locals 0

    .line 86
    invoke-direct {p0}, Ldef/awq;->adn()V

    return-void
.end method

.method private adn()V
    .locals 2

    .line 91
    iget-object v0, p0, Ldef/awq;->bYJ:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 92
    iget-object v0, p0, Ldef/awq;->bYt:Ldef/awr;

    invoke-virtual {v0}, Ldef/awr;->adr()Landroid/view/animation/Animation;

    move-result-object v0

    .line 93
    iget-object v1, p0, Ldef/awq;->bYJ:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 94
    new-instance v1, Ldef/awq$1;

    invoke-direct {v1, p0}, Ldef/awq$1;-><init>(Ldef/awq;)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method private synthetic ado()V
    .locals 3

    .line 81
    iget-object v0, p0, Ldef/awq;->bYK:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x4b0

    .line 82
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 83
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Ldef/awq;->bYK:Landroid/widget/FrameLayout;

    .line 84
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getY()F

    move-result v1

    const/high16 v2, 0x43020000    # 130.0f

    sub-float/2addr v1, v2

    neg-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$awq$ChlmdHh2leO-kwjH6RLSd9ksjmg;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awq$ChlmdHh2leO-kwjH6RLSd9ksjmg;-><init>(Ldef/awq;)V

    .line 85
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method private synthetic aw(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    iget-object p1, p0, Ldef/awq;->bYt:Ldef/awr;

    invoke-virtual {p1}, Ldef/awr;->ada()V

    .line 61
    iget-object p1, p0, Ldef/awq;->bYt:Ldef/awr;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ldef/awr;->setCurrentItem(I)V

    return-void
.end method

.method public static synthetic lambda$ChlmdHh2leO-kwjH6RLSd9ksjmg(Ldef/awq;)V
    .locals 0

    invoke-direct {p0}, Ldef/awq;->ZI()V

    return-void
.end method

.method public static synthetic lambda$TkSR8n95y38HULhn21Zjx8WW-ws(Ldef/awq;)V
    .locals 0

    invoke-direct {p0}, Ldef/awq;->ado()V

    return-void
.end method

.method public static synthetic lambda$yAAgP-My1vydQqB3p0AS-D0s7xI(Ldef/awq;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/awq;->aw(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected aV(Landroid/view/View;)V
    .locals 1

    .line 44
    invoke-super {p0, p1}, Ldef/awi;->aV(Landroid/view/View;)V

    .line 45
    invoke-virtual {p0}, Ldef/awq;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->adc()Ldef/awr;

    move-result-object v0

    iput-object v0, p0, Ldef/awq;->bYt:Ldef/awr;

    .line 47
    sget v0, Ldef/awf$i;->btn_welcome_next:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

    iput-object v0, p0, Ldef/awq;->bYs:Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

    .line 48
    sget v0, Ldef/awf$i;->iv_welcome_logo:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/awq;->bYI:Landroid/widget/ImageView;

    .line 49
    sget v0, Ldef/awf$i;->iv_version:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/awq;->bYJ:Landroid/widget/ImageView;

    .line 50
    sget v0, Ldef/awf$i;->layout_welcome:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Ldef/awq;->bYK:Landroid/widget/FrameLayout;

    .line 52
    invoke-virtual {p0}, Ldef/awq;->adm()V

    return-void
.end method

.method protected aW(Landroid/view/View;)V
    .locals 1

    .line 58
    sget p1, Ldef/awf$i;->btn_welcome_next:I

    invoke-virtual {p0, p1}, Ldef/awq;->kg(I)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$awq$yAAgP-My1vydQqB3p0AS-D0s7xI;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$awq$yAAgP-My1vydQqB3p0AS-D0s7xI;-><init>(Ldef/awq;)V

    .line 59
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected adg()I
    .locals 1

    .line 39
    sget v0, Ldef/awf$l;->fragment_new_welcome:I

    return v0
.end method

.method public adm()V
    .locals 5

    .line 76
    iget-object v0, p0, Ldef/awq;->bYK:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 77
    iget-object v0, p0, Ldef/awq;->bYI:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    .line 78
    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    .line 79
    invoke-virtual {p0}, Ldef/awq;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/awf$j;->guide_logo_duration:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->getNumberOfFrames()I

    move-result v0

    mul-int v1, v1, v0

    .line 80
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v2, Ldef/-$$Lambda$awq$TkSR8n95y38HULhn21Zjx8WW-ws;

    invoke-direct {v2, p0}, Ldef/-$$Lambda$awq$TkSR8n95y38HULhn21Zjx8WW-ws;-><init>(Ldef/awq;)V

    int-to-long v3, v1

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public setUserVisibleHint(Z)V
    .locals 1

    .line 68
    invoke-super {p0, p1}, Ldef/awi;->setUserVisibleHint(Z)V

    if-eqz p1, :cond_0

    .line 69
    iget-object p1, p0, Ldef/awq;->bYt:Ldef/awr;

    if-eqz p1, :cond_0

    .line 70
    iget-object p1, p0, Ldef/awq;->bYt:Ldef/awr;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ldef/awr;->ki(I)V

    .line 71
    iget-object p1, p0, Ldef/awq;->bYt:Ldef/awr;

    invoke-virtual {p1}, Ldef/awr;->adb()V

    :cond_0
    return-void
.end method
