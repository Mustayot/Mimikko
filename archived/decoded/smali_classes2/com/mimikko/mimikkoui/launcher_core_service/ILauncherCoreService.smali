.class public interface abstract Lcom/mimikko/mimikkoui/launcher_core_service/ILauncherCoreService;
.super Ljava/lang/Object;
.source "ILauncherCoreService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher_core_service/ILauncherCoreService$Stub;
    }
.end annotation


# virtual methods
.method public abstract clearIconCache(Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract initData(Lcom/mimikko/mimikkoui/launcher_core_service/IInitDataCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
