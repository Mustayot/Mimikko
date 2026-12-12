.class Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$2;
.super Ljava/lang/Object;
.source "NewFeaturesActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$2;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 115
    invoke-static {p2}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    move-result-object p1

    .line 118
    :try_start_0
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$2;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->e(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;->initServant(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V

    const-string p1, "NewFeaturesActivity"

    const-string p2, "onServiceConnected: Servant init start"

    .line 119
    invoke-static {p1, p2}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 121
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    const-string p1, "NewFeaturesActivity"

    const-string v0, "onServiceConnected disconnected"

    .line 127
    invoke-static {p1, v0}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
