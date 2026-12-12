.class public Ldef/awo;
.super Ldef/awi;
.source "LauncherNameFragment.java"


# instance fields
.field bYF:Landroid/widget/EditText;

.field bYt:Ldef/awr;

.field private final bYw:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ldef/awi;-><init>()V

    const/4 v0, 0x4

    .line 21
    iput v0, p0, Ldef/awo;->bYw:I

    return-void
.end method

.method private synthetic av(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    iget-object p1, p0, Ldef/awo;->bYF:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 46
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 47
    iget-object p1, p0, Ldef/awo;->bYt:Ldef/awr;

    invoke-virtual {p1}, Ldef/awr;->adt()Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    move-result-object p1

    sget v0, Ldef/awf$m;->msg_luancher_name:I

    invoke-virtual {p0, v0}, Ldef/awo;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->fB(Ljava/lang/String;)V

    return-void

    .line 50
    :cond_0
    iget-object v0, p0, Ldef/awo;->bYt:Ldef/awr;

    invoke-virtual {v0, p1}, Ldef/awr;->fC(Ljava/lang/String;)V

    .line 51
    iget-object p1, p0, Ldef/awo;->bYt:Ldef/awr;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Ldef/awr;->setCurrentItem(I)V

    return-void
.end method

.method private synthetic aw(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    iget-object p1, p0, Ldef/awo;->bYt:Ldef/awr;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Ldef/awr;->setCurrentItem(I)V

    return-void
.end method

.method public static synthetic lambda$sBCbMhA6eIO7OWk8hi3O30NanMQ(Ldef/awo;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/awo;->aw(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$wd5f7RruNkJNHor1-GAyOKNIXBQ(Ldef/awo;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/awo;->av(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected aV(Landroid/view/View;)V
    .locals 1

    .line 34
    invoke-super {p0, p1}, Ldef/awi;->aV(Landroid/view/View;)V

    .line 35
    invoke-virtual {p0}, Ldef/awo;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->adc()Ldef/awr;

    move-result-object v0

    iput-object v0, p0, Ldef/awo;->bYt:Ldef/awr;

    .line 36
    sget v0, Ldef/awf$i;->et_launcher_name:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Ldef/awo;->bYF:Landroid/widget/EditText;

    return-void
.end method

.method protected aW(Landroid/view/View;)V
    .locals 1

    .line 41
    invoke-super {p0, p1}, Ldef/awi;->aW(Landroid/view/View;)V

    .line 43
    sget p1, Ldef/awf$i;->btn_name_back:I

    invoke-virtual {p0, p1}, Ldef/awo;->kg(I)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$awo$sBCbMhA6eIO7OWk8hi3O30NanMQ;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$awo$sBCbMhA6eIO7OWk8hi3O30NanMQ;-><init>(Ldef/awo;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 44
    sget p1, Ldef/awf$i;->btn_name_next:I

    invoke-virtual {p0, p1}, Ldef/awo;->kg(I)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$awo$wd5f7RruNkJNHor1-GAyOKNIXBQ;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$awo$wd5f7RruNkJNHor1-GAyOKNIXBQ;-><init>(Ldef/awo;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected adg()I
    .locals 1

    .line 29
    sget v0, Ldef/awf$l;->fragment_new_launcher_name:I

    return v0
.end method

.method public setUserVisibleHint(Z)V
    .locals 1

    .line 57
    invoke-super {p0, p1}, Ldef/awi;->setUserVisibleHint(Z)V

    if-eqz p1, :cond_0

    .line 59
    iget-object p1, p0, Ldef/awo;->bYt:Ldef/awr;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ldef/awr;->ki(I)V

    .line 60
    iget-object p1, p0, Ldef/awo;->bYF:Landroid/widget/EditText;

    iget-object v0, p0, Ldef/awo;->bYt:Ldef/awr;

    invoke-virtual {v0}, Ldef/awr;->adw()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 61
    iget-object p1, p0, Ldef/awo;->bYF:Landroid/widget/EditText;

    iget-object v0, p0, Ldef/awo;->bYF:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    :cond_0
    return-void
.end method
