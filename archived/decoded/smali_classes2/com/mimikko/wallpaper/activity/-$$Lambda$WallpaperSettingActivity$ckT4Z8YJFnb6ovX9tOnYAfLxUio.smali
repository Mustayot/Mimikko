.class public final synthetic Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$ckT4Z8YJFnb6ovX9tOnYAfLxUio;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;

.field private final synthetic f$1:Z

.field private final synthetic f$2:I

.field private final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;ZIZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$ckT4Z8YJFnb6ovX9tOnYAfLxUio;->f$0:Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;

    iput-boolean p2, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$ckT4Z8YJFnb6ovX9tOnYAfLxUio;->f$1:Z

    iput p3, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$ckT4Z8YJFnb6ovX9tOnYAfLxUio;->f$2:I

    iput-boolean p4, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$ckT4Z8YJFnb6ovX9tOnYAfLxUio;->f$3:Z

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 4

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$ckT4Z8YJFnb6ovX9tOnYAfLxUio;->f$0:Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;

    iget-boolean v1, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$ckT4Z8YJFnb6ovX9tOnYAfLxUio;->f$1:Z

    iget v2, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$ckT4Z8YJFnb6ovX9tOnYAfLxUio;->f$2:I

    iget-boolean v3, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$ckT4Z8YJFnb6ovX9tOnYAfLxUio;->f$3:Z

    check-cast p1, Lcom/mimikko/wallpaper/beans/PositionWallpaper;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->lambda$ckT4Z8YJFnb6ovX9tOnYAfLxUio(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;ZIZLcom/mimikko/wallpaper/beans/PositionWallpaper;)V

    return-void
.end method
