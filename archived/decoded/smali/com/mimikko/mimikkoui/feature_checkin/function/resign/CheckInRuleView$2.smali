.class Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView$2;
.super Landroid/webkit/WebViewClient;
.source "CheckInRuleView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;->onFinishInflate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bWp:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView$2;->bWp:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 55
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView$2;->bWp:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView$2;->bWp:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 58
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method
