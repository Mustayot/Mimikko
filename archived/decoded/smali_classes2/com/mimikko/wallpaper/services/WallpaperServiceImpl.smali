.class public Lcom/mimikko/wallpaper/services/WallpaperServiceImpl;
.super Landroid/app/Service;
.source "WallpaperServiceImpl.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;


# instance fields
.field private dxL:Landroid/os/Binder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 19
    new-instance v0, Lcom/mimikko/wallpaper/services/WallpaperServiceImpl$1;

    invoke-direct {v0, p0}, Lcom/mimikko/wallpaper/services/WallpaperServiceImpl$1;-><init>(Lcom/mimikko/wallpaper/services/WallpaperServiceImpl;)V

    iput-object v0, p0, Lcom/mimikko/wallpaper/services/WallpaperServiceImpl;->dxL:Landroid/os/Binder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public checkRandomWallpaper()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 44
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/services/WallpaperServiceImpl;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bmo;->hz(Landroid/content/Context;)V

    return-void
.end method

.method public checkWeeklyWallpaper()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 39
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/services/WallpaperServiceImpl;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bmo;->hy(Landroid/content/Context;)V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 34
    iget-object p1, p0, Lcom/mimikko/wallpaper/services/WallpaperServiceImpl;->dxL:Landroid/os/Binder;

    return-object p1
.end method
