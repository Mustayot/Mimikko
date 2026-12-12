.class public Ldef/awp;
.super Ldef/awi;
.source "SetLauncherFragment.java"


# instance fields
.field private bYG:Z

.field private bYH:Z

.field bYs:Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

.field bYt:Ldef/awr;

.field bYz:Landroid/widget/RadioGroup;

.field private mIDefaultHomeCallBack:Lcom/mimikko/mimikkoui/desktopresolver/c;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Ldef/awi;-><init>()V

    .line 30
    new-instance v0, Ldef/-$$Lambda$awp$PABKzuStTXmp77fZsi3FaZiyCjM;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$awp$PABKzuStTXmp77fZsi3FaZiyCjM;-><init>(Ldef/awp;)V

    iput-object v0, p0, Ldef/awp;->mIDefaultHomeCallBack:Lcom/mimikko/mimikkoui/desktopresolver/c;

    return-void
.end method

.method private ZR()V
    .locals 2

    .line 68
    iget-object v0, p0, Ldef/awp;->bYz:Landroid/widget/RadioGroup;

    new-instance v1, Ldef/-$$Lambda$awp$C5nve4dKvyB4bqssCHuGVLn0fX0;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awp$C5nve4dKvyB4bqssCHuGVLn0fX0;-><init>(Ldef/awp;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 76
    iget-object v0, p0, Ldef/awp;->bYs:Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

    invoke-virtual {p0, v0}, Ldef/awp;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$awp$tHzkoFM_yqHMJaqazYs_zaGRhKM;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awp$tHzkoFM_yqHMJaqazYs_zaGRhKM;-><init>(Ldef/awp;)V

    .line 77
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 92
    sget v0, Ldef/awf$i;->btn_setlauncher_back:I

    invoke-virtual {p0, v0}, Ldef/awp;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$awp$GMqCU9IBU9DnqIilI2qVzfw8ISc;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awp$GMqCU9IBU9DnqIilI2qVzfw8ISc;-><init>(Ldef/awp;)V

    .line 93
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private synthetic au(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 79
    iget-object p1, p0, Ldef/awp;->bYt:Ldef/awr;

    invoke-virtual {p1}, Ldef/awr;->ady()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Ldef/awp;->bYH:Z

    iget-object v0, p0, Ldef/awp;->bYt:Ldef/awr;

    invoke-virtual {v0}, Ldef/awr;->adx()Z

    move-result v0

    if-eq p1, v0, :cond_0

    iget-boolean p1, p0, Ldef/awp;->bYG:Z

    if-nez p1, :cond_0

    .line 80
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/b;->aal()Lcom/mimikko/mimikkoui/desktopresolver/b;

    move-result-object p1

    invoke-virtual {p0}, Ldef/awp;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Ldef/awp;->mIDefaultHomeCallBack:Lcom/mimikko/mimikkoui/desktopresolver/c;

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/mimikkoui/desktopresolver/b;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/desktopresolver/c;)V

    return-void

    .line 84
    :cond_0
    iget-object p1, p0, Ldef/awp;->bYt:Ldef/awr;

    invoke-virtual {p1}, Ldef/awr;->ady()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Ldef/awp;->bYt:Ldef/awr;

    invoke-virtual {p1}, Ldef/awr;->adx()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Ldef/awp;->bYG:Z

    if-nez p1, :cond_1

    .line 85
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/b;->aal()Lcom/mimikko/mimikkoui/desktopresolver/b;

    move-result-object p1

    invoke-virtual {p0}, Ldef/awp;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Ldef/awp;->mIDefaultHomeCallBack:Lcom/mimikko/mimikkoui/desktopresolver/c;

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/mimikkoui/desktopresolver/b;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/desktopresolver/c;)V

    return-void

    .line 89
    :cond_1
    iget-object p1, p0, Ldef/awp;->bYt:Ldef/awr;

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Ldef/awr;->setCurrentItem(I)V

    return-void
.end method

.method private synthetic ax(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 93
    iget-object p1, p0, Ldef/awp;->bYt:Ldef/awr;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ldef/awr;->setCurrentItem(I)V

    return-void
.end method

.method private synthetic b(Landroid/widget/RadioGroup;I)V
    .locals 0

    .line 69
    sget p1, Ldef/awf$i;->rbtn_to_set:I

    if-ne p2, p1, :cond_0

    .line 70
    iget-object p1, p0, Ldef/awp;->bYt:Ldef/awr;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ldef/awr;->da(Z)V

    goto :goto_0

    .line 71
    :cond_0
    sget p1, Ldef/awf$i;->rbtn_not_set:I

    if-ne p2, p1, :cond_1

    .line 72
    iget-object p1, p0, Ldef/awp;->bYt:Ldef/awr;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ldef/awr;->da(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic cZ(Z)V
    .locals 0

    const/4 p1, 0x1

    .line 31
    iput-boolean p1, p0, Ldef/awp;->bYG:Z

    return-void
.end method

.method public static synthetic lambda$C5nve4dKvyB4bqssCHuGVLn0fX0(Ldef/awp;Landroid/widget/RadioGroup;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/awp;->b(Landroid/widget/RadioGroup;I)V

    return-void
.end method

.method public static synthetic lambda$GMqCU9IBU9DnqIilI2qVzfw8ISc(Ldef/awp;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/awp;->ax(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$PABKzuStTXmp77fZsi3FaZiyCjM(Ldef/awp;Z)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/awp;->cZ(Z)V

    return-void
.end method

.method public static synthetic lambda$tHzkoFM_yqHMJaqazYs_zaGRhKM(Ldef/awp;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/awp;->au(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected aV(Landroid/view/View;)V
    .locals 1

    .line 41
    invoke-virtual {p0}, Ldef/awp;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->adc()Ldef/awr;

    move-result-object v0

    iput-object v0, p0, Ldef/awp;->bYt:Ldef/awr;

    .line 43
    sget v0, Ldef/awf$i;->btn_setlauncher_next:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

    iput-object v0, p0, Ldef/awp;->bYs:Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

    .line 44
    sget v0, Ldef/awf$i;->rg_group_set_launcher:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioGroup;

    iput-object p1, p0, Ldef/awp;->bYz:Landroid/widget/RadioGroup;

    return-void
.end method

.method protected aW(Landroid/view/View;)V
    .locals 0

    .line 50
    invoke-super {p0, p1}, Ldef/awi;->aW(Landroid/view/View;)V

    .line 51
    invoke-direct {p0}, Ldef/awp;->ZR()V

    return-void
.end method

.method protected adg()I
    .locals 1

    .line 36
    sget v0, Ldef/awf$l;->fragment_new_setlauncher:I

    return v0
.end method

.method public setUserVisibleHint(Z)V
    .locals 1

    .line 56
    invoke-super {p0, p1}, Ldef/awi;->setUserVisibleHint(Z)V

    if-eqz p1, :cond_1

    .line 58
    iget-object p1, p0, Ldef/awp;->bYt:Ldef/awr;

    invoke-virtual {p1}, Ldef/awr;->adq()V

    .line 59
    iget-object p1, p0, Ldef/awp;->bYz:Landroid/widget/RadioGroup;

    iget-object v0, p0, Ldef/awp;->bYt:Ldef/awr;

    invoke-virtual {v0}, Ldef/awr;->adx()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Ldef/awf$i;->rbtn_to_set:I

    goto :goto_0

    :cond_0
    sget v0, Ldef/awf$i;->rbtn_not_set:I

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/RadioGroup;->check(I)V

    .line 60
    iget-object p1, p0, Ldef/awp;->bYt:Ldef/awr;

    invoke-virtual {p1}, Ldef/awr;->adx()Z

    move-result p1

    iput-boolean p1, p0, Ldef/awp;->bYH:Z

    const/4 p1, 0x0

    .line 61
    iput-boolean p1, p0, Ldef/awp;->bYG:Z

    :cond_1
    return-void
.end method
