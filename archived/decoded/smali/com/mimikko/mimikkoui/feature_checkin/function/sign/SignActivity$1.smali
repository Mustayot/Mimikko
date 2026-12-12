.class Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity$1;
.super Landroid/webkit/WebViewClient;
.source "SignActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->aca()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bXK:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity$1;->bXK:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 174
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 175
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity$1;->bXK:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 0

    if-eqz p2, :cond_0

    .line 169
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity$1;->bXK:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->ft(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
