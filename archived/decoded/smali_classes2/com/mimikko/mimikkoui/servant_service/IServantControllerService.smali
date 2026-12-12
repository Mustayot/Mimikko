.class public interface abstract Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;
.super Ljava/lang/Object;
.source "IServantControllerService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub;
    }
.end annotation


# virtual methods
.method public abstract initServant(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract playSound(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract registerUpdateServantEvent(Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract sendClientPausedNotification(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract sendClientResumedNotification(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract unregisterUpdateServantEvent(Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
