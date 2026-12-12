.class Ldef/bkx$2;
.super Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent$Stub;
.source "ServantManager.java"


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

    .line 88
    iput-object p1, p0, Ldef/bkx$2;->dhX:Ldef/bkx;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onForceUpdateNextOrder(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 3
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    if-eqz p1, :cond_1

    .line 97
    iget-object v0, p0, Ldef/bkx$2;->dhX:Ldef/bkx;

    invoke-static {v0}, Ldef/bkx;->k(Ldef/bkx;)Lcom/mimikko/live2d/view/Live2dView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/bkx$2;->dhX:Ldef/bkx;

    invoke-static {v0}, Ldef/bkx;->l(Ldef/bkx;)Ldef/aud;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/bkx$2;->dhX:Ldef/bkx;

    invoke-static {v0}, Ldef/bkx;->m(Ldef/bkx;)Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 100
    :cond_0
    iget-object v0, p0, Ldef/bkx$2;->dhX:Ldef/bkx;

    invoke-static {v0}, Ldef/bkx;->n(Ldef/bkx;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onForceUpdateNextOrder mNextOrder="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    iget-object v0, p0, Ldef/bkx$2;->dhX:Ldef/bkx;

    iget-object v1, p0, Ldef/bkx$2;->dhX:Ldef/bkx;

    invoke-static {v1}, Ldef/bkx;->o(Ldef/bkx;)Z

    move-result v1

    invoke-static {v0, p1, v1}, Ldef/bkx;->a(Ldef/bkx;Lcom/mimikko/mimikkoui/servant_service/ServantOrder;Z)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public onReload(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 111
    iget-object v0, p0, Ldef/bkx$2;->dhX:Ldef/bkx;

    invoke-virtual {v0, p1, p2}, Ldef/bkx;->aj(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onResetPos()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 106
    iget-object v0, p0, Ldef/bkx$2;->dhX:Ldef/bkx;

    invoke-virtual {v0}, Ldef/bkx;->ayo()V

    return-void
.end method

.method public onUpdateNextOrder(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Ldef/bkx$2;->dhX:Ldef/bkx;

    invoke-virtual {v0, p1}, Ldef/bkx;->a(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    .line 92
    iget-object v0, p0, Ldef/bkx$2;->dhX:Ldef/bkx;

    invoke-static {v0}, Ldef/bkx;->j(Ldef/bkx;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onUpdateNextOrder mNextOrder="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
