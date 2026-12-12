.class Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "HomeWifiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->adX()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cbz:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity$1;->cbz:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 119
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity$1;->cbz:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 120
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity$1;->cbz:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;)Ldef/bih;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 121
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity$1;->cbz:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;)Ldef/bih;

    move-result-object p1

    check-cast p1, Ldef/axb;

    invoke-virtual {p1}, Ldef/axb;->adU()V

    :cond_0
    return-void
.end method
