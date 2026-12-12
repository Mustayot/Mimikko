.class Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService$1;
.super Lcom/mimikko/mimikkoui/launcher_core_service/ILauncherCoreService$Stub;
.source "MimikkoLauncherOpenService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cud:Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService$1;->cud:Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_core_service/ILauncherCoreService$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public clearIconCache(Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService$1;->cud:Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;->clearIconCache(Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;)V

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
