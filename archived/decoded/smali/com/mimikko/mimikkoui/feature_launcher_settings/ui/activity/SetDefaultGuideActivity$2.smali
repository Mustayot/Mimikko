.class Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity$2;
.super Landroid/webkit/WebViewClient;
.source "SetDefaultGuideActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;->aca()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cck:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity$2;->cck:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity$2;->cck:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity$2;->cck:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 66
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method
