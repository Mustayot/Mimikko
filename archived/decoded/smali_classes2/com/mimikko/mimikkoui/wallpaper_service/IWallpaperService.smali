.class public interface abstract Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;
.super Ljava/lang/Object;
.source "IWallpaperService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService$Stub;
    }
.end annotation


# virtual methods
.method public abstract checkRandomWallpaper()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract checkWeeklyWallpaper()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
