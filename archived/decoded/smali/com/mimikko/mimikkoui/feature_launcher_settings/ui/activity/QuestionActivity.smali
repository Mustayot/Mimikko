.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "QuestionActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/launcher_settings/question"
.end annotation


# instance fields
.field private cbR:Ljava/lang/String;

.field private final cbS:Ljava/lang/String;

.field content:Ljava/lang/String;
    .annotation build Ldef/fc;
    .end annotation
.end field

.field title:Ljava/lang/String;
    .annotation build Ldef/fc;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    const-string v0, "<!DOCTYPE html><html><head>\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <style>\n        * {\n            max-width: 100% !important;\n            height: auto;\n            color: {textColor};        }\n        body{\n           background: rgba(0, 0, 0, 0);\n        }\n      </style>\n</head><body>"

    .line 27
    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;->cbR:Ljava/lang/String;

    const-string v0, "</body></html>"

    .line 44
    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;->cbS:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 6

    .line 54
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->abY()V

    const/4 v0, 0x1

    .line 55
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;->eP(Z)V

    .line 56
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v1

    invoke-virtual {v1, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 57
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;->title:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 58
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->webview:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;->kf(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/webkit/WebView;

    const/4 v2, 0x0

    .line 59
    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 60
    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setInitialScale(I)V

    .line 61
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    sget-object v3, Landroid/webkit/WebSettings$LayoutAlgorithm;->SINGLE_COLUMN:Landroid/webkit/WebSettings$LayoutAlgorithm;

    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setLayoutAlgorithm(Landroid/webkit/WebSettings$LayoutAlgorithm;)V

    .line 62
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 63
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 64
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$f;->textColorGrayDarkX_custom:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$f;->textColorGrayDarkX:I

    :goto_0
    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    .line 66
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "rgba("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x437f0000    # 255.0f

    div-float/2addr v0, v3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 69
    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;->cbR:Ljava/lang/String;

    const-string v3, "{textColor}"

    invoke-virtual {v2, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;->cbR:Ljava/lang/String;

    .line 70
    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;->content:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;->content:Ljava/lang/String;

    const-string v3, "color:black"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "color:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;->content:Ljava/lang/String;

    :goto_1
    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;->content:Ljava/lang/String;

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;->cbR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity;->content:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "</body></html>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "text/html; charset=UTF-8"

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 49
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->activity_web_view:I

    return v0
.end method
