.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "LocationPremissionActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/launcher_settings/locationpermission"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "LocationPremissionActivity"

.field private static final bRL:I = 0x32


# instance fields
.field private cbA:Landroid/widget/TextView;

.field private cbB:[Ljava/lang/String;

.field private cbC:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 28
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    const-string v1, "android.permission.ACCESS_COARSE_LOCATION"

    .line 37
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->cbB:[Ljava/lang/String;

    return-void
.end method

.method private adk()V
    .locals 2

    .line 121
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->cbC:Ldef/yt;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/yt;->set(Ljava/lang/Object;)V

    .line 122
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/launcher_settings/homewifi"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    .line 123
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->finish()V

    return-void
.end method

.method private aex()Z
    .locals 3

    .line 75
    invoke-static {p0}, Lcom/mimikko/common/utils/e;->ct(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    .line 78
    :goto_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->cbB:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_2

    .line 79
    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->cbB:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-static {p0, v2}, Landroid/support/v4/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private aey()V
    .locals 4

    .line 128
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    .line 129
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "package"

    .line 130
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v0

    const v1, 0x8000

    .line 131
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 132
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 133
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 135
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private synthetic ay(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 65
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->cbC:Ldef/yt;

    invoke-interface {p1}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 66
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->aey()V

    goto :goto_0

    .line 68
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->cbB:[Ljava/lang/String;

    const/16 v0, 0x32

    invoke-static {p0, p1, v0}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    :goto_0
    return-void
.end method

.method private static synthetic ks(I)Z
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static synthetic lambda$5Ft5nRgH5CmW3muSi6gucZyp7YM(I)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->ks(I)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$EWv819yKoSO517rNCNy_IEY7H08(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->ay(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 1

    .line 43
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 45
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->tv_desc:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->cbA:Landroid/widget/TextView;

    const/4 v0, 0x1

    .line 47
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 3

    .line 53
    invoke-static {p0}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object v0

    const-string v1, "key_permission_location"

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Boolean;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->cbC:Ldef/yt;

    .line 54
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->cbC:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->cbA:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_location_request_premission_again:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 57
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->cbA:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_location_request_premission:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public acf()V
    .locals 2

    .line 64
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->btn_open:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$LocationPremissionActivity$EWv819yKoSO517rNCNy_IEY7H08;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$LocationPremissionActivity$EWv819yKoSO517rNCNy_IEY7H08;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 98
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->activity_request_premission:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 103
    sget p2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->btn_open:I

    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->kf(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0
    .param p2    # [Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # [I
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 108
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x32

    if-ne p1, p2, :cond_0

    .line 109
    array-length p1, p3

    if-lez p1, :cond_0

    .line 110
    invoke-static {p3}, Ldef/hs;->e([I)Ldef/hs;

    move-result-object p1

    sget-object p2, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$LocationPremissionActivity$5Ft5nRgH5CmW3muSi6gucZyp7YM;->INSTANCE:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$LocationPremissionActivity$5Ft5nRgH5CmW3muSi6gucZyp7YM;

    invoke-virtual {p1, p2}, Ldef/hs;->g(Ldef/jb;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 111
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->adk()V

    goto :goto_0

    .line 113
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->aex()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 114
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->cbC:Ldef/yt;

    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p1, p2}, Ldef/yt;->set(Ljava/lang/Object;)V

    .line 115
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->cbA:Landroid/widget/TextView;

    sget p2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_location_request_premission_again:I

    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 90
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onResume()V

    .line 91
    invoke-static {p0}, Lcom/mimikko/common/utils/e;->ct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LocationPremissionActivity;->adk()V

    :cond_0
    return-void
.end method
