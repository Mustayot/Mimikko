.class Lcom/mimikko/servant/service/ServantControllerService$1;
.super Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub;
.source "ServantControllerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/service/ServantControllerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic diY:Lcom/mimikko/servant/service/ServantControllerService;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/service/ServantControllerService;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/mimikko/servant/service/ServantControllerService$1;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public initServant(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 146
    invoke-static {}, Lcom/mimikko/servant/utils/ServantInitUtils;->ayS()Lcom/mimikko/servant/utils/ServantInitUtils;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/service/ServantControllerService$1;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    const-string v2, "acfc5434-a131-4cb9-855f-88d6ac07fe3a"

    invoke-virtual {v0, v1, v2, p1}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Landroid/content/Context;Ljava/lang/String;Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V

    return-void
.end method

.method public playSound(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 151
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService$1;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    invoke-virtual {v0}, Lcom/mimikko/servant/service/ServantControllerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mimikko/servant/utils/g;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)Z

    return-void
.end method

.method public registerUpdateServantEvent(Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    if-eqz p1, :cond_0

    const-string v0, "ServantControllerService"

    .line 114
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerUpdateServantEvent "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService$1;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    iget-object v0, v0, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public sendClientPausedNotification(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "ServantControllerService"

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendClientPausedNotification mAliveId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/service/ServantControllerService$1;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    invoke-static {v2}, Lcom/mimikko/servant/service/ServantControllerService;->a(Lcom/mimikko/servant/service/ServantControllerService;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService$1;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    invoke-static {v0}, Lcom/mimikko/servant/service/ServantControllerService;->a(Lcom/mimikko/servant/service/ServantControllerService;)I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 131
    iget-object p1, p0, Lcom/mimikko/servant/service/ServantControllerService$1;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mimikko/servant/service/ServantControllerService;->a(Lcom/mimikko/servant/service/ServantControllerService;Z)Z

    .line 132
    iget-object p1, p0, Lcom/mimikko/servant/service/ServantControllerService$1;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lcom/mimikko/servant/service/ServantControllerService;->a(Lcom/mimikko/servant/service/ServantControllerService;I)I

    :cond_0
    return-void
.end method

.method public sendClientResumedNotification(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "ServantControllerService"

    .line 138
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendClientResumedNotification mAliveId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService$1;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mimikko/servant/service/ServantControllerService;->a(Lcom/mimikko/servant/service/ServantControllerService;Z)Z

    .line 140
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService$1;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    invoke-static {v0, p1}, Lcom/mimikko/servant/service/ServantControllerService;->a(Lcom/mimikko/servant/service/ServantControllerService;I)I

    .line 141
    iget-object p1, p0, Lcom/mimikko/servant/service/ServantControllerService$1;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    invoke-virtual {p1}, Lcom/mimikko/servant/service/ServantControllerService;->ayw()V

    return-void
.end method

.method public unregisterUpdateServantEvent(Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    if-eqz p1, :cond_0

    const-string v0, "ServantControllerService"

    .line 122
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unregisterUpdateServantEvent "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    iget-object p2, p0, Lcom/mimikko/servant/service/ServantControllerService$1;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    iget-object p2, p2, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    invoke-virtual {p2, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    :cond_0
    return-void
.end method
