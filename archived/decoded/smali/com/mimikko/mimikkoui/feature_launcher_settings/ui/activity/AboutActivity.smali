.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "AboutActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/launcher_settings/about"
.end annotation


# instance fields
.field private bYI:Landroid/widget/ImageView;

.field private caT:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    return-void
.end method

.method private adk()V
    .locals 3

    :try_start_0
    const-string v0, "https://www.mimikko.cn"

    .line 50
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 51
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 52
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 54
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private synthetic ay(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;->adk()V

    return-void
.end method

.method public static synthetic lambda$pHSubMR5Qrry4s94y3z8v4l-IKo(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;->ay(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 1

    .line 33
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->tv_url:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;->caT:Landroid/widget/TextView;

    .line 34
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->img_logo:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;->bYI:Landroid/widget/ImageView;

    const/4 v0, 0x1

    .line 35
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 0

    return-void
.end method

.method public acf()V
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;->caT:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$AboutActivity$pHSubMR5Qrry4s94y3z8v4l-IKo;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$AboutActivity$pHSubMR5Qrry4s94y3z8v4l-IKo;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 21
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->activity_about:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 26
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;->caT:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 27
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity;->bYI:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    return-void
.end method
