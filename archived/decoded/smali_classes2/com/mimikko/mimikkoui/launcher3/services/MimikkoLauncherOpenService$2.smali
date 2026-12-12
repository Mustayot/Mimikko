.class Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService$2;
.super Ljava/lang/Object;
.source "MimikkoLauncherOpenService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;->clearIconCache(Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cud:Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;

.field final synthetic cue:Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService$2;->cud:Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService$2;->cue:Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 53
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/services/MimikkoLauncherOpenService$2;->cue:Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;->onFinish()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 55
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_0
    return-void
.end method
