.class public final synthetic Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$n9EQ38c4Op95RsiO6p4q7iPnZfg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$n9EQ38c4Op95RsiO6p4q7iPnZfg;->f$0:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$n9EQ38c4Op95RsiO6p4q7iPnZfg;->f$0:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    check-cast p1, Lcom/mimikko/wallpaper/beans/Wallpaper;

    invoke-static {v0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->lambda$n9EQ38c4Op95RsiO6p4q7iPnZfg(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Lcom/mimikko/wallpaper/beans/Wallpaper;)V

    return-void
.end method
