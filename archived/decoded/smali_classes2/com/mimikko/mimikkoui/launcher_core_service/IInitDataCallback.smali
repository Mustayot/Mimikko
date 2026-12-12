.class public interface abstract Lcom/mimikko/mimikkoui/launcher_core_service/IInitDataCallback;
.super Ljava/lang/Object;
.source "IInitDataCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher_core_service/IInitDataCallback$Stub;
    }
.end annotation


# virtual methods
.method public abstract onFinish()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract updateProgress(FLjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
