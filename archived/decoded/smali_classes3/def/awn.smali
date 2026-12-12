.class public Ldef/awn;
.super Ldef/awi;
.source "LastFragment.java"


# instance fields
.field bYt:Ldef/awr;

.field private final bYw:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ldef/awi;-><init>()V

    const/4 v0, 0x6

    .line 18
    iput v0, p0, Ldef/awn;->bYw:I

    return-void
.end method

.method private ZR()V
    .locals 2

    .line 45
    iget-object v0, p0, Ldef/awn;->bYt:Ldef/awr;

    new-instance v1, Ldef/-$$Lambda$awn$_d-cTba5CRNuebp97syLLhkWSs0;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awn$_d-cTba5CRNuebp97syLLhkWSs0;-><init>(Ldef/awn;)V

    invoke-virtual {v0, v1}, Ldef/awr;->x(Ljava/lang/Runnable;)V

    return-void
.end method

.method private adk()V
    .locals 2

    .line 53
    iget-object v0, p0, Ldef/awn;->bYt:Ldef/awr;

    invoke-virtual {v0}, Ldef/awr;->adt()Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->setResult(I)V

    .line 54
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object v0

    iget-object v1, p0, Ldef/awn;->bYt:Ldef/awr;

    invoke-virtual {v1}, Ldef/awr;->adt()Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bjl;->ai(Landroid/app/Activity;)V

    return-void
.end method

.method private synthetic adl()V
    .locals 1

    .line 46
    iget-object v0, p0, Ldef/awn;->bYt:Ldef/awr;

    invoke-virtual {v0}, Ldef/awr;->ads()V

    .line 47
    invoke-direct {p0}, Ldef/awn;->adk()V

    return-void
.end method

.method public static synthetic lambda$_d-cTba5CRNuebp97syLLhkWSs0(Ldef/awn;)V
    .locals 0

    invoke-direct {p0}, Ldef/awn;->adl()V

    return-void
.end method


# virtual methods
.method protected aV(Landroid/view/View;)V
    .locals 0

    .line 29
    invoke-super {p0, p1}, Ldef/awi;->aV(Landroid/view/View;)V

    .line 30
    invoke-virtual {p0}, Ldef/awn;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->adc()Ldef/awr;

    move-result-object p1

    iput-object p1, p0, Ldef/awn;->bYt:Ldef/awr;

    return-void
.end method

.method protected adg()I
    .locals 1

    .line 24
    sget v0, Ldef/awf$l;->fragment_new_last:I

    return v0
.end method

.method public onDestroyView()V
    .locals 0

    .line 59
    invoke-super {p0}, Ldef/awi;->onDestroyView()V

    return-void
.end method

.method public setUserVisibleHint(Z)V
    .locals 1

    .line 35
    invoke-super {p0, p1}, Ldef/awi;->setUserVisibleHint(Z)V

    if-eqz p1, :cond_0

    .line 37
    iget-object p1, p0, Ldef/awn;->bYt:Ldef/awr;

    invoke-virtual {p1}, Ldef/awr;->adb()V

    .line 38
    iget-object p1, p0, Ldef/awn;->bYt:Ldef/awr;

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Ldef/awr;->ki(I)V

    .line 39
    invoke-direct {p0}, Ldef/awn;->ZR()V

    :cond_0
    return-void
.end method
