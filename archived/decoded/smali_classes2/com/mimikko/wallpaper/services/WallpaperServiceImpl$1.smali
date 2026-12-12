.class Lcom/mimikko/wallpaper/services/WallpaperServiceImpl$1;
.super Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService$Stub;
.source "WallpaperServiceImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/wallpaper/services/WallpaperServiceImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dxM:Lcom/mimikko/wallpaper/services/WallpaperServiceImpl;


# direct methods
.method constructor <init>(Lcom/mimikko/wallpaper/services/WallpaperServiceImpl;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/mimikko/wallpaper/services/WallpaperServiceImpl$1;->dxM:Lcom/mimikko/wallpaper/services/WallpaperServiceImpl;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public checkRandomWallpaper()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 27
    iget-object v0, p0, Lcom/mimikko/wallpaper/services/WallpaperServiceImpl$1;->dxM:Lcom/mimikko/wallpaper/services/WallpaperServiceImpl;

    invoke-virtual {v0}, Lcom/mimikko/wallpaper/services/WallpaperServiceImpl;->getApplicationContext()Landroid/content/Context;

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

    .line 22
    iget-object v0, p0, Lcom/mimikko/wallpaper/services/WallpaperServiceImpl$1;->dxM:Lcom/mimikko/wallpaper/services/WallpaperServiceImpl;

    invoke-virtual {v0}, Lcom/mimikko/wallpaper/services/WallpaperServiceImpl;->checkWeeklyWallpaper()V

    return-void
.end method
