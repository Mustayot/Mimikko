.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "SetDefaultGuideActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/launcher/set_default_guide"
.end annotation


# instance fields
.field private cci:Landroid/webkit/WebView;

.field private ccj:Landroid/widget/ProgressBar;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;->ccj:Landroid/widget/ProgressBar;

    return-object p0
.end method


# virtual methods
.method public abY()V
    .locals 1

    .line 42
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->webview:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;->cci:Landroid/webkit/WebView;

    .line 43
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->progress_about:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;->ccj:Landroid/widget/ProgressBar;

    const/4 v0, 0x1

    .line 45
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 50
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;->cci:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    .line 52
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 53
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;->cci:Landroid/webkit/WebView;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity$1;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;->cci:Landroid/webkit/WebView;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity$2;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity$2;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 70
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;->cci:Landroid/webkit/WebView;

    const-string v1, "https://www.mimikko.cn/client/set_default_guide/"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public acf()V
    .locals 0

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 25
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->activity_set_default_guide:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    return-void
.end method

.method public onSupportNavigateUp()Z
    .locals 1

    .line 36
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;->finish()V

    .line 37
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onSupportNavigateUp()Z

    move-result v0

    return v0
.end method
