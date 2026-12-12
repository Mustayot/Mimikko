.class public Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;
.super Landroid/widget/LinearLayout;
.source "CheckInRuleView.java"


# static fields
.field public static final bWn:Ljava/lang/String; = "https://www.mimikko.cn/client/sign/"


# instance fields
.field private bWo:Landroid/widget/ProgressBar;

.field private mWebView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;)Landroid/widget/ProgressBar;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;->bWo:Landroid/widget/ProgressBar;

    return-object p0
.end method


# virtual methods
.method protected onFinishInflate()V
    .locals 2

    .line 40
    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V

    .line 41
    sget v0, Ldef/auu$i;->webview_rule:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;->mWebView:Landroid/webkit/WebView;

    .line 42
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;->mWebView:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 43
    sget v0, Ldef/auu$i;->progress:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;->bWo:Landroid/widget/ProgressBar;

    .line 44
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    .line 45
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 46
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView$1;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 52
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView$2;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView$2;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 61
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;->mWebView:Landroid/webkit/WebView;

    const-string v1, "https://www.mimikko.cn/client/sign/"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method
