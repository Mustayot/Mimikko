.class Ldef/axi$2;
.super Ljava/lang/Object;
.source "LauncherSettingPresenter.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/axi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cdK:Ldef/axi;


# direct methods
.method constructor <init>(Ldef/axi;)V
    .locals 0

    .line 90
    iput-object p1, p0, Ldef/axi$2;->cdK:Ldef/axi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    .line 93
    iget-object p1, p0, Ldef/axi$2;->cdK:Ldef/axi;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ldef/axi;->a(Ldef/axi;Z)Z

    .line 94
    invoke-static {p2}, Lcom/mimikko/mimikkoui/launcher_core_service/ILauncherCoreService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mimikko/mimikkoui/launcher_core_service/ILauncherCoreService;

    move-result-object p1

    .line 96
    :try_start_0
    iget-object p2, p0, Ldef/axi$2;->cdK:Ldef/axi;

    invoke-static {p2}, Ldef/axi;->a(Ldef/axi;)Ldef/axh;

    move-result-object p2

    invoke-virtual {p2}, Ldef/axh;->acz()V

    .line 97
    iget-object p2, p0, Ldef/axi$2;->cdK:Ldef/axi;

    invoke-static {p2}, Ldef/axi;->b(Ldef/axi;)Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/mimikkoui/launcher_core_service/ILauncherCoreService;->clearIconCache(Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 99
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 100
    iget-object p1, p0, Ldef/axi$2;->cdK:Ldef/axi;

    invoke-static {p1}, Ldef/axi;->a(Ldef/axi;)Ldef/axh;

    move-result-object p1

    invoke-virtual {p1}, Ldef/axh;->dismissDialog()V

    :goto_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    .line 106
    iget-object p1, p0, Ldef/axi$2;->cdK:Ldef/axi;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldef/axi;->a(Ldef/axi;Z)Z

    .line 107
    iget-object p1, p0, Ldef/axi$2;->cdK:Ldef/axi;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldef/axi;->a(Ldef/axi;Landroid/content/ServiceConnection;)Landroid/content/ServiceConnection;

    return-void
.end method
