.class Ldef/bkx$1;
.super Ljava/lang/Object;
.source "ServantManager.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bkx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dhX:Ldef/bkx;


# direct methods
.method constructor <init>(Ldef/bkx;)V
    .locals 0

    .line 55
    iput-object p1, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    const-string p1, "ServantManager"

    const-string v0, "in onServiceConnected"

    .line 58
    invoke-static {p1, v0}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    iget-object p1, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ldef/bkx;->a(Ldef/bkx;Z)V

    .line 60
    iget-object p1, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bkx;->a(Ldef/bkx;Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;)Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    .line 62
    :try_start_0
    iget-object p1, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-static {p1}, Ldef/bkx;->c(Ldef/bkx;)Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    move-result-object p1

    iget-object p2, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-static {p2}, Ldef/bkx;->a(Ldef/bkx;)Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

    move-result-object p2

    iget-object v0, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-static {v0}, Ldef/bkx;->b(Ldef/bkx;)I

    move-result v0

    invoke-interface {p1, p2, v0}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;->registerUpdateServantEvent(Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 64
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 66
    :goto_0
    iget-object p1, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-static {p1}, Ldef/bkx;->d(Ldef/bkx;)Lcom/mimikko/live2d/view/a$a;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 67
    iget-object p1, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-static {p1}, Ldef/bkx;->d(Ldef/bkx;)Lcom/mimikko/live2d/view/a$a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mimikko/live2d/view/a$a;->Zu()V

    :cond_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 3

    const-string p1, "ServantManager"

    const-string v0, "in onServiceDisconnected"

    .line 73
    invoke-static {p1, v0}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    :try_start_0
    iget-object p1, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-static {p1}, Ldef/bkx;->c(Ldef/bkx;)Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    move-result-object p1

    iget-object v0, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-static {v0}, Ldef/bkx;->a(Ldef/bkx;)Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

    move-result-object v0

    iget-object v1, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-static {v1}, Ldef/bkx;->b(Ldef/bkx;)I

    move-result v1

    invoke-interface {p1, v0, v1}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;->unregisterUpdateServantEvent(Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 77
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 79
    :goto_0
    iget-object p1, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldef/bkx;->a(Ldef/bkx;Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;)Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    .line 80
    iget-object p1, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldef/bkx;->b(Ldef/bkx;Z)V

    .line 81
    iget-object p1, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-static {p1}, Ldef/bkx;->e(Ldef/bkx;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-static {p1}, Ldef/bkx;->f(Ldef/bkx;)Lcom/mimikko/live2d/view/Live2dView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 82
    iget-object p1, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-static {p1}, Ldef/bkx;->g(Ldef/bkx;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "onServiceDisconnected: TryBindService delay 2000ms"

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    iget-object p1, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-static {p1}, Ldef/bkx;->i(Ldef/bkx;)Lcom/mimikko/live2d/view/Live2dView;

    move-result-object p1

    iget-object v0, p0, Ldef/bkx$1;->dhX:Ldef/bkx;

    invoke-static {v0}, Ldef/bkx;->h(Ldef/bkx;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Lcom/mimikko/live2d/view/Live2dView;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
