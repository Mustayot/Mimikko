.class public Ldef/awl;
.super Ldef/awi;
.source "ConfirmFragment.java"


# instance fields
.field bYB:Landroid/widget/TextView;

.field bYC:Landroid/widget/TextView;

.field bYD:Landroid/widget/TextView;

.field bYE:Landroid/widget/TextView;

.field bYs:Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

.field bYt:Ldef/awr;

.field private final bYw:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ldef/awi;-><init>()V

    const/4 v0, 0x5

    .line 18
    iput v0, p0, Ldef/awl;->bYw:I

    return-void
.end method

.method private ZQ()V
    .locals 3

    .line 58
    iget-object v0, p0, Ldef/awl;->bYB:Landroid/widget/TextView;

    iget-object v1, p0, Ldef/awl;->bYt:Ldef/awr;

    invoke-virtual {v1}, Ldef/awr;->adu()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    iget-object v0, p0, Ldef/awl;->bYC:Landroid/widget/TextView;

    iget-object v1, p0, Ldef/awl;->bYt:Ldef/awr;

    invoke-virtual {v1}, Ldef/awr;->adv()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 60
    iget-object v0, p0, Ldef/awl;->bYD:Landroid/widget/TextView;

    iget-object v1, p0, Ldef/awl;->bYt:Ldef/awr;

    invoke-virtual {v1}, Ldef/awr;->adw()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 61
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/b;->aal()Lcom/mimikko/mimikkoui/desktopresolver/b;

    move-result-object v0

    invoke-virtual {p0}, Ldef/awl;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/desktopresolver/b;->cD(Landroid/content/Context;)Z

    move-result v0

    .line 62
    iget-object v1, p0, Ldef/awl;->bYE:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const-string v2, "\u662f"

    goto :goto_0

    :cond_0
    const-string v2, "\u5426"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    iget-object v1, p0, Ldef/awl;->bYt:Ldef/awr;

    invoke-virtual {v1, v0}, Ldef/awr;->da(Z)V

    .line 64
    iget-object v0, p0, Ldef/awl;->bYt:Ldef/awr;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ldef/awr;->db(Z)V

    return-void
.end method

.method private ZR()V
    .locals 2

    .line 69
    iget-object v0, p0, Ldef/awl;->bYs:Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

    invoke-virtual {p0, v0}, Ldef/awl;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$awl$l1bFPB-a9rp667ew-bOu6QOjCfU;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awl$l1bFPB-a9rp667ew-bOu6QOjCfU;-><init>(Ldef/awl;)V

    .line 70
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 72
    sget v0, Ldef/awf$i;->btn_confirm_back:I

    invoke-virtual {p0, v0}, Ldef/awl;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$awl$4fxmgvzBFTEh0XGkDQjlj9VN-sY;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awl$4fxmgvzBFTEh0XGkDQjlj9VN-sY;-><init>(Ldef/awl;)V

    .line 73
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private synthetic as(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    iget-object p1, p0, Ldef/awl;->bYt:Ldef/awr;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Ldef/awr;->setCurrentItem(I)V

    return-void
.end method

.method private synthetic at(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 70
    iget-object p1, p0, Ldef/awl;->bYt:Ldef/awr;

    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Ldef/awr;->setCurrentItem(I)V

    return-void
.end method

.method public static synthetic lambda$4fxmgvzBFTEh0XGkDQjlj9VN-sY(Ldef/awl;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/awl;->as(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$l1bFPB-a9rp667ew-bOu6QOjCfU(Ldef/awl;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/awl;->at(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected aV(Landroid/view/View;)V
    .locals 1

    .line 33
    invoke-virtual {p0}, Ldef/awl;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->adc()Ldef/awr;

    move-result-object v0

    iput-object v0, p0, Ldef/awl;->bYt:Ldef/awr;

    .line 35
    sget v0, Ldef/awf$i;->btn_confirm_next:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

    iput-object v0, p0, Ldef/awl;->bYs:Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

    .line 36
    sget v0, Ldef/awf$i;->tv_confirm_career:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/awl;->bYB:Landroid/widget/TextView;

    .line 37
    sget v0, Ldef/awf$i;->tv_confirm_birthday:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/awl;->bYC:Landroid/widget/TextView;

    .line 38
    sget v0, Ldef/awf$i;->tv_confirm_launcher:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/awl;->bYD:Landroid/widget/TextView;

    .line 39
    sget v0, Ldef/awf$i;->tv_is_set_def:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ldef/awl;->bYE:Landroid/widget/TextView;

    return-void
.end method

.method protected aW(Landroid/view/View;)V
    .locals 0

    .line 44
    invoke-super {p0, p1}, Ldef/awi;->aW(Landroid/view/View;)V

    .line 45
    invoke-direct {p0}, Ldef/awl;->ZR()V

    return-void
.end method

.method protected adg()I
    .locals 1

    .line 28
    sget v0, Ldef/awf$l;->fragment_new_confirm:I

    return v0
.end method

.method public setUserVisibleHint(Z)V
    .locals 1

    .line 50
    invoke-super {p0, p1}, Ldef/awi;->setUserVisibleHint(Z)V

    if-eqz p1, :cond_0

    .line 52
    invoke-direct {p0}, Ldef/awl;->ZQ()V

    .line 53
    iget-object p1, p0, Ldef/awl;->bYt:Ldef/awr;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Ldef/awr;->ki(I)V

    :cond_0
    return-void
.end method
