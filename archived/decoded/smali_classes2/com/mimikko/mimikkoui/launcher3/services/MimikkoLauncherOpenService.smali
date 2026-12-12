.class public Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;
.super Landroid/app/Service;
.source "MimikkoLauncherOpenService.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher_core_service/ILauncherCoreService;


# instance fields
.field private cuc:Landroid/os/Binder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 23
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;->cuc:Landroid/os/Binder;

    return-void
.end method

.method private c(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 1

    .line 67
    invoke-static {}, Lcom/android/launcher3/ad;->ku()Lcom/android/launcher3/ad;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 69
    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object v0

    .line 70
    invoke-virtual {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->b(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 73
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    if-eqz p2, :cond_2

    .line 76
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public clearIconCache(Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 49
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService$2;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService$2;-><init>(Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;)V

    const/4 p1, 0x0

    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;->c(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

.method public initData(Lcom/mimikko/mimikkoui/launcher_core_service/IInitDataCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 39
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;->cuc:Landroid/os/Binder;

    return-object p1
.end method
