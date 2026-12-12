.class Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity$1;
.super Ljava/lang/Object;
.source "UpgradeActivity.java"

# interfaces
.implements Lcom/tencent/bugly/beta/download/DownloadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bRI:Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity$1;->bRI:Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Lcom/tencent/bugly/beta/download/DownloadTask;)V
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity$1;->bRI:Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->e(Lcom/tencent/bugly/beta/download/DownloadTask;)V

    .line 98
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity$1;->bRI:Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->a(Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;Lcom/tencent/bugly/beta/download/DownloadTask;)V

    return-void
.end method

.method public onFailed(Lcom/tencent/bugly/beta/download/DownloadTask;ILjava/lang/String;)V
    .locals 0

    .line 104
    iget-object p2, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity$1;->bRI:Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->e(Lcom/tencent/bugly/beta/download/DownloadTask;)V

    .line 105
    iget-object p2, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity$1;->bRI:Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;

    invoke-static {p2, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->a(Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;Lcom/tencent/bugly/beta/download/DownloadTask;)V

    return-void
.end method

.method public onReceive(Lcom/tencent/bugly/beta/download/DownloadTask;)V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity$1;->bRI:Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->e(Lcom/tencent/bugly/beta/download/DownloadTask;)V

    .line 91
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity$1;->bRI:Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->a(Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;Lcom/tencent/bugly/beta/download/DownloadTask;)V

    return-void
.end method
