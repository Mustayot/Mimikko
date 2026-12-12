.class Lcom/mimikko/mimikkoui/launcher3/customization/c$5;
.super Ljava/lang/Object;
.source "MimikkoLauncherPresenter.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/c;)V
    .locals 0

    .line 505
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$5;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 3

    const-string v0, "MimikkoLauncherPresente"

    .line 508
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceConnected name="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", state="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$5;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->h(Lcom/mimikko/mimikkoui/launcher3/customization/c;)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$5;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/c;Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;)Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;

    .line 511
    :try_start_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$5;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->h(Lcom/mimikko/mimikkoui/launcher3/customization/c;)I

    move-result p1

    if-nez p1, :cond_0

    .line 512
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$5;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->i(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;

    move-result-object p1

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;->checkWeeklyWallpaper()V

    goto :goto_0

    .line 514
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$5;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->i(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;

    move-result-object p1

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;->checkRandomWallpaper()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 517
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 3

    const-string v0, "MimikkoLauncherPresente"

    .line 523
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceDisconnected name="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 524
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$5;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/c;Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;)Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;

    return-void
.end method
