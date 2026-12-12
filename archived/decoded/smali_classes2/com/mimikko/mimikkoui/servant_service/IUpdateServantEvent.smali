.class public interface abstract Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;
.super Ljava/lang/Object;
.source "IUpdateServantEvent.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent$Stub;
    }
.end annotation


# virtual methods
.method public abstract onForceUpdateNextOrder(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onReload(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onResetPos()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onUpdateNextOrder(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
